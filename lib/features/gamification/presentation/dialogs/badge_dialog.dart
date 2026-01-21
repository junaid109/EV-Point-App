import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';

class BadgeDialog extends StatelessWidget {
  const BadgeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Your Green Streak',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            const Icon(Icons.local_fire_department, color: AppColors.warning, size: 80)
                .animate()
                .scale(duration: 500.ms, curve: Curves.elasticOut)
                .then()
                .shimmer(duration: 1200.ms, color: Colors.orange),
            const SizedBox(height: 16),
            Text(
              '12 Day Streak!',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.warning,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            const Text(
              'You\'re on fire! Keep charging green to unlock more badges.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            
            // Badges Grid
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildBadge(context, Icons.electric_car, 'EV Pioneer', true),
                _buildBadge(context, Icons.forest, 'Tree Hugger', true),
                _buildBadge(context, Icons.solar_power, 'Sun Catcher', false),
              ],
            ),
            
            const SizedBox(height: 32),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Streak shared to social media!')),
                  );
                },
                icon: const Icon(Icons.share_rounded),
                label: const Text('Share Achievement'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(BuildContext context, IconData icon, String label, bool unlocked) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: unlocked ? AppColors.primary.withValues(alpha: 0.1) : Colors.black26,
            shape: BoxShape.circle,
            border: Border.all(
              color: unlocked ? AppColors.primary : Colors.grey.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Icon(
            icon,
            color: unlocked ? AppColors.primary : Colors.grey,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: unlocked ? Colors.white : Colors.grey,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
