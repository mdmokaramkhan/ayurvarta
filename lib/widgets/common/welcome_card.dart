import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class WelcomeCard extends StatelessWidget {
  final String greeting;
  final String userName;
  final String subtitle;
  final Widget? child;

  const WelcomeCard({
    super.key,
    required this.greeting,
    required this.userName,
    required this.subtitle,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: const EdgeInsets.all(UIConstants.spacingL),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(UIConstants.radiusL),
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primaryLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$greeting, $userName!',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: UIConstants.spacingS),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(UIConstants.radiusL),
                  ),
                  child: const Icon(Icons.spa, color: Colors.white, size: 30),
                ),
              ],
            ),
            if (child != null) ...[
              const SizedBox(height: UIConstants.spacingM),
              child!,
            ],
          ],
        ),
      ),
    );
  }
}
