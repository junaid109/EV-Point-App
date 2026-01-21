import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/storage_service.dart';

class SessionDetailsScreen extends StatefulWidget {
  const SessionDetailsScreen({super.key});

  @override
  State<SessionDetailsScreen> createState() => _SessionDetailsScreenState();
}

class _SessionDetailsScreenState extends State<SessionDetailsScreen> 
    with TickerProviderStateMixin {
  
  // Mock Data
  double _kWh = 0.0;
  double _cost = 0.0;
  bool _isCharging = true;
  final double _ratePerKWh = 0.79;

  @override
  void initState() {
    super.initState();
    _startChargingSimulation();
  }

  void _startChargingSimulation() {
    // Simulate charging progress
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted || !_isCharging) return false;
      setState(() {
        _kWh += 0.1;
        _cost = _kWh * _ratePerKWh;
      });
      return true;
    });
  }

  void _stopCharging() async {
    setState(() => _isCharging = false);
    
    // Save Session
    final session = ChargingSession(
      date: DateTime.now(),
      kwh: _kWh,
      cost: _cost,
      location: 'Home Charger', // Or dynamic if we passed it in
    );
    await StorageService().saveSession(session);

    if (!mounted) return;

    // Navigate back or to receipt
    // Navigate back or to receipt
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Row(
          children: [
            const Icon(Icons.check_circle, color: AppColors.success, size: 30)
              .animate()
              .scale(duration: 400.ms, curve: Curves.elasticOut),
            const SizedBox(width: 10),
            const Text('Session Complete', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              'Total Energy: ${_kWh.toStringAsFixed(1)} kWh\nTotal Cost: £${_cost.toStringAsFixed(2)}',
              style: const TextStyle(color: Colors.white70),
            ).animate().fadeIn(delay: 200.ms),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
               Navigator.pop(ctx); // Close dialog
               Navigator.pop(context); // Close screen
            },
            child: const Text('Close'),
          )
        ],
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Charging Session'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Spacer(),
            
            // Central Charging Indicator
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _isCharging ? AppColors.primary : AppColors.surfaceHighlight,
                  width: 4,
                ),
                boxShadow: [
                  if (_isCharging)
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      blurRadius: 30,
                      spreadRadius: 10,
                    )
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     Icon(
                      Icons.electric_bolt, 
                      size: 60, 
                      color: _isCharging ? AppColors.primary : Colors.grey
                     ).animate(
                        onPlay: (controller) => controller.repeat(reverse: true),
                      ).scale(
                        duration: 1.seconds, 
                        begin: const Offset(1, 1), 
                        end: const Offset(1.2, 1.2)
                      ),
                     const SizedBox(height: 16),
                     Text(
                       _isCharging ? 'Charging...' : 'Finished',
                       style: const TextStyle(
                         color: Colors.white,
                         fontSize: 20,
                         fontWeight: FontWeight.w500
                       ),
                     ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Stats Grid
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.surfaceHighlight),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStat('Energy', '${_kWh.toStringAsFixed(1)} kWh'),
                  Container(width: 1, height: 40, color: AppColors.surfaceHighlight),
                  _buildStat('Cost', '£${_cost.toStringAsFixed(2)}'),
                ],
              ),
            ),
            
            const SizedBox(height: 32),

            // Stop Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _stopCharging,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Stop Charging'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ],
    );
  }
}
