// "Report for a doctor" (DESIGN.md 26): an A4 preview built from Petaly's own
// widgets, shared as a PDF. The pages are rendered by Flutter and embedded
// as images, so every language (Arabic included) prints exactly as shown.

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:pdf/pdf.dart' as pdf;
import 'package:pdf/widgets.dart' as pw;
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:share_plus/share_plus.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart' hide moodLabel;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/insights_stats.dart';
import 'package:cycle_app/features/insights/presentation/insights_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// A4 in PDF points; pages are laid out at this size.
const _pageSize = Size(595, 842);

/// Builds the PDF from rendered page images (PNG bytes).
Future<Uint8List> buildReportPdf(List<Uint8List> pages) async {
  final doc = pw.Document(title: 'Petaly cycle report', author: 'Petaly');
  for (final png in pages) {
    doc.addPage(
      pw.Page(
        pageFormat: pdf.PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (_) => pw.Image(pw.MemoryImage(png), fit: pw.BoxFit.fill),
      ),
    );
  }
  return doc.save();
}

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final _keys = [GlobalKey(), GlobalKey()];
  final _shareKey = GlobalKey();
  bool _busy = false;

  Future<void> _share() async {
    if (_busy) return;
    final l = context.l10n;
    final toaster = LumaToaster.of(context);
    final box = _shareKey.currentContext?.findRenderObject() as RenderBox?;
    setState(() => _busy = true);
    try {
      final pages = <Uint8List>[];
      for (final k in _keys) {
        final b = k.currentContext?.findRenderObject();
        if (b is! RenderRepaintBoundary) continue;
        final img = await b.toImage(pixelRatio: 2.5);
        final data = await img.toByteData(format: ui.ImageByteFormat.png);
        if (data != null) pages.add(data.buffer.asUint8List());
      }
      if (pages.isEmpty) throw StateError('no pages');
      final bytes = await buildReportPdf(pages);
      HapticFeedback.lightImpact();
      await SharePlus.instance.share(
        ShareParams(
          subject: l.repTitle,
          files: [XFile.fromData(bytes, mimeType: 'application/pdf')],
          fileNameOverrides: const ['petaly-cycle-report.pdf'],
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (_) {
      toaster.show(l.repError, kind: ToastKind.error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = widget.state;
    final hasData = s.engine.starts.isNotEmpty;
    final pages = hasData
        ? [_PageOne(state: s), _PageTwo(state: s)]
        : const <Widget>[];
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const BlushBackground(),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Row(
                    children: [
                      Tooltip(
                        message: MaterialLocalizations.of(
                          context,
                        ).backButtonTooltip,
                        child: LumaIconButton(
                          icon: PhosphorIconsRegular.caretLeft,
                          semanticLabel: l.commonBack,
                          onPressed: () => Navigator.of(context).maybePop(),
                        ),
                      ),
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(
                            l.repPreview,
                            textAlign: TextAlign.center,
                            style: AppText.title.copyWith(
                              color: settingsTitleColor,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 44),
                    ],
                  ),
                ),
                Expanded(
                  child: !hasData
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Text(
                              l.repNoData,
                              textAlign: TextAlign.center,
                              style: AppText.body.copyWith(
                                color: settingsBodyColor,
                              ),
                            ),
                          ),
                        )
                      // Not lazy: every page must be painted to be captured.
                      : SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                          child: Column(
                            children: [
                              for (var i = 0; i < pages.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 18),
                                  child: _PageFrame(
                                    boundaryKey: _keys[i],
                                    index: i + 1,
                                    total: pages.length,
                                    child: pages[i],
                                  ),
                                ),
                            ],
                          ),
                        ),
                ),
                if (hasData)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: LumaButton(
                      key: _shareKey,
                      label: l.repShare,
                      icon: PhosphorIconsRegular.shareNetwork,
                      arrow: false,
                      loading: _busy,
                      onPressed: _busy ? null : _share,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A white A4 sheet scaled to the screen; the inner boundary is captured
/// at A4 size.
class _PageFrame extends StatelessWidget {
  const _PageFrame({
    required this.boundaryKey,
    required this.index,
    required this.total,
    required this.child,
  });

  final GlobalKey boundaryKey;
  final int index;
  final int total;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0x1F2E2530),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: AspectRatio(
        aspectRatio: _pageSize.width / _pageSize.height,
        child: FittedBox(
          child: RepaintBoundary(
            key: boundaryKey,
            child: MediaQuery(
              // A printed page ignores the phone's text size.
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.noScaling),
              child: Container(
                width: _pageSize.width,
                height: _pageSize.height,
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(40, 36, 40, 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: child),
                    const Divider(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            context.l10n.repDisclaimer,
                            style: _small,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(context.l10n.patPage(index, total), style: _small),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const _ink = Color(0xFF2E2530);
const _muted = Color(0xFF6E5E68);
final _small = AppText.caption.copyWith(
  color: _muted,
  fontSize: 9,
  height: 1.3,
);
final _h2 = AppText.titleSmall.copyWith(
  color: settingsTitleColor,
  fontSize: 15,
);
final _cell = AppText.bodySmall.copyWith(color: _ink, fontSize: 11);

class _Header extends StatelessWidget {
  const _Header({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final f = DateFormat.yMMMd();
    final today = dateOnly(DateTime.now());
    final starts = state.engine.starts;
    final name = state.displayName.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const LumaMark(size: 30),
            const SizedBox(width: 10),
            Text(
              'Petaly',
              style: AppText.display.copyWith(
                fontSize: 20,
                color: AppColors.primary,
                letterSpacing: 1.5,
              ),
            ),
            const Spacer(),
            Text(
              l.repCreated(f.format(today)),
              style: _small.copyWith(fontSize: 10),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          l.repTitle,
          style: AppText.hero.copyWith(fontSize: 26, color: settingsTitleColor),
        ),
        const SizedBox(height: 2),
        Text(
          [
            if (name.isNotEmpty) l.repFor(name),
            if (starts.isNotEmpty)
              l.repCoverage(f.format(starts.first), f.format(today)),
          ].join(' · '),
          style: _cell.copyWith(color: _muted),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}

class _PageOne extends StatelessWidget {
  const _PageOne({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final e = state.engine;
    final today = dateOnly(DateTime.now());
    final lengths = e.cycleLengths;
    final period = measuredPeriodLength(state);
    final variation = cycleVariation(e);
    final trend = completedCycles(e);
    final history = cycleHistory(e, today).take(8).toList();
    final measured = {
      for (final p in measuredPeriods(state)) dateKey(p.start): p.days,
    };
    final f = DateFormat.yMMMd();
    final tiles = [
      (l.ins2AvgCycle, lengths.isEmpty ? '–' : l.todayDayCount(e.avgCycle)),
      (l.ins2AvgPeriod, period == null ? '–' : l.todayDayCount(period)),
      (
        l.ins2Variation,
        variation == null ? l.ins2NeedMore : l.ins2VarDays(variation),
      ),
      (l.insCyclesLogged, '${e.starts.length}'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(state: state),
        Text(l.repSummary, style: _h2),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < tiles.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFBF1F4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tiles[i].$1, style: _small, maxLines: 2),
                      const SizedBox(height: 4),
                      Text(
                        tiles[i].$2,
                        style: AppText.label.copyWith(
                          color: settingsTitleColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
        if (trend.isNotEmpty) ...[
          const SizedBox(height: 18),
          Text(l.ins2Trends, style: _h2),
          const SizedBox(height: 6),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 150,
              child: CustomPaint(
                painter: CycleTrendPainter(
                  cycles: trend,
                  dateFormat: DateFormat.MMMd(),
                ),
              ),
            ),
          ),
          Text(l.ins2Band, style: _small),
        ],
        const SizedBox(height: 18),
        Text(l.repCycles, style: _h2),
        const SizedBox(height: 6),
        Table(
          columnWidths: const {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(1.4),
            2: FlexColumnWidth(1.4),
          },
          children: [
            TableRow(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0x22000000))),
              ),
              children: [
                for (final h in [l.repColStart, l.repColCycle, l.repColPeriod])
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Text(
                      h,
                      style: _cell.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _muted,
                      ),
                    ),
                  ),
              ],
            ),
            for (final c in history)
              TableRow(
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0x10000000))),
                ),
                children: [
                  _td(f.format(c.start)),
                  _td(
                    c.current
                        ? '${l.todayDayCount(c.length)} (${l.repInProgress})'
                        : l.todayDayCount(c.length),
                    flag: !c.current && !inUsualCycle(c.length),
                  ),
                  _td(
                    measured[dateKey(c.start)] == null
                        ? '–'
                        : l.todayDayCount(measured[dateKey(c.start)]!),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }

  Widget _td(String text, {bool flag = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Text(
      flag ? '$text  •' : text,
      style: _cell.copyWith(
        color: flag ? AppColors.primary : _ink,
        fontWeight: flag ? FontWeight.w700 : null,
      ),
    ),
  );
}

class _PageTwo extends StatelessWidget {
  const _PageTwo({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final starts = state.engine.starts;
    final symptoms = loggedStats(
      starts,
      state.logs,
      (d) => d.symptoms.where((s) => s != noSymptoms),
    );
    final moods = loggedStats(starts, state.logs, (d) => d.moods);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(state: state),
        _StatsBlock(
          title: l.repSymptoms,
          stats: symptoms,
          label: (v) => symptomLabel(l, v),
        ),
        const SizedBox(height: 18),
        _StatsBlock(
          title: l.repMoods,
          stats: moods,
          label: (v) => moodLabel(l, v),
        ),
      ],
    );
  }
}

class _StatsBlock extends StatelessWidget {
  const _StatsBlock({
    required this.title,
    required this.stats,
    required this.label,
  });

  final String title;
  final List<LoggedStat> stats;
  final String Function(String) label;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final top = stats.isEmpty ? 1 : stats.first.count;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: _h2),
        const SizedBox(height: 8),
        if (stats.isEmpty)
          Text(l.repNone, style: _cell.copyWith(color: _muted))
        else
          for (final s in stats)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 140,
                    child: Text(
                      label(s.value),
                      style: _cell.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FractionallySizedBox(
                        widthFactor: math.max(0.06, s.count / top),
                        child: Container(
                          height: 8,
                          decoration: BoxDecoration(
                            color: settingsRose,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 190,
                    child: Text(
                      s.fromDay == 0
                          ? l.todayDayCount(s.count)
                          : l.repTimesDays(s.count, s.fromDay, s.toDay),
                      style: _cell.copyWith(color: _muted),
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}
