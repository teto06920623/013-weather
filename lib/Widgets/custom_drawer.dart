import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF14142B)),
            child: Center(
              child: Text(
                '📰  News App',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.sports),
            title: const Text('Sports'),
            onTap: () {
              Navigator.pop(context);
              DefaultTabController.of(context).animateTo(0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.science),
            title: const Text('Science'),
            onTap: () {
              Navigator.pop(context);
              DefaultTabController.of(context).animateTo(1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.business),
            title: const Text('Business'),
            onTap: () {
              Navigator.pop(context);
              DefaultTabController.of(context).animateTo(2);
            },
          ),
        ],
      ),
    );
  }
}