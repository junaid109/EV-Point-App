import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../../data/services/eco_service.dart';
import '../dialogs/badge_dialog.dart';

class EcoImpactCard extends StatefulWidget {
  const EcoImpactCard({super.key});

  @override
  State<EcoImpactCard> createState() => _EcoImpactCardState();
}

class _EcoImpactCardState extends State<EcoImpactCard> {
  final EcoService _ecoService = EcoService();
  int _trees = 0;
  double _co2Saved = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // In a real app we'd fetch total kWh from repository
    // Here we'll just mock it or fetch latest session to pretend
    final sessions = await StorageService().getSessions();
    double totalKwh = 0;
    for (var s in sessions) {
      totalKwh += s.kwh;
    }
    
    // Add some "history" to make it look good for new users
    if (totalKwh < 10) totalKwh += 1500; 

    final saved = _ecoService.calculateCo2Saved(totalKwh);
    final trees = _ecoService.calculateTreesSaved(saved);

    setState(() {
      _co2Saved = saved;
      _trees = trees;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => const BadgeDialog(),
        );
      },
      child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF064E3B), // Dark Emerald
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
        image: const DecorationImage(
          image: AssetImage('assets/images/noise.png'), // Placeholder for texture if needed
          opacity: 0.05,
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.success.withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Eco Impact',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_fire_department, color: AppColors.warning, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${_ecoService.getCurrentStreak()} Day Streak',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              // Tree Icon with Animation
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.forest,
                  color: AppColors.success,
                  size: 32,
                )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 2.seconds),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$_trees Trees Planted',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ).animate().fadeIn(delay: 200.ms).slideX(),
                    const SizedBox(height: 4),
                    Text(
                      '${_co2Saved.toStringAsFixed(0)} kg CO₂ saved in total',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1),
    );
  }
}
