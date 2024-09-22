import 'package:flutter/material.dart';

import 'prof_info/add_details.dart';
import 'prof_info/per_info.dart';

class ProfileInfoScreen extends StatelessWidget {
  const ProfileInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Muluh Penn Junior Patrick', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildProfileAvatar(),
            const SizedBox(height: 30),
            _buildInfoSection(context, 'Personal information', 'Name, date of birth', () => _showPersonalInfoBottomSheet(context)),
            _buildInfoSection(context, 'Contact details', 'Email address, phone number', null),
            _buildInfoSection(context, 'Address details', 'Home and work address', () => _showAddressDetailsBottomSheet(context)),
            _buildInfoSection(context, 'Travel document', 'Passport details', null),
            _buildInfoSection(context, 'Study details', 'Institution, ID, graduation', null),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    return CircleAvatar(
      radius: 50,
      backgroundColor: Colors.grey[300],
      child: const Text(
        'MJ',
        style: TextStyle(fontSize: 36, color: Colors.black),
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context, String title, String subtitle, VoidCallback? onTap) {
    return Column(
      children: [
        ListTile(
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
        const Divider(),
      ],
    );
  }

  void _showPersonalInfoBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const PersonalInformationScreen(),
    );
  }

  void _showAddressDetailsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddressDetailsScreen(),
    );
  }
}