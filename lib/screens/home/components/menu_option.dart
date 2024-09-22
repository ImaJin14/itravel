// menu_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MenuScreen extends StatelessWidget {
  final List<MenuOption> menuOptions = [
    MenuOption(icon: Icons.notifications_none, title: "Notifications"),
    MenuOption(icon: Icons.bus_alert_rounded, title: "Travel alerts", hasArrow: true),
    MenuOption(icon: Icons.description_outlined, title: "Travel requirements"),
    MenuOption(icon: Icons.confirmation_number_outlined, title: "Check in"),
    MenuOption(icon: Icons.access_time, title: "Bus status"),
    MenuOption(icon: Icons.luggage, title: "Track my bag"),
    MenuOption(icon: Icons.shopping_bag_outlined, title: "iTravel Duty Free", hasArrow: true),
    MenuOption(icon: Icons.card_travel, title: "iTravel Holidays", hasArrow: true),
    MenuOption(icon: Icons.map_outlined, title: "Bus Station map"),
    MenuOption(icon: Icons.location_on_outlined, title: "Our offices"),
    MenuOption(icon: Icons.chat_bubble_outline, title: "Live chat"),
    MenuOption(icon: Icons.help_outline, title: "Help", hasArrow: true),
    MenuOption(icon: Icons.star_border, title: "Send feedback"),
    MenuOption(icon: Icons.settings, title: "Settings"),
    MenuOption(icon: Icons.mail_outline, title: "Subscribe to offers"),
    MenuOption(icon: Icons.lock_outline, title: "Privacy policy", hasArrow: true),
    MenuOption(icon: Icons.description_outlined, title: "Terms & conditions", hasArrow: true),
  ];

  MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        automaticallyImplyLeading: false, // This removes the default back button
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 20),
        itemCount: menuOptions.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(menuOptions[index].icon, color: Colors.black54),
            title: Text(
              menuOptions[index].title,
              style: const TextStyle(fontSize: 16),
            ),
            trailing: menuOptions[index].hasArrow
                ? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54)
                : null,
            onTap: () {
              // Handle option tap
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/svg/user.svg', height: 30),
                const SizedBox(width: 20),
                SvgPicture.asset('assets/svg/home.svg', height: 30),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'App version 24.07',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuOption {
  final IconData icon;
  final String title;
  final bool hasArrow;

  MenuOption({required this.icon, required this.title, this.hasArrow = false});
}