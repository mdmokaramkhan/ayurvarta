import 'package:flutter/material.dart';
import '../../widgets/common/app_bar_gradient.dart';
import '../../utils/constants.dart';

class PractitionerAnalyticsScreen extends StatelessWidget {
  const PractitionerAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const AppBarGradient(title: 'Analytics Dashboard'),
        SliverFillRemaining(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.analytics, size: 80, color: AppColors.warning),
                const SizedBox(height: 20),
                Text(
                  'Analytics Dashboard',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  'Patient insights and treatment\neffectiveness analytics',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Analytics functionality
                  },
                  icon: const Icon(Icons.bar_chart),
                  label: const Text('View Reports'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
