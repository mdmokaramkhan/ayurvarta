import 'package:flutter/material.dart';
import '../../widgets/common/app_bar_gradient.dart';
import '../../utils/constants.dart';

class UserWellnessScreen extends StatelessWidget {
  const UserWellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const AppBarGradient(title: 'Wellness Hub'),
        SliverFillRemaining(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.health_and_safety, size: 80, color: AppColors.info),
                const SizedBox(height: 20),
                Text(
                  'Wellness Hub',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  'Yoga, meditation, and lifestyle\nguidance for holistic health',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Yoga functionality
                      },
                      icon: const Icon(Icons.self_improvement),
                      label: const Text('Yoga'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Meditation functionality
                      },
                      icon: const Icon(Icons.spa),
                      label: const Text('Meditation'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
