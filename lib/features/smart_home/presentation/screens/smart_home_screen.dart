import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/solar_energy_chart.dart';

class SmartHomeScreen extends StatefulWidget {
  const SmartHomeScreen({super.key});

  @override
  State<SmartHomeScreen> createState() => _SmartHomeScreenState();
}

class _SmartHomeScreenState extends State<SmartHomeScreen> {
  bool _isSmartScheduleEnabled = true;
  bool _prioritizeSolar = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Home Energy'),
        automaticallyImplyLeading: false, // It's a tab
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Demonstration of Energy Management')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             // Energy Mix Header
             Container(
               padding: const EdgeInsets.all(20),
               decoration: BoxDecoration(
                 gradient: LinearGradient(
                   colors: [AppColors.surface, AppColors.surfaceHighlight.withValues(alpha: 0.5)],
                   begin: Alignment.topLeft,
                   end: Alignment.bottomRight,
                 ),
                 borderRadius: BorderRadius.circular(24),
                 border: Border.all(color: AppColors.surfaceHighlight),
               ),
               child: Column(
                 children: [
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       _buildEnergyStat('Solar', '3.4 kW', AppColors.warning),
                       _buildEnergyStat('Grid', '0.2 kW', AppColors.secondary),
                       _buildEnergyStat('Home', '1.1 kW', AppColors.primary),
                     ],
                   ),
                   const SizedBox(height: 24),
                   const Text(
                     'Energy Generation vs Usage (Today)',
                     style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                   ),
                   const SizedBox(height: 16),
                   const SolarEnergyChart(),
                 ],
               ),
             ),

             const SizedBox(height: 32),

             // Smart Controls
             Text(
               'Optimization Controls',
               style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
             ),
             const SizedBox(height: 16),

             Card(
               child: SwitchListTile(
                 activeColor: AppColors.primary,
                 title: const Text('Smart Schedule'),
                 subtitle: const Text('Charge only when rates are low (< 15p/kWh)'),
                 value: _isSmartScheduleEnabled,
                 onChanged: (val) => setState(() => _isSmartScheduleEnabled = val),
                 secondary: const Icon(Icons.savings, color: AppColors.primary),
               ),
             ),

             const SizedBox(height: 8),

             Card(
               child: SwitchListTile(
                  activeColor: AppColors.warning,
                  title: const Text('Solar Match'),
                  subtitle: const Text('Match charging speed to solar generation'),
                  value: _prioritizeSolar,
                  onChanged: (val) => setState(() => _prioritizeSolar = val),
                  secondary: const Icon(Icons.sunny, color: AppColors.warning),
               ),
             ),
             
             const SizedBox(height: 24),

             // Tariff Info
              Container(
               padding: const EdgeInsets.all(16),
               decoration: BoxDecoration(
                 color: const Color(0xFF064E3B), // Dark Green
                 borderRadius: BorderRadius.circular(16),
               ),
               child: Row(
                 children: [
                   const Icon(Icons.check_circle, color: AppColors.success),
                   const SizedBox(width: 16),
                   const Expanded(
                     child: Text(
                       'Your setup is optimized. You are saving ~£14/month with Smart Charging.',
                       style: TextStyle(color: Colors.white, height: 1.4),
                     ),
                   )
                 ],
               ),
             )
          ],
        ),
      ),
    );
  }

  Widget _buildEnergyStat(String label, String value, Color color) {
    return Column(
      children: [
        Icon(Icons.bolt, color: color),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
