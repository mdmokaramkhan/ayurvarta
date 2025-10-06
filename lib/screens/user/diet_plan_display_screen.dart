import 'package:flutter/material.dart';
import '../../models/diet_plan_models.dart';
import '../../utils/constants.dart';
import '../../widgets/ayurveda_app_bar.dart';

class DietPlanDisplayScreen extends StatefulWidget {
  final DietPlanResponse dietPlan;

  const DietPlanDisplayScreen({
    super.key,
    required this.dietPlan,
  });

  @override
  State<DietPlanDisplayScreen> createState() => _DietPlanDisplayScreenState();
}

class _DietPlanDisplayScreenState extends State<DietPlanDisplayScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AyurvedaAppBar(
        title: 'Your Diet Plan',
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareDietPlan,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _regeneratePlan,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildProfileSummary(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildFoodGuidelinesTab(),
                _buildNutrientGuidelinesTab(),
                _buildMealTimingTab(),
                _buildLifestyleTab(),
                _buildDoshaAlertsTab(),
                _buildFlexibilityTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSummary() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary.withOpacity(0.1), AppColors.secondary.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.person, color: AppColors.primary, size: 24),
              const SizedBox(width: 8),
              Text(
                'Your Ayurvedic Profile',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildProfileRow('Constitution', widget.dietPlan.userProfile.dosha),
          _buildProfileRow('Diet Type', widget.dietPlan.userProfile.preferences.join(', ')),
          if (widget.dietPlan.userProfile.allergies.isNotEmpty)
            _buildProfileRow('Allergies', widget.dietPlan.userProfile.allergies.join(', ')),
          _buildProfileRow('Cuisine', widget.dietPlan.userProfile.cuisine.join(', ')),
        ],
      ),
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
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

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: AppColors.primary,
        unselectedLabelColor: Colors.grey,
        indicatorColor: AppColors.primary,
        tabs: const [
          Tab(text: 'Foods'),
          Tab(text: 'Nutrients'),
          Tab(text: 'Timing'),
          Tab(text: 'Lifestyle'),
          Tab(text: 'Alerts'),
          Tab(text: 'Tips'),
        ],
      ),
    );
  }

  Widget _buildFoodGuidelinesTab() {
    final categories = [
      ('Grains', widget.dietPlan.foodGuidelines.grains, Icons.grain),
      ('Vegetables', widget.dietPlan.foodGuidelines.vegetables, Icons.local_florist),
      ('Fruits', widget.dietPlan.foodGuidelines.fruits, Icons.apple),
      ('Proteins', widget.dietPlan.foodGuidelines.proteins, Icons.egg),
      ('Dairy', widget.dietPlan.foodGuidelines.dairy, Icons.local_drink),
      ('Spices', widget.dietPlan.foodGuidelines.spices, Icons.whatshot),
      ('Beverages', widget.dietPlan.foodGuidelines.beverages, Icons.local_cafe),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final (name, category, icon) = categories[index];
        return _buildFoodCategoryCard(name, category, icon);
      },
    );
  }

  Widget _buildFoodCategoryCard(String name, FoodCategory category, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        children: [
          if (category.canEat.isNotEmpty) ...[
            _buildFoodSection('✅ Recommended', category.canEat, Colors.green),
            const SizedBox(height: 8),
          ],
          if (category.avoid.isNotEmpty) ...[
            _buildFoodSection('❌ Avoid', category.avoid, Colors.red),
            const SizedBox(height: 8),
          ],
          if (category.notes.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.blue.shade700, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          'Important Notes',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.notes,
                      style: TextStyle(color: Colors.blue.shade700),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFoodSection(String title, List<String> items, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: items.map((item) => Chip(
              label: Text(item, style: const TextStyle(fontSize: 12)),
              backgroundColor: color.withOpacity(0.1),
              side: BorderSide(color: color.withOpacity(0.3)),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientGuidelinesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildNutrientCard(
            'Carbohydrates',
            widget.dietPlan.nutrientGuidelines.carbohydrates.suggestedRangePercent,
            widget.dietPlan.nutrientGuidelines.carbohydrates.notes,
            Icons.grain,
            Colors.orange,
          ),
          _buildNutrientCard(
            'Proteins',
            widget.dietPlan.nutrientGuidelines.proteins.suggestedRangePercent,
            widget.dietPlan.nutrientGuidelines.proteins.notes,
            Icons.fitness_center,
            Colors.red,
          ),
          _buildNutrientCard(
            'Fats',
            widget.dietPlan.nutrientGuidelines.fats.suggestedRangePercent,
            widget.dietPlan.nutrientGuidelines.fats.notes,
            Icons.opacity,
            Colors.yellow.shade700,
          ),
          _buildHydrationCard(),
        ],
      ),
    );
  }

  Widget _buildNutrientCard(String title, String percentage, String notes, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: color.withOpacity(0.3)),
                  ),
                  child: Text(
                    percentage,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              notes,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHydrationCard() {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.water_drop, color: Colors.blue, size: 24),
                const SizedBox(width: 12),
                Text(
                  'Hydration',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  ),
                  child: Text(
                    '${widget.dietPlan.nutrientGuidelines.hydration.waterIntakeLiters} liters',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              widget.dietPlan.nutrientGuidelines.hydration.notes,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealTimingTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildMealTimingCard('Breakfast', widget.dietPlan.mealTiming.breakfast, Icons.wb_sunny, Colors.orange),
          _buildMealTimingCard('Lunch', widget.dietPlan.mealTiming.lunch, Icons.wb_sunny_outlined, Colors.red),
          _buildMealTimingCard('Snack', widget.dietPlan.mealTiming.snack, Icons.cookie, Colors.green),
          _buildMealTimingCard('Dinner', widget.dietPlan.mealTiming.dinner, Icons.nights_stay, Colors.purple),
          if (widget.dietPlan.mealTiming.notes.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.schedule, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Timing Tips',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(widget.dietPlan.mealTiming.notes),
                  ],
                ),
              ),
            ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.straighten, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Portion Guidelines',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildPortionRow('Grains', widget.dietPlan.portionGuidelines.grains),
                  _buildPortionRow('Vegetables', widget.dietPlan.portionGuidelines.vegetables),
                  _buildPortionRow('Fruits', widget.dietPlan.portionGuidelines.fruits),
                  _buildPortionRow('Proteins', widget.dietPlan.portionGuidelines.proteins),
                  _buildPortionRow('Fats', widget.dietPlan.portionGuidelines.fats),
                  if (widget.dietPlan.portionGuidelines.notes.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      widget.dietPlan.portionGuidelines.notes,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealTimingCard(String meal, String time, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: Text(
          meal,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(time),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            time.split(' ').first,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPortionRow(String food, String portion) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(food),
          Text(
            portion,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildLifestyleTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildLifestyleCard('Exercise', widget.dietPlan.lifestyleRecommendations.exercise, Icons.fitness_center, Colors.green),
          _buildLifestyleCard('Sleep', widget.dietPlan.lifestyleRecommendations.sleep, Icons.bedtime, Colors.indigo),
          _buildLifestyleCard('Mental Health', widget.dietPlan.lifestyleRecommendations.mentalHealth, Icons.psychology, Colors.purple),
          _buildLifestyleCard('Detox', widget.dietPlan.lifestyleRecommendations.detox, Icons.spa, Colors.teal),
        ],
      ),
    );
  }

  Widget _buildLifestyleCard(String title, String content, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoshaAlertsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.dietPlan.doshaAlerts.length,
      itemBuilder: (context, index) {
        final alert = widget.dietPlan.doshaAlerts[index];
        final color = _getDoshaColor(alert.dosha);
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: color, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      '${alert.dosha} Alert',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  alert.alert,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFlexibilityTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildFlexibilityCard(
            'Food Rotation',
            widget.dietPlan.flexibilityOptions.foodRotation,
            Icons.rotate_right,
            Colors.blue,
          ),
          _buildFlexibilityCard(
            'Seasonal Adjustments',
            widget.dietPlan.flexibilityOptions.seasonalAdjustments,
            Icons.wb_sunny,
            Colors.orange,
          ),
          _buildFlexibilityCard(
            'Spice Variations',
            widget.dietPlan.flexibilityOptions.spiceVariations,
            Icons.whatshot,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildFlexibilityCard(String title, String content, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Color _getDoshaColor(String dosha) {
    switch (dosha.toLowerCase()) {
      case 'vata':
        return Colors.blue;
      case 'pitta':
        return Colors.red;
      case 'kapha':
        return Colors.green;
      default:
        return AppColors.primary;
    }
  }

  void _shareDietPlan() {
    // TODO: Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share functionality coming soon!')),
    );
  }

  void _regeneratePlan() {
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}