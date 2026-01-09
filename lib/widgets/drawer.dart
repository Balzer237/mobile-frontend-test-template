import 'package:flutter/material.dart';
import 'package:uuuu/models/navBarItem.dart';
import 'package:uuuu/utils/drawerData.dart';


class RightNavigationDrawer extends StatelessWidget {
  const RightNavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: dashboardMenu.length,
                itemBuilder: (_, i) {
                  return ExpandableNavItem(item: dashboardMenu[i]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExpandableNavItem extends StatefulWidget {
  final NavItem item;

  const ExpandableNavItem({super.key, required this.item});

  @override
  State<ExpandableNavItem> createState() => _ExpandableNavItemState();

}

class _ExpandableNavItemState extends State<ExpandableNavItem>
    with SingleTickerProviderStateMixin {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final hasChildren = widget.item.hasChildren;

    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            if (hasChildren) {
              setState(() => expanded = !expanded);
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(widget.item.icon, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.item.title,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                if (hasChildren)
                  AnimatedRotation(
                    turns: expanded ? .5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.keyboard_arrow_down),
                  ),
              ],
            ),
          ),
        ),

        /// Sous-menus
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 200),
          crossFadeState: expanded
              ? CrossFadeState.showFirst
              : CrossFadeState.showSecond,
          firstChild: Column(
            children: widget.item.children.map((child) {
              return Padding(
                padding: const EdgeInsets.only(left: 40),
                child: ListTile(
                  dense: true,
                  title: Text(
                    child.title,
                    style: const TextStyle(fontSize: 13),
                  ),
                  onTap: () {},
                ),
              );
            }).toList(),
          ),
          secondChild: const SizedBox.shrink(),
        ),
      ],
    );
  }
}


