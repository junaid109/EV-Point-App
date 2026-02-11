import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../../../auth/presentation/screens/welcome_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Map<String, String>? _carDetails;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    final details = await StorageService().getCarDetails();
    setState(() => _carDetails = details);
  }

  void _signOut() {
    // In a real app, clear tokens etc.
    // For now we just navigate back to Welcome
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Section
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.surfaceHighlight,
                  child: Icon(Icons.person, size: 40, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    'Driver',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'View Profile',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Vehicle Section
          const Padding(
            padding: EdgeInsets.only(left: 16, bottom: 8),
            child: Text(
              'My Vehicle',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.directions_car, color: AppColors.primary),
              title: Text(_carDetails?['make'] ?? 'Unknown Make'),
              subtitle: Text(_carDetails?['reg'] ?? 'No Registration'),
              trailing: const Icon(Icons.edit, color: AppColors.textSecondary),
              onTap: () {
                // Navigate to edit vehicle
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Edit Vehicle Coming Soon')),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // App Settings
          const Padding(
             padding: EdgeInsets.only(left: 16, bottom: 8),
             child: Text(
               'Preferences',
               style: TextStyle(
                 color: AppColors.textSecondary,
                 fontWeight: FontWeight.bold,
               ),
             ),
           ),
           Card(
             child: Column(
               children: [
                 SwitchListTile(
                   value: true,
                   onChanged: (val) {},
                   title: const Text('Smart Charging'),
                   subtitle: const Text('Optimize for off-peak rates'),
                   activeColor: AppColors.primary,
                 ),
                 const Divider(height: 1),
                 SwitchListTile(
                   value: true,
                   onChanged: (val) {},
                   title: const Text('Notifications'),
                   subtitle: const Text('When charging completes'),
                   activeColor: AppColors.primary,
                 ),
               ],
             ),
           ),

           const SizedBox(height: 32),
           
           OutlinedButton(
             onPressed: _signOut,
             style: OutlinedButton.styleFrom(
               foregroundColor: AppColors.error,
               side: const BorderSide(color: AppColors.error),
             ),
             child: const Text('Sign Out'),
           ),
        ],
      ),
    );
  }
}
