import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../../../dashboard/presentation/screens/dashboard_screen.dart';

class CarSetupScreen extends StatefulWidget {
  const CarSetupScreen({super.key});

  @override
  State<CarSetupScreen> createState() => _CarSetupScreenState();
}

class _CarSetupScreenState extends State<CarSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _regController = TextEditingController();
  final _makeController = TextEditingController();

  @override
  void dispose() {
    _regController.dispose();
    _makeController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      // Save data locally
      final storage = StorageService();
      await storage.saveCarDetails(_regController.text, _makeController.text);

      if (mounted) {
         Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Your Vehicle'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Let\'s get you set up.',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ).animate().fadeIn().slideX(begin: -0.1),
                
                const SizedBox(height: 8),
                Text(
                  'Enter your vehicle details to optimize charging for your car.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ).animate().fadeIn(delay: 100.ms),

                const SizedBox(height: 32),

                // Registration Input
                _buildInputLabel('Registration Number'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _regController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    hintText: 'e.g. AB12 CDE',
                    prefixIcon: Icon(Icons.directions_car_filled_rounded),
                  ),
                  validator: (value) =>
                      value?.isEmpty ?? true ? 'Please enter registration' : null,
                ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

                const SizedBox(height: 24),

                // Make Input
                _buildInputLabel('Vehicle Make'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _makeController,
                  decoration: const InputDecoration(
                    hintText: 'e.g. Tesla, Nissan, Polestar',
                    prefixIcon: Icon(Icons.branding_watermark_rounded),
                  ),
                  validator: (value) =>
                      value?.isEmpty ?? true ? 'Please enter make' : null,
                ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

                const SizedBox(height: 48),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Continue'),
                  ),
                ).animate().fadeIn(delay: 400.ms).scale(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: AppColors.textSecondary,
      ),
    );
  }
}
