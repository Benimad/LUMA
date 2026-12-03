import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/theme/phase_copy.dart' show l10nOf;
import 'package:cycle_app/features/advice/presentation/advice_screen.dart';
import 'package:cycle_app/features/messages/presentation/messages_screen.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/calendar/presentation/calendar_screen.dart';
import 'package:cycle_app/features/today/presentation/home_screen.dart';
import 'package:cycle_app/features/insights/presentation/insights_screen.dart';

/// Main tab navigation.
class Shell extends StatefulWidget {
  const Shell({super.key, required this.state});

  final AppState state;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;

  void _select(int i) => setState(() => _index = i);

  Widget _tabBar(BuildContext context, List<LumaTab> tabs) =>
      LumaTabBar(index: _index, onSelect: _select, tabs: tabs);

  @override
  Widget build(BuildContext context) {
    // Rebuild every tab when data changes.
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final l = l10nOf(context);
        final pages = [
          HomeScreen(
            state: widget.state,
            onOpenInsights: () => _select(2),
            onOpenAdvice: () => _select(3),
            onOpenCalendar: () => _select(1),
          ),
          CalendarScreen(state: widget.state),
          InsightsScreen(state: widget.state, onOpenCalendar: () => _select(1)),
          AdviceScreen(state: widget.state),
          MessagesScreen(
            state: widget.state,
            onLog: () => showDaySheet(
              context,
              widget.state,
              DateTime.now(),
              moodFirst: true,
            ),
            onCalendar: () => _select(1),
            onAdvice: () => _select(3),
          ),
        ];
        return Scaffold(
          backgroundColor: AppColors.cream,
          body: Stack(
            fit: StackFit.expand,
            children: [
              const BlushBackground(),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: SafeArea(
                    bottom: false,
                    child: Column(
                      children: [
                        Expanded(child: pages[_index]),
                        _tabBar(context, [
                          (
                            icon: PhosphorIconsRegular.calendarCheck,
                            activeIcon: PhosphorIconsFill.calendarCheck,
                            label: l.shellToday,
                          ),
                          (
                            icon: PhosphorIconsRegular.calendarBlank,
                            activeIcon: PhosphorIconsFill.calendarBlank,
                            label: l.shellCalendar,
                          ),
                          (
                            icon: PhosphorIconsRegular.chartLine,
                            activeIcon: PhosphorIconsFill.chartLine,
                            label: l.shellInsights,
                          ),
                          (
                            icon: PhosphorIconsRegular.bookOpenText,
                            activeIcon: PhosphorIconsFill.bookOpenText,
                            label: l.shellAdvice,
                          ),
                          (
                            icon: PhosphorIconsRegular.chatCircleText,
                            activeIcon: PhosphorIconsFill.chatCircleText,
                            label: l.shellMessages,
                          ),
                        ]),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
