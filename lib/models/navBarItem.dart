import 'package:flutter/material.dart';

class NavItem {
  final String title;
  final IconData icon;
  final List<NavItem> children;

  const NavItem({
    required this.title,
    required this.icon,
    this.children = const [],
  });

  bool get hasChildren => children.isNotEmpty;
}
