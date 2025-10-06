import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../services/diet_plan_service.dart';
import '../../models/diet_plan_models.dart';
import '../../widgets/ayurveda_app_bar.dart';
import 'diet_plan_form_screen.dart';
import 'diet_plan_display_screen.dart';

class UserDietScreen extends StatefulWidget {
  const UserDietScreen({super.key});

  @override
  State<UserDietScreen> createState() => _UserDietScreenState();
}

class _UserDietScreenState extends State<UserDietScreen> {
  DietPlanResponse? _cachedDietPlan;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCachedDietPlan();
  }

  void _loadCachedDietPlan() async {
    final dietPlan = await DietPlanService.instance.getCachedDietPlan();
    setState(() {
      _cachedDietPlan = dietPlan;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AyurvedaAppBar(
        title: 'Your Diet Plan',
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _cachedDietPlan != null
              ? _buildExistingPlan()
              : _buildNoPlan(),
    );
  }

  Widget _buildExistingPlan() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Diet Plan Summary Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.restaurant_menu, color: AppColors.primary, size: 32),
                      const SizedBox(width: 12),
                      Text(
                        'Your Personalized Diet Plan',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSummaryRow('Constitution', _cachedDietPlan!.userProfile.dosha),
                  _buildSummaryRow('Diet Type', _cachedDietPlan!.userProfile.preferences.join(', ')),
                  _buildSummaryRow('Cuisine', _cachedDietPlan!.userProfile.cuisine.join(', ')),
                  if (_cachedDietPlan!.userProfile.allergies.isNotEmpty)
                    _buildSummaryRow('Allergies', _cachedDietPlan!.userProfile.allergies.join(', ')),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => DietPlanDisplayScreen(dietPlan: _cachedDietPlan!),
                      ),
                    );
                  },
                  icon: const Icon(Icons.visibility),
                  label: const Text('View Full Plan'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const DietPlanFormScreen(),
                      ),
                    ).then((_) => _loadCachedDietPlan());
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('Update Plan'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Quick Tips Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline, color: AppColors.secondary, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        'Quick Tips for Today',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildTipItem('💧', 'Drink ${_cachedDietPlan!.nutrientGuidelines.hydration.waterIntakeLiters} liters of warm water'),
                  _buildTipItem('🍽️', 'Main meal: ${_cachedDietPlan!.mealTiming.lunch}'),
                  _buildTipItem('🌿', 'Focus on ${_cachedDietPlan!.userProfile.dosha.toLowerCase()}-pacifying foods'),
                ],
              ),
            ),
          ),
          
          const Spacer(),
          
          // Sample Diet Plan Button
          TextButton.icon(
            onPressed: _showSamplePlan,
            icon: const Icon(Icons.help_outline),
            label: const Text('Try Sample Plan'),
          ),
        ],
      ),
    );
  }

  Widget _buildNoPlan() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant_menu, size: 80, color: AppColors.success),
            const SizedBox(height: 20),
            Text(
              'Create Your Diet Plan',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            Text(
              'Get personalized nutrition recommendations\nbased on your Ayurvedic constitution',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const DietPlanFormScreen(),
                  ),
                ).then((_) => _loadCachedDietPlan());
              },
              icon: const Icon(Icons.add),
              label: const Text('Create Diet Plan'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _showSamplePlan,
              icon: const Icon(Icons.preview),
              label: const Text('Try Sample Plan'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipItem(String emoji, String tip) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              tip,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  void _showSamplePlan() async {
    setState(() => _isLoading = true);
    
    final sampleRequest = DietPlanService.instance.getSampleRequest();
    final dietPlan = await DietPlanService.instance.generateDietPlan(sampleRequest);
    
    setState(() => _isLoading = false);
    
    if (dietPlan != null && mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => DietPlanDisplayScreen(dietPlan: dietPlan),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to load sample plan. Please check your internet connection.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
