// Building blocks of the daily log sheet (DESIGN.md 17): frosted category
// cards, pill chips with a rose check, a water counter, measurement cards and
// an iOS wheel picker sheet.

import 'package:flutter/cupertino.dart' show CupertinoPicker;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show NumberFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The app strings for the log; English when a host has no app
/// localizations (bare widget-test hosts).
AppLocalizations logL10n(BuildContext context) =>
    Localizations.of<AppLocalizations>(context, AppLocalizations) ??
    lookupAppLocalizations(const Locale('en'));

const _rose = Color(0xFFE07A98);
const _roseSoft = Color(0xFFF9DCE5);
const _title = Color(0xFF5A1F3D);
const _body = Color(0xFF654A5A);

/// Category card: icon + title, optional trailing actions, then content.
class LogCard extends StatelessWidget {
  const LogCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.trailing,
    this.subtitle,
  });

  final String title;
  final IconData icon;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: lumaFrost(radius: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: _roseSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: AppColors.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppText.titleSmall.copyWith(color: _title),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: AppText.caption.copyWith(color: _body),
                        ),
                    ],
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// A pill choice: icon + label; selected = rose fill and border with a
/// check badge that pops in.
class LogChip extends StatelessWidget {
  const LogChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.leading,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  /// Replaces [icon] (flow drops).
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: LumaPressable(
        pressedScale: 0.94,
        onPressed: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: selected ? _roseSoft : const Color(0xCCFFFFFF),
                borderRadius: AppRadii.pillBorder,
                border: Border.all(
                  color: selected ? _rose : const Color(0xFFEBD3DC),
                  width: selected ? 1.5 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: 6),
                  ] else if (icon != null) ...[
                    Icon(
                      icon,
                      size: 17,
                      color: selected ? AppColors.primary : _rose,
                    ),
                    const SizedBox(width: 6),
                  ],
                  // Long labels (German, big text) end with … instead of
                  // overflowing the card.
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.label.copyWith(
                        fontSize: 14,
                        color: _title,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              end: -4,
              bottom: -4,
              child: AnimatedScale(
                scale: selected ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: _rose,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: const Icon(
                    PhosphorIconsBold.check,
                    size: 9,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Chips in a wrap.
class LogChips extends StatelessWidget {
  const LogChips({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) =>
      Wrap(spacing: 8, runSpacing: 10, children: children);
}

/// Round glass − / + button.
class LogRoundButton extends StatelessWidget {
  const LogRoundButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return LumaPressable(
      onPressed: onPressed == null
          ? null
          : () {
              HapticFeedback.selectionClick();
              onPressed!();
            },
      semanticLabel: label,
      pressedScale: 0.88,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: enabled ? 1 : 0.4,
        child: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: _roseSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: _title),
        ),
      ),
    );
  }
}

/// Big number with a small unit, animated when it changes.
class LogValue extends StatelessWidget {
  const LogValue({super.key, required this.value, required this.unit});

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          transitionBuilder: (c, a) => FadeTransition(
            opacity: a,
            child: ScaleTransition(
              scale: Tween(begin: 0.85, end: 1.0).animate(a),
              child: c,
            ),
          ),
          child: Text(
            value,
            key: ValueKey(value),
            style: AppText.stat.copyWith(
              fontFamily: AppFonts.body,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              fontSize: 30,
              color: _title,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(unit, style: AppText.body.copyWith(color: _body)),
      ],
    );
  }
}

/// Weight / temperature: shows the value, or a prompt; pencil opens the
/// wheel picker, trash clears it.
class LogMeasureCard extends StatelessWidget {
  const LogMeasureCard({
    super.key,
    required this.title,
    required this.icon,
    required this.prompt,
    required this.value,
    required this.unit,
    required this.secondary,
    required this.onEdit,
    required this.onClear,
    required this.clearLabel,
    required this.editLabel,
    this.onChart,
    this.chartLabel,
  });

  final String title;
  final IconData icon;
  final String prompt;

  /// Opens the chart ("View chart" row under the value).
  final VoidCallback? onChart;
  final String? chartLabel;

  /// Screen-reader labels of the trash and pencil buttons.
  final String clearLabel;
  final String editLabel;
  final String? value;
  final String unit;

