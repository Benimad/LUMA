import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:g1455/g1455.dart' as g;

import 'package:cycle_app/core/design_system/glass.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';
import 'package:cycle_app/core/design_system/pressable.dart';
import 'package:cycle_app/core/theme/app_theme.dart';

/// One tab: a line icon (bold when active) and its label.
typedef LumaTab = ({Ix icon, String label});

/// The app's bottom navigation (DESIGN.md 5 and 13): a frosted pill that
/// floats above the blush backdrop. The active tab sits on a soft rose
/// pill with a filled wine icon; labels are always visible.
class LumaTabBar extends StatelessWidget {
  const LumaTabBar({
    super.key,
    required this.tabs,
    required this.index,
    required this.onSelect,
  });

  final List<LumaTab> tabs;
  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    final padding = EdgeInsets.fromLTRB(
      14,
      AppSpacing.sm,
      14,
      bottom > 0 ? bottom : AppSpacing.md,
    );
    // Real Liquid Glass tab bar (iOS 26 style): the selection lifts into a
    // clear drop that magnifies the bar and can be dragged between tabs.
    if (context.findAncestorWidgetOfExactType<g.GlassHost>() != null) {
      // GlassTabBar lays out, draws its drop and hit-tests left to right
      // only. In RTL it gets the tabs in reverse inside an LTR box, so the
      // first tab sits on the right and a tap selects the tab under it.
      final rtl = Directionality.of(context) == TextDirection.rtl;
      final last = tabs.length - 1;
      int visual(int i) => rtl ? last - i : i;
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Padding(
          padding: padding,
          child: g.GlassTabBar(
            activeColor: AppColors.primary,
            selectedIndex: visual(index),
            onSelected: (v) {
              final i = visual(v);
              if (i != index) HapticFeedback.selectionClick();
              onSelect(i);
            },
            items: [
              for (var v = 0; v < tabs.length; v++)
                g.GlassTabItem(
                  label: tabs[visual(v)].label,
                  iconBuilder: (context, look) => LumaIcon(
                    look.selected
                        ? tabs[visual(v)].icon.asBold
                        : tabs[visual(v)].icon,
                    size: look.iconSize,
                    color: look.color,
                  ),
                ),
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: padding,
      child: LumaGlass(
        borderRadius: AppRadii.pillBorder,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Row(
          children: [
            for (var i = 0; i < tabs.length; i++)
              Expanded(
                child: _TabItem(
                  tab: tabs[i],
                  selected: i == index,
                  onTap: () {
                    if (i != index) HapticFeedback.selectionClick();
                    onSelect(i);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.tab,
    required this.selected,
    required this.onTap,
  });

  final LumaTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.plumSoft;
    return Semantics(
      selected: selected,
      child: LumaPressable(
        onPressed: onTap,
        pressedScale: 0.92,
        semanticLabel: tab.label,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              width: selected ? 52 : 40,
              height: 30,
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primarySoft
                    : const Color(0x00000000),
                borderRadius: AppRadii.pillBorder,
              ),
              child: Center(
                child: LumaIcon(
                  selected ? tab.icon.asBold : tab.icon,
                  size: 22,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              tab.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.caption.copyWith(
                fontSize: 11,
                color: color,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
