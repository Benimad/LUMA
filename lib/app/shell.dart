import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

import 'package:cycle_app/application/app_state.dart';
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

  @override
  Widget build(BuildContext context) {
    // Rebuild every tab when data changes.
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final pages = [
          HomeScreen(
            state: widget.state,
            onOpenInsights: () => _select(2),
            onOpenAdvice: () => _select(3),
            onOpenCalendar: () => _select(1),
          ),
          CalendarScreen(state: widget.state),
          InsightsScreen(state: widget.state, onOpenCalendar: () => _select(1)),
          const AdviceScreen(),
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
                        LumaTabBar(
                          index: _index,
                          onSelect: _select,
                          tabs: const [
                            (
                              icon: PhosphorIconsRegular.calendarCheck,
                              activeIcon: PhosphorIconsFill.calendarCheck,
                              label: 'Today',
                            ),
                            (
                              icon: PhosphorIconsRegular.calendarBlank,
                              activeIcon: PhosphorIconsFill.calendarBlank,
                              label: 'Calendar',
                            ),
                            (
                              icon: PhosphorIconsRegular.chartLine,
                              activeIcon: PhosphorIconsFill.chartLine,
                              label: 'Insights',
                            ),
                            (
                              icon: PhosphorIconsRegular.bookOpenText,
                              activeIcon: PhosphorIconsFill.bookOpenText,
                              label: 'Advice',
                            ),
                            (
                              icon: PhosphorIconsRegular.chatCircleText,
                              activeIcon: PhosphorIconsFill.chatCircleText,
                              label: 'Messages',
                            ),
                          ],
                        ),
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