  /// The same value in the other unit system ("131.4 lb").
  final String? secondary;
  final VoidCallback onEdit;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return LogCard(
      title: title,
      icon: icon,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null) ...[
            LogRoundButton(
              icon: PhosphorIconsRegular.trash,
              label: clearLabel,
              onPressed: onClear,
            ),
            const SizedBox(width: 8),
          ],
          LogRoundButton(
            icon: PhosphorIconsRegular.pencilSimple,
            label: editLabel,
            onPressed: onEdit,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          value == null
              ? LumaPressable(
                  onPressed: onEdit,
                  child: Text(
                    prompt,
                    style: AppText.body.copyWith(color: _body),
                  ),
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    LogValue(value: value!, unit: unit),
                    const Spacer(),
                    if (secondary != null)
                      Text(
                        // Keep "60.0 kg" in reading order in Arabic too.
                        textDirection: TextDirection.ltr,
                        secondary!,
                        style: AppText.caption.copyWith(color: _body),
                      ),
                  ],
                ),
          if (onChart != null) ...[
            const SizedBox(height: 10),
            Container(height: 1, color: const Color(0x12000000)),
            LumaPressable(
              onPressed: onChart,
              semanticLabel: chartLabel,
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        chartLabel ?? '',
                        style: AppText.label.copyWith(color: _body),
                      ),
                    ),
                    const Icon(
                      PhosphorIconsRegular.caretRight,
                      size: 16,
                      color: _body,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A unit of a measurement: label and wheel range.
typedef MeasureUnit = ({String label, int min, int max});

/// iOS wheel picker in a glass sheet with a unit switch (kg | lb).
/// [toUnit] / [fromUnit] convert between the stored (metric) value and the
/// unit shown. Returns the picked metric value and whether the second unit
/// was chosen, or null when dismissed.
Future<({double value, bool second})?> showMeasurePicker(
  BuildContext context, {
  required String title,
  required MeasureUnit first,
  required MeasureUnit second,
  required bool useSecond,
  required double metric,
  required double Function(double metric) toSecond,
  required double Function(double shown) fromSecond,
}) {
  return g.showGlassSheet<({double value, bool second})>(
    context: context,
    builder: (context) => _MeasurePicker(
      title: title,
      first: first,
      second: second,
      useSecond: useSecond,
      metric: metric,
      toSecond: toSecond,
      fromSecond: fromSecond,
    ),
  );
}

class _MeasurePicker extends StatefulWidget {
  const _MeasurePicker({
    required this.title,
    required this.first,
    required this.second,
    required this.useSecond,
    required this.metric,
    required this.toSecond,
    required this.fromSecond,
  });

  final String title;
  final MeasureUnit first;
  final MeasureUnit second;
  final bool useSecond;
  final double metric;
  final double Function(double) toSecond;
  final double Function(double) fromSecond;

  @override
  State<_MeasurePicker> createState() => _MeasurePickerState();
}

class _MeasurePickerState extends State<_MeasurePicker> {
  late bool _second = widget.useSecond;
  late int _whole;
  late int _tenth;
  late FixedExtentScrollController _wholeCtrl;
  late FixedExtentScrollController _tenthCtrl;

  MeasureUnit get _unit => _second ? widget.second : widget.first;

  @override
  void initState() {
    super.initState();
    _setFrom(widget.metric);
  }

  void _setFrom(double metric) {
    final shown = _second ? widget.toSecond(metric) : metric;
    final rounded = (shown * 10).round() / 10;
    _whole = rounded.floor().clamp(_unit.min, _unit.max);
    _tenth = ((rounded - rounded.floor()) * 10).round().clamp(0, 9);
    _wholeCtrl = FixedExtentScrollController(initialItem: _whole - _unit.min);
    _tenthCtrl = FixedExtentScrollController(initialItem: _tenth);
  }

  double get _shown => _whole + _tenth / 10;

  /// "." or "," for the app language.
  String _decimalSeparator() =>
      NumberFormat.decimalPattern().symbols.DECIMAL_SEP;
  double get _metric => _second ? widget.fromSecond(_shown) : _shown;

  void _switch(bool second) {
    if (second == _second) return;
    HapticFeedback.selectionClick();
    final metric = _metric;
    final oldWhole = _wholeCtrl;
    final oldTenth = _tenthCtrl;
    setState(() {
      _second = second;
      _setFrom(metric);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      oldWhole.dispose();
      oldTenth.dispose();
    });
  }

  @override
  void dispose() {
    _wholeCtrl.dispose();
    _tenthCtrl.dispose();
    super.dispose();
  }

  Widget _wheel({
    required FixedExtentScrollController controller,
    required int count,
    required String Function(int) label,
    required ValueChanged<int> onChanged,
  }) => SizedBox(
    width: 80,
    height: 180,
    child: CupertinoPicker(
      key: ObjectKey(controller),
      scrollController: controller,
      itemExtent: 40,
      useMagnifier: true,
      magnification: 1.15,
      selectionOverlay: const SizedBox.shrink(),
      onSelectedItemChanged: (i) {
        HapticFeedback.selectionClick();
        onChanged(i);
      },
      children: [
        for (var i = 0; i < count; i++)
          Center(
            child: Text(
              label(i),
              style: AppText.title.copyWith(color: _title, fontSize: 24),
            ),
          ),
      ],
    ),
  );

  Widget _segment(String label, bool second) {
    final on = _second == second;
    return Expanded(
      child: Semantics(
        button: true,
        selected: on,
        label: label,
        excludeSemantics: true,
        child: LumaPressable(
          onPressed: () => _switch(second),
          pressedScale: 0.96,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: on ? Colors.white : const Color(0x00FFFFFF),
              borderRadius: BorderRadius.circular(10),
              boxShadow: on
                  ? const [BoxShadow(color: Color(0x1A7A2E52), blurRadius: 8)]
                  : null,
            ),
            child: Text(
              label,
              style: AppText.label.copyWith(
                color: _title,
                fontWeight: on ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.title, style: AppText.hero.copyWith(fontSize: 22)),
            const SizedBox(height: 12),
            // iOS segmented control.
            Container(
              width: 200,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: _roseSoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  _segment(widget.first.label, false),
                  _segment(widget.second.label, true),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: _roseSoft.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Balances the unit so the number stays centred.
                    const SizedBox(width: 56),
                    // Digits read left to right in every language.
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _wheel(
                            controller: _wholeCtrl,
                            count: _unit.max - _unit.min + 1,
                            label: (i) => '${_unit.min + i}',
                            onChanged: (i) => _whole = _unit.min + i,
                          ),
                          Text(
                            _decimalSeparator(),
                            style: AppText.title.copyWith(fontSize: 24),
                          ),
                          _wheel(
                            controller: _tenthCtrl,
                            count: 10,
                            label: (i) => '$i',
                            onChanged: (i) => _tenth = i,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 56,
                      child: Text(
                        _unit.label,
                        textAlign: TextAlign.center,
                        style: AppText.title.copyWith(
                          color: _body,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            LumaButton(
              label: logL10n(context).commonDone,
              arrow: false,
              onPressed: () =>
                  Navigator.of(context).pop((value: _metric, second: _second)),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Edit categories": drag to reorder, switch to show or hide.
/// Returns the new order and hidden set, or null when dismissed.
Future<(List<String>, Set<String>)?> showLogLayoutEditor(
  BuildContext context, {
  required Map<String, String> titles,
  required List<String> order,
  required Set<String> hidden,
  required String locked,
}) {
  return g.showGlassSheet<(List<String>, Set<String>)>(
    context: context,
    builder: (context) => Material(
      type: MaterialType.transparency,
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.8,
        child: _LayoutEditor(
          titles: titles,
          order: order,
          hidden: hidden,
          locked: locked,
        ),
      ),
    ),
  );
}

class _LayoutEditor extends StatefulWidget {
  const _LayoutEditor({
    required this.titles,
    required this.order,
    required this.hidden,
    required this.locked,
  });

  final Map<String, String> titles;
  final List<String> order;
  final Set<String> hidden;
  final String locked;

  @override
  State<_LayoutEditor> createState() => _LayoutEditorState();
}

class _LayoutEditorState extends State<_LayoutEditor> {
  late final List<String> _order = List.of(widget.order);
  late final Set<String> _hidden = Set.of(widget.hidden);

  @override
  Widget build(BuildContext context) {
    final l = logL10n(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
          child: Text(
            l.logEditCategories,
            textAlign: TextAlign.center,
            style: AppText.hero.copyWith(fontSize: 22),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            l.logLayoutHint,
            textAlign: TextAlign.center,
            style: AppText.caption.copyWith(color: _body),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ReorderableListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            buildDefaultDragHandles: false,
            proxyDecorator: (child, _, _) =>
                Material(type: MaterialType.transparency, child: child),
            onReorderItem: (from, to) => setState(() {
              HapticFeedback.mediumImpact();
              _order.insert(to, _order.removeAt(from));
            }),
            children: [
              for (var i = 0; i < _order.length; i++)
                Container(
                  key: ValueKey(_order[i]),
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsetsDirectional.fromSTEB(6, 6, 12, 6),
                  decoration: lumaFrost(radius: 16),
                  child: Row(
                    children: [
                      ReorderableDragStartListener(
                        index: i,
                        child: Semantics(
                          label: l.logReorder(widget.titles[_order[i]]!),
                          child: const SizedBox.square(
                            dimension: 40,
                            child: Icon(
                              PhosphorIconsRegular.dotsSixVertical,
                              color: _body,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          widget.titles[_order[i]]!,
                          style: AppText.label.copyWith(color: _title),
                        ),
                      ),
                      if (_order[i] == widget.locked)
                        Text(
                          l.logAlwaysOn,
                          style: AppText.caption.copyWith(color: _body),
                        )
                      else
                        g.GlassSwitch(
                          value: !_hidden.contains(_order[i]),
                          activeColor: _rose,
                          semanticLabel: l.logShowCategory(
                            widget.titles[_order[i]]!,
                          ),
                          onChanged: (v) => setState(() {
                            HapticFeedback.selectionClick();
                            v
                                ? _hidden.remove(_order[i])
                                : _hidden.add(_order[i]);
                          }),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LumaButton(
                  label: l.commonDone,
                  arrow: false,
                  onPressed: () => Navigator.of(context).pop((_order, _hidden)),
                ),
                LumaButton.text(
                  label: l.logResetDefault,
                  onPressed: () =>
                      Navigator.of(context)
                          .pop((widget.titles.keys.toList(), <String>{})),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// "Other pills": add a pill by name, or remove one. Returns nothing; the
/// changes go through [onAdd] / [onRemove].
Future<void> showPillsEditor(
  BuildContext context, {
  required List<String> pills,
  required Future<void> Function(String) onAdd,
  required Future<void> Function(String) onRemove,
}) {
  return g.showGlassSheet<void>(
    context: context,
    builder: (context) => Material(
      type: MaterialType.transparency,
      child: _PillsEditor(pills: pills, onAdd: onAdd, onRemove: onRemove),
    ),
  );
}

class _PillsEditor extends StatefulWidget {
  const _PillsEditor({
    required this.pills,
    required this.onAdd,
    required this.onRemove,
  });

  final List<String> pills;
  final Future<void> Function(String) onAdd;
  final Future<void> Function(String) onRemove;

  @override
  State<_PillsEditor> createState() => _PillsEditorState();
}

class _PillsEditorState extends State<_PillsEditor> {
  late final List<String> _pills = List.of(widget.pills);
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  String get _clean => _name.text.trim();
  bool get _canAdd =>
      _clean.isNotEmpty && _clean.length <= 30 && !_pills.contains(_clean);

  Future<void> _add() async {
    if (!_canAdd) return;
    final n = _clean;
    await widget.onAdd(n);
    HapticFeedback.lightImpact();
    setState(() {
      _pills.add(n);
      _name.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = logL10n(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.logOtherPills,
              textAlign: TextAlign.center,
              style: AppText.hero.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 4),
            Text(
              l.logPillsHint,
              textAlign: TextAlign.center,
              style: AppText.caption.copyWith(color: _body),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsetsDirectional.only(start: 14, end: 6),
              decoration: lumaFrost(radius: 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _name,
                      maxLength: 30,
                      textCapitalization: TextCapitalization.sentences,
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (_) => _add(),
                      style: AppText.body.copyWith(color: _title),
                      cursorColor: _rose,
                      decoration: InputDecoration(
                        hintText: l.logPillName,
                        counterText: '',
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  LogRoundButton(
                    icon: PhosphorIconsBold.plus,
                    label: l.logAddPill,
                    onPressed: _canAdd ? _add : null,
                  ),
                ],
              ),
            ),
            if (_pills.contains(_clean) && _clean.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  l.logPillDuplicate,
                  style: AppText.caption.copyWith(color: AppColors.error),
                ),
              ),
            const SizedBox(height: 12),
            if (_pills.isEmpty)
              Text(
                l.logNoPills,
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: _body),
              )
            else
              for (final p in _pills)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 6, 6),
                  decoration: lumaFrost(radius: 14),
                  child: Row(
                    children: [
                      const Icon(PhosphorIconsRegular.pill, color: _rose),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          p,
                          style: AppText.label.copyWith(color: _title),
                        ),
                      ),
                      LogRoundButton(
                        icon: PhosphorIconsRegular.trash,
                        label: l.logRemovePill(p),
                        onPressed: () async {
                          await widget.onRemove(p);
                          setState(() => _pills.remove(p));
                        },
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
