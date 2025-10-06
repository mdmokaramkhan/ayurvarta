import 'package:flutter/material.dart';
import '../../models/diet_plan_models.dart';
import '../../services/diet_plan_service.dart';
import '../../utils/constants.dart';
import '../../widgets/ayurveda_app_bar.dart';
import 'diet_plan_display_screen.dart';

class DietPlanFormScreen extends StatefulWidget {
  const DietPlanFormScreen({super.key});

  @override
  State<DietPlanFormScreen> createState() => _DietPlanFormScreenState();
}

class _DietPlanFormScreenState extends State<DietPlanFormScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLoading = false;

  // Form data
  DoshaValues _prakriti = DoshaValues(vata: 5, pitta: 3, kapha: 2);
  DoshaValues _vikriti = DoshaValues(vata: 5, pitta: 3, kapha: 2);
  String _agni = 'Moderate';
  String _ama = 'Moderate';
  String _dietType = 'Vegetarian';
  List<String> _selectedAllergies = [];
  List<String> _selectedCuisines = [];
  String _season = 'Winter';
  String _primaryGoal = 'Improve overall health';

  @override
  void initState() {
    super.initState();
    _loadCachedProfile();
  }

  void _loadCachedProfile() async {
    final cachedProfile = await DietPlanService.instance.getCachedUserProfile();
    if (cachedProfile != null) {
      setState(() {
        _prakriti = cachedProfile.profile.prakriti;
        _vikriti = cachedProfile.profile.vikriti;
        _agni = cachedProfile.health.agni;
        _ama = cachedProfile.health.ama;
        _dietType = cachedProfile.dietPreferences.dietType;
        _selectedAllergies = cachedProfile.dietPreferences.allergies;
        _selectedCuisines = cachedProfile.dietPreferences.cuisine;
        _season = cachedProfile.environment.season;
        _primaryGoal = cachedProfile.goals.primaryGoal;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AyurvedaAppBar(
        title: 'Create Your Diet Plan',
      ),
      body: Column(
        children: [
          _buildProgressIndicator(),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (page) => setState(() => _currentPage = page),
              children: [
                _buildDoshaPage(),
                _buildHealthPage(),
                _buildPreferencesPage(),
                _buildEnvironmentPage(),
                _buildGoalsPage(),
              ],
            ),
          ),
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: List.generate(5, (index) {
              return Expanded(
                child: Container(
                  height: 4,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: index <= _currentPage ? AppColors.primary : Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Text(
            'Step ${_currentPage + 1} of 5',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildDoshaPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Dosha Constitution',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Rate each dosha from 1-10 based on your natural constitution (Prakriti) and current state (Vikriti)',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          
          // Prakriti
          Text('Natural Constitution (Prakriti)', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          _buildDoshaSlider('Vata', _prakriti.vata, (value) {
            setState(() => _prakriti = DoshaValues(vata: value, pitta: _prakriti.pitta, kapha: _prakriti.kapha));
          }),
          _buildDoshaSlider('Pitta', _prakriti.pitta, (value) {
            setState(() => _prakriti = DoshaValues(vata: _prakriti.vata, pitta: value, kapha: _prakriti.kapha));
          }),
          _buildDoshaSlider('Kapha', _prakriti.kapha, (value) {
            setState(() => _prakriti = DoshaValues(vata: _prakriti.vata, pitta: _prakriti.pitta, kapha: value));
          }),
          
          const SizedBox(height: 24),
          
          // Vikriti
          Text('Current State (Vikriti)', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          _buildDoshaSlider('Vata', _vikriti.vata, (value) {
            setState(() => _vikriti = DoshaValues(vata: value, pitta: _vikriti.pitta, kapha: _vikriti.kapha));
          }),
          _buildDoshaSlider('Pitta', _vikriti.pitta, (value) {
            setState(() => _vikriti = DoshaValues(vata: _vikriti.vata, pitta: value, kapha: _vikriti.kapha));
          }),
          _buildDoshaSlider('Kapha', _vikriti.kapha, (value) {
            setState(() => _vikriti = DoshaValues(vata: _vikriti.vata, pitta: _vikriti.pitta, kapha: value));
          }),
        ],
      ),
    );
  }

  Widget _buildDoshaSlider(String dosha, int value, Function(int) onChanged) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(dosha, style: Theme.of(context).textTheme.bodyLarge),
            Text('$value', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: value.toDouble(),
          min: 1,
          max: 10,
          divisions: 9,
          onChanged: (newValue) => onChanged(newValue.round()),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildHealthPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Health Assessment',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Help us understand your current digestive health',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          
          // Agni (Digestive Fire)
          Text('Digestive Fire (Agni)', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildDropdown(
            value: _agni,
            items: DietPlanService.getAgniOptions(),
            onChanged: (value) => setState(() => _agni = value!),
          ),
          const SizedBox(height: 16),
          
          // Ama (Toxins)
          Text('Toxin Level (Ama)', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildDropdown(
            value: _ama,
            items: DietPlanService.getAmaOptions(),
            onChanged: (value) => setState(() => _ama = value!),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Diet Preferences',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Tell us about your dietary preferences and restrictions',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          
          // Diet Type
          Text('Diet Type', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildDropdown(
            value: _dietType,
            items: DietPlanService.getDietTypes(),
            onChanged: (value) => setState(() => _dietType = value!),
          ),
          const SizedBox(height: 24),
          
          // Allergies
          Text('Allergies & Restrictions', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildMultiSelectChips(
            options: DietPlanService.getCommonAllergies(),
            selectedItems: _selectedAllergies,
            onSelectionChanged: (selected) => setState(() => _selectedAllergies = selected),
          ),
          const SizedBox(height: 24),
          
          // Cuisine
          Text('Preferred Cuisines', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildMultiSelectChips(
            options: DietPlanService.getCuisineOptions(),
            selectedItems: _selectedCuisines,
            onSelectionChanged: (selected) => setState(() => _selectedCuisines = selected),
          ),
        ],
      ),
    );
  }

  Widget _buildEnvironmentPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Environment',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Your environment affects your dietary needs',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          
          // Season
          Text('Current Season', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildDropdown(
            value: _season,
            items: DietPlanService.getSeasons(),
            onChanged: (value) => setState(() => _season = value!),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Health Goals',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'What is your primary health goal?',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          
          // Primary Goal
          Text('Primary Goal', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildDropdown(
            value: _primaryGoal,
            items: DietPlanService.getHealthGoals(),
            onChanged: (value) => setState(() => _primaryGoal = value!),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(
    {required String value, required List<String> items, required Function(String?) onChanged}) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildMultiSelectChips({
    required List<String> options,
    required List<String> selectedItems,
    required Function(List<String>) onSelectionChanged,
  }) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: options.map((option) {
        final isSelected = selectedItems.contains(option);
        return FilterChip(
          label: Text(option),
          selected: isSelected,
          onSelected: (selected) {
            final newSelection = List<String>.from(selectedItems);
            if (selected) {
              newSelection.add(option);
            } else {
              newSelection.remove(option);
            }
            onSelectionChanged(newSelection);
          },
        );
      }).toList(),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (_currentPage > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: const Text('Previous'),
              ),
            ),
          if (_currentPage > 0) const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleNextButton,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_currentPage < 4 ? 'Next' : 'Generate Diet Plan'),
            ),
          ),
        ],
      ),
    );
  }

  void _handleNextButton() {
    if (_currentPage < 4) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _generateDietPlan();
    }
  }

  void _generateDietPlan() async {
    setState(() => _isLoading = true);

    final request = DietPlanRequest(
      profile: UserProfile(prakriti: _prakriti, vikriti: _vikriti),
      health: HealthInfo(agni: _agni.toLowerCase(), ama: _ama.toLowerCase()),
      dietPreferences: DietPreferences(
        dietType: _dietType.toLowerCase(),
        allergies: _selectedAllergies,
        cuisine: _selectedCuisines,
      ),
      environment: Environment(season: _season.toLowerCase()),
      goals: Goals(primaryGoal: _primaryGoal),
    );

    final dietPlan = await DietPlanService.instance.generateDietPlan(request);

    setState(() => _isLoading = false);

    if (dietPlan != null && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => DietPlanDisplayScreen(dietPlan: dietPlan),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to generate diet plan. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}