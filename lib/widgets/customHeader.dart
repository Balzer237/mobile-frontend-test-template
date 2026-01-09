import 'package:flutter/material.dart';

class CustomDashboardHeader extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return
      Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isMobile = constraints.maxWidth < 600;

            return Row(
              children: [
                // 1. Fil d'Ariane (Caché sur mobile très)
                if (!isMobile)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.home_outlined, size: 18, color: Colors.blue),
                      SizedBox(width: 8),
                      Text("Home", style: TextStyle(color: Colors.grey)),
                      Icon(Icons.chevron_right, size: 12, color: Colors.grey),
                      Text("Sales", style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  )
                else
                // Sur mobile, on affiche juste une icône ou un titre court
                  const Icon(Icons.home_outlined, color: Colors.blue),

                const Spacer(),

                // 2. Barre de Recherche ( s'adapte à l'espace restant)
                Flexible(
                  flex: 2,
                  child: Container(
                    height: 25,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Search anything...",
                        hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                        suffixIcon: Icon(Icons.search, size: 18, color: Colors.grey),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // 3. Notifications & Profil
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _badgeIcon(Icons.notifications_none_outlined, "21"),
                    const SizedBox(width: 8),
                    const CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage("https://i.pravatar.cc/150?u=ab"),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.more_vert, size: 20),
                      onPressed: () => Scaffold.of(context).openEndDrawer(),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _badgeIcon(IconData icon, String count) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon, color: Colors.grey, size: 22),
        Positioned(
          right: -2,
          top: -2,
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
            child: Text(count, style: const TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}