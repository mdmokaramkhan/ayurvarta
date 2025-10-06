import 'package:flutter/material.dart';
import '../../widgets/common/app_bar_gradient.dart';
import '../../utils/constants.dart';

class PractitionerPatientsScreen extends StatelessWidget {
  const PractitionerPatientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        AppBarGradient(
          title: AppStrings.patients,
          actions: [
            IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: () {
                // TODO: Add patient functionality
              },
            ),
          ],
        ),
        SliverFillRemaining(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people, size: 80, color: AppColors.primary),
                const SizedBox(height: 20),
                Text(
                  'Patients Management',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  'Manage your patient records,\ntrack treatment progress',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Add patient functionality
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add New Patient'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
