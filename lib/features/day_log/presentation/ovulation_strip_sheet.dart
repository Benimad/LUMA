// "Read your ovulation test" (DESIGN.md 29): Flo's strip reader in Petaly's
// look. A drawn test strip with a fixed control line and a test line whose
// darkness follows a slider; the result (Negative / Unclear / Positive) and
// a plain sentence update as she slides.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/ttc.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

const _line = Color(0xFF7A2E52);

/// Returns the stored result ('Negative' / 'Unclear' / 'Positive'), or null
/// when dismissed.
Future<String?> showOvulationStrip(BuildContext context) =>
    g.showGlassSheet<String>(
      context: context,
      builder: (c) => const Material(
        type: MaterialType.transparency,
        child: SafeArea(child: _StripReader()),
      ),
    );

class _StripReader extends StatefulWidget {
  const _StripReader();

  @override
  State<_StripReader> createState() => _StripReaderState();
}

class _StripReaderState extends State<_StripReader> {
  double _dark = 0.2;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final result = ovulationResultFor(_dark);
    final (text, color) = switch (result) {
      'Positive' => (l.ttcStripPos, AppColors.success),
      'Unclear' => (l.ttcStripClose, AppColors.primary),
      _ => (l.ttcStripNeg, settingsBodyColor),
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l.ttcStripTitle,
            textAlign: TextAlign.center,
            style: AppText.hero.copyWith(fontSize: 22),
          ),
          const SizedBox(height: 6),
          Text(
            l.ttcStripHint,
            textAlign: TextAlign.center,
            style: AppText.bodySmall.copyWith(color: settingsBodyColor),
          ),
          const SizedBox(height: 20),
          // The strip: handle, result window with test + control lines.
          ExcludeSemantics(
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Container(
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFEBD3DC)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 70,
                      decoration: const BoxDecoration(
                        color: settingsRoseSoft,
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(8),
                        ),
                      ),
                    ),
                    const Spacer(flex: 2),
                    _Line(color: _line.withValues(alpha: 0.08 + 0.92 * _dark)),
                    const SizedBox(width: 26),
                    const _Line(color: _line),
                    const Spacer(flex: 3),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                const Spacer(flex: 2),
                Text(l.ttcTestLine, style: AppText.caption),
                const SizedBox(width: 14),
                Text(l.ttcControl, style: AppText.caption),
                const Spacer(flex: 3),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Slider(
            value: _dark,
            activeColor: AppColors.primary,
            inactiveColor: settingsRoseSoft,
            semanticFormatterCallback: (_) => testLabel(l, result),
            onChanged: (v) {
              final before = ovulationResultFor(_dark);
              setState(() => _dark = v);
              if (ovulationResultFor(v) != before) {
                HapticFeedback.selectionClick();
              }
            },
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Semantics(
              key: ValueKey(result),
              liveRegion: true,
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: color),
              ),
            ),
          ),
          const SizedBox(height: 18),
          LumaButton(
            label: l.ttcStripDone,
            arrow: false,
            onPressed: () => Navigator.of(context).pop(result),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 8,
    height: 34,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(2),
    ),
  );
}
