import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';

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
          backgroundColor: Colors.white,
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: SafeArea(
                child: Column(
                  children: [
                    Expanded(child: pages[_index]),
                    const Divider(height: 1),
                    BottomNavigationBar(
                      type: BottomNavigationBarType.fixed,
                      backgroundColor: Colors.white,
                      elevation: 0,
                      currentIndex: _index,
                      selectedItemColor: const Color(0xffb72561),
                      unselectedItemColor: const Color(0xff665e65),
                      selectedFontSize: 12,
                      unselectedFontSize: 11,
                      onTap: _select,
                      items: const [
                        BottomNavigationBarItem(
                          icon: Icon(PhosphorIconsRegular.calendarCheck),
                          label: 'Today',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(PhosphorIconsRegular.calendarBlank),
                          label: 'Calendar',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(PhosphorIconsRegular.chartLine),
                          label: 'Insights',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(PhosphorIconsRegular.bookOpenText),
                          label: 'Advice',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(PhosphorIconsRegular.chatCircleText),
                          label: 'Messages',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
