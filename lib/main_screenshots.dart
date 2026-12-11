// Screenshot build: fills the app with six months of realistic logs and turns
// Premium on with a fake store, for App Store screenshots on the simulator.
// Never shipped: release builds use lib/main.dart.
//
//   fvm flutter run -d <simulator> -t lib/main_screenshots.dart \
//     --dart-define-from-file=env/dev.json --dart-define=SHOT_LOCALE=en
//
// The simulator can read the Mac's files, so the app follows commands
// written to SHOT_CMD (default below): a first line with a new number, then
// `tap <text>`, `at <x> <y>` (logical points), `scroll <pixels>` or `back`.
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/data/billing/fake_billing_service.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/app_data.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/main.dart';

/// Cycle day shown on Today (fertile window, next period in about 16 days).
const _todayCycleDay = 12;

/// Past cycle lengths, newest first.
const _pastLengths = [28, 29, 27, 28, 30, 28];
const _periodLengths = [5, 5, 4, 5, 6, 5, 5];

void main() => runPetaly(
  billingOverride: FakeBillingService(
    current: BillingStatus(
      active: true,
      expiresAt: DateTime.now().add(const Duration(days: 300)),
    ),
  ),
  beforeLoad: () async {
    final repository = await PreferencesAppRepository.create();
    await repository.clear();
    await repository.save(demoData(DateTime.now()));
    _listenForCommands();
  },
);

const _locale = String.fromEnvironment('SHOT_LOCALE', defaultValue: 'en');
const _commandFile = String.fromEnvironment(
  'SHOT_CMD',
  defaultValue: '/private/tmp/petaly_shot_cmd.txt',
);

void _listenForCommands() {
  var last = '';
  try {
    last = File(_commandFile).readAsLinesSync().first;
  } catch (_) {}
  Timer.periodic(const Duration(milliseconds: 300), (_) async {
    final List<String> lines;
    try {
      lines = File(_commandFile).readAsLinesSync();
    } catch (_) {
      return;
    }
    if (lines.length < 2 || lines.first == last) return;
    last = lines.first;
    final command = lines[1].trim();
    final space = command.indexOf(' ');
    final verb = space < 0 ? command : command.substring(0, space);
    final arg = space < 0 ? '' : command.substring(space + 1);
    switch (verb) {
      case 'tap':
        final at = _findText(arg);
        debugPrint(at == null ? 'SHOT: no "$arg"' : 'SHOT: tap "$arg" $at');
        if (at != null) await _drag(at, at);
      case 'scroll':
        final dy = double.tryParse(arg) ?? 400;
        final size = _screenSize();
        final from = Offset(size.width / 2, size.height * 0.6);
        await _drag(from, from.translate(0, -dy));
      case 'at':
        final xy = arg.split(' ').map(double.tryParse).toList();
        if (xy.length == 2 && xy[0] != null && xy[1] != null) {
          final at = Offset(xy[0]!, xy[1]!);
          await _drag(at, at);
        }
      case 'back':
        _navigators().lastOrNull?.maybePop();
    }
  });
}

Size _screenSize() {
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  return view.physicalSize / view.devicePixelRatio;
}

List<NavigatorState> _navigators() {
  final found = <NavigatorState>[];
  void visit(Element e) {
    if (e is StatefulElement && e.state is NavigatorState) {
      found.add(e.state as NavigatorState);
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(visit);
  return found;
}

/// Centre of the last visible text that contains [query] (case ignored).
Offset? _findText(String query) {
  final size = _screenSize();
  final needle = query.toLowerCase();
  Offset? hit;
  void visit(Element e) {
    final widget = e.widget;
    final text = switch (widget) {
      Text(:final data, :final textSpan) => data ?? textSpan?.toPlainText(),
      RichText(:final text) => text.toPlainText(),
      _ => null,
    };
    if (text != null && text.toLowerCase().contains(needle)) {
      final box = e.renderObject;
      if (box is RenderBox && box.attached && box.hasSize) {
        final c = box.localToGlobal(box.size.center(Offset.zero));
        if (c.dx >= 0 &&
            c.dy >= 0 &&
            c.dx <= size.width &&
            c.dy <= size.height) {
          hit = c;
        }
      }
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(visit);
  return hit;
}

var _pointer = 900;

Future<void> _drag(Offset from, Offset to) async {
  final binding = GestureBinding.instance;
  final pointer = ++_pointer;
  binding.handlePointerEvent(
    PointerDownEvent(pointer: pointer, position: from),
  );
  const steps = 12.0;
  for (var i = 1.0; i <= steps && from != to; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 16));
    final p = Offset.lerp(from, to, i / steps)!;
    binding.handlePointerEvent(
      PointerMoveEvent(
        pointer: pointer,
        position: p,
        delta: (to - from) / steps,
      ),
    );
  }
  binding.handlePointerEvent(PointerUpEvent(pointer: pointer, position: to));
}

AppData demoData(DateTime now) {
  final today = dateOnly(now);
  final starts = <DateTime>[
    today.subtract(const Duration(days: _todayCycleDay - 1)),
  ];
  for (final length in _pastLengths) {
    starts.insert(0, starts.first.subtract(Duration(days: length)));
  }
  final periodDays = <DateTime>[
    for (var i = 0; i < starts.length; i++)
      for (var d = 0; d < _periodLengths[i]; d++)
        starts[i].add(Duration(days: d)),
  ];

  final random = Random(7);
  final logs = <String, DayLog>{};
  for (var i = 0; i < starts.length; i++) {
    final start = starts[i];
    final end = i + 1 < starts.length ? starts[i + 1] : today;
    final length = end.difference(start).inDays;
    for (var d = 0; d < length || (end == today && d == length); d++) {
      final day = start.add(Duration(days: d));
      if (day.isAfter(today)) break;
      final isToday = day == today;
      // Logged most days, like a real regular user.
      if (!isToday && d >= _periodLengths[i] && random.nextDouble() < 0.25) {
        continue;
      }
      logs[dateKey(day)] = isToday
          ? _todayLog()
          : _logFor(d + 1, _periodLengths[i], random);
    }
  }

  return AppData(
    onboarded: true,
    displayName: 'Lina',
    goal: Goals.track,
    healthGoals: const [HealthGoals.track, HealthGoals.symptoms],
    avatar: 'avatar_2',
    aiConsent: true,
    localeCode: _locale,
    remindersOptIn: true,
    cycleLength: 28,
    periodLength: 5,
    periodStarts: starts,
    periodDays: periodDays,
    logs: logs,
  );
}

DayLog _todayLog() => DayLog(
  moods: {'energetic', 'happy'},
  symptoms: {noSymptoms},
  discharge: 'Creamy',
  activity: {'Yoga'},
  water: 5,
  weightKg: 61.2,
  temperatureC: 36.4,
);

T _pick<T>(List<T> items, Random random) => items[random.nextInt(items.length)];

Set<String> _some(List<String> items, int max, Random random) => {
  for (var i = 0; i < 1 + random.nextInt(max); i++) _pick(items, random),
};

DayLog _logFor(int cycleDay, int periodLength, Random random) {
  final log = DayLog(
    water: 5 + random.nextInt(4),
    weightKg: 60.6 + random.nextInt(12) / 10,
  );
  if (cycleDay <= periodLength) {
    log.flow = cycleDay <= 2 ? 3 : (cycleDay == 3 ? 2 : 1);
    log.moods = cycleDay <= 2
        ? _some(['sensitive', 'sad', 'calm'], 2, random)
        : _some(['calm', 'happy'], 1, random);
    log.symptoms = cycleDay <= 2
        ? _some(['Cramps', 'Fatigue', 'Back pain', 'Abdominal pain'], 3, random)
        : _some(['Fatigue', 'Cramps'], 1, random);
    log.other = cycleDay == 1 ? {'Poor sleep'} : {};
    log.temperatureC = 36.3 + random.nextInt(2) / 10;
    if (cycleDay == 1) log.note = 'Heating pad + tea helped a lot.';
  } else if (cycleDay <= 12) {
    log.moods = _some(['happy', 'energetic', 'calm'], 2, random);
    log.symptoms = {noSymptoms};
    log.activity = _some(['Running', 'Yoga', 'Gym', 'Dancing'], 1, random);
    log.discharge = cycleDay < 9 ? 'No discharge' : 'Creamy';
    log.temperatureC = 36.3 + random.nextInt(3) / 10;
    if (cycleDay == 8) log.note = 'Best workout in weeks.';
  } else if (cycleDay <= 16) {
    log.moods = _some(['energetic', 'happy'], 2, random);
    log.symptoms = random.nextBool() ? {noSymptoms} : {'Bloating'};
    log.discharge = 'Egg white';
    log.sex = {'High sex drive'};
    log.activity = _some(['Running', 'Gym', 'Walking'], 1, random);
    log.temperatureC = cycleDay < 15 ? 36.4 : 36.7;
  } else if (cycleDay <= 23) {
    log.moods = _some(['calm', 'happy', 'sensitive'], 1, random);
    log.symptoms = _some(['Bloating', 'Cravings', 'Fatigue'], 2, random);
    log.discharge = 'Sticky';
    log.activity = _some(['Walking', 'Yoga'], 1, random);
    log.temperatureC = 36.7 + random.nextInt(3) / 10;
  } else {
    log.moods = _some(['irritable', 'anxious', 'sensitive', 'sad'], 2, random);
    log.symptoms = _some(
      ['Bloating', 'Headache', 'Acne', 'Tender breasts', 'Cravings'],
      3,
      random,
    );
    log.other = random.nextBool() ? {'Poor sleep'} : {'Stress'};
    log.activity = random.nextBool() ? {'Yoga'} : {noActivity};
    log.temperatureC = 36.7 + random.nextInt(2) / 10;
    if (cycleDay == 26) log.note = 'Craving chocolate, short fuse today.';
  }
  return log;
}
