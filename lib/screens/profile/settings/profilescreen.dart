import 'package:flutter/material.dart';

import '../components/accountsettingscreen.dart';
import '../components/linkaccount.dart';
import '../components/profile_info_page.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Profile settings', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "We'd like to learn some more about you",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
              ),
              const SizedBox(height: 20),
              _buildProfileInfo(context),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(child: _buildSettingItem(context, Icons.coffee, 'My interests', 'Choose preferences')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildSettingItem(context, Icons.group, 'My family', 'Add relatives')),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _buildSettingItem(context, Icons.person_add_outlined, 'My companions', 'Add companions')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildSettingItem(context, Icons.lock_outline, 'My coordinators', 'Add assistants')),
                ],
              ),
              const SizedBox(height: 40),
              const Text('Account', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _buildSettingItem(context, Icons.credit_card, 'Payment', 'Manage options')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildSettingItem(context, Icons.link, 'Link account', 'Digital and social')),
                ],
              ),
              const SizedBox(height: 20),
              _buildSettingItem(context, Icons.person_outline, 'Account settings', 'Password and more'),
              const SizedBox(height: 40),
              _buildLogoutButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileInfo(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProfileInfoScreen()),
        );
      },
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey[300],
            child: const Text('MJ', style: TextStyle(fontSize: 20, color: Colors.black)),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Muluh Penn Junior Patrick',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('ndahili14@gmail.com',
                  style: TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(BuildContext context, IconData icon, String title, String subtitle) {
    return GestureDetector(
      onTap: () {
        if (title == 'Link account') {
          _showLinkAccountBottomSheet(context);
        } else if (title == 'Account settings') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AccountSettingsScreen()),
          );
        }
        // Handle other item taps...
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 24, color: Colors.black),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[300]!),
          bottom: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Log out', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  void _showLinkAccountBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.4,
          minChildSize: 0.3,
          maxChildSize: 0.4,
          expand: false,
          builder: (_, controller) {
            return SingleChildScrollView(
              controller: controller,
              child: const LinkAccountBottomSheet(),
            );
          },
        );
      },
    );
  }
}