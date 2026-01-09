import 'package:flutter/material.dart';
import 'package:uuuu/models/navBarItem.dart';
final dashboardMenu = [
  NavItem(
    title: 'Dashboard',
    icon: Icons.dashboard_outlined,
    children: [
      NavItem(title: 'Analytics', icon:  Icons.analytics_outlined),
      NavItem(title: 'Performance', icon: Icons.remove),
    ],
  ),


  NavItem(
    title: 'Reports',
    icon: Icons.description_outlined,
  ),

  NavItem(
    title: 'Product',
    icon: Icons.shopping_bag_outlined,
  ),

  NavItem(
    title: 'Widgets',
    icon: Icons.widgets_outlined,
  ),

  NavItem(
    title: 'Elements',
    icon: Icons.extension_outlined,
    children: [
      NavItem(title: 'Buttons', icon: Icons.remove),
      NavItem(title: 'Cards', icon: Icons.remove),
      NavItem(title: 'Modals', icon: Icons.remove),
    ],
  ),

  NavItem(
    title: 'Pages',
    icon: Icons.layers_outlined,
    children: [
      NavItem(title: 'Profile', icon: Icons.remove),
      NavItem(title: 'Settings', icon: Icons.remove),
      NavItem(title: 'Pricing', icon: Icons.remove),
    ],
  ),

  NavItem(
    title: 'Calendar',
    icon: Icons.calendar_today_outlined,
  ),

  NavItem(
    title: 'Charts & Maps',
    icon: Icons.bar_chart_outlined,
    children: [
      NavItem(title: 'Line Charts', icon: Icons.remove),
      NavItem(title: 'Bar Charts', icon: Icons.remove),
      NavItem(title: 'Maps', icon: Icons.remove),
    ],
  ),

  NavItem(
    title: 'Authentication',
    icon: Icons.lock_outline,
    children: [
      NavItem(title: 'Login', icon: Icons.remove),
      NavItem(title: 'Register', icon: Icons.remove),
    ],
  ),

  NavItem(
    title: 'Link',
    icon: Icons.link_outlined,
  ),
];
