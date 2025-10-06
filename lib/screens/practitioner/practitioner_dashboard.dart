import 'package:flutter/material.dart';
import '../../widgets/common/stat_card.dart';
import '../../widgets/common/welcome_card.dart';
import '../../widgets/common/quick_action_card.dart';
import '../../widgets/common/activity_item.dart';
import '../../utils/helpers.dart';
import '../../utils/constants.dart';

class PractitionerDashboard extends StatelessWidget {
  const PractitionerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(context),
        SliverPadding(
          padding: const EdgeInsets.all(UIConstants.spacingM),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _buildPractitionerWelcomeCard(),
              const SizedBox(height: UIConstants.spacingM),
              _buildQuickStatsCard(),
              const SizedBox(height: UIConstants.spacingM),
              _buildPractitionerActionsGrid(context),
              const SizedBox(height: UIConstants.spacingM),
              _buildRecentActivityCard(),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      expandedHeight: 120,
      floating: true,
      snap: true,
      pinned: false,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary,
              AppColors.primaryLight,
              AppColors.secondary,
            ],
            stops: const [0.0, 0.6, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Logo and Brand
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.medical_services,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Practitioner Hub',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              'Manage & Monitor',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // Action buttons
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.notifications_outlined,
                              color: Colors.white,
                              size: 22,
                            ),
                            onPressed: () {
                              Helpers.showInfoSnackBar(
                                context,
                                'Notifications feature coming soon!',
                              );
                            },
                            splashRadius: 24,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.settings_outlined,
                              color: Colors.white,
                              size: 22,
                            ),
                            onPressed: () {
                              Helpers.showInfoSnackBar(
                                context,
                                'Settings feature coming soon!',
                              );
                            },
                            splashRadius: 24,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPractitionerWelcomeCard() {
    return WelcomeCard(
      greeting: 'Welcome',
      userName: 'Dr. Practitioner',
      subtitle:
          'Manage your patients and create personalized Ayurvedic treatment plans.',
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Today\'s Schedule',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '8 consultations scheduled',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.calendar_today, color: Colors.white, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStatsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quick Stats',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacingM),
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Active Patients',
                    value: '24',
                    icon: Icons.people,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: UIConstants.spacingM),
                Expanded(
                  child: StatCard(
                    title: 'Diet Plans',
                    value: '18',
                    icon: Icons.restaurant_menu,
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(width: UIConstants.spacingM),
                Expanded(
                  child: StatCard(
                    title: 'Consultations',
                    value: '156',
                    icon: Icons.medical_services,
                    color: AppColors.info,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPractitionerActionsGrid(BuildContext context) {
    final actions = [
      _QuickAction(
        icon: Icons.person_add,
        label: 'Add Patient',
        color: AppColors.primary,
        onTap: () => Helpers.showInfoSnackBar(
          context,
          'Add Patient feature coming soon!',
        ),
      ),
      _QuickAction(
        icon: Icons.auto_awesome,
        label: 'Generate Diet',
        color: AppColors.success,
        onTap: () => Helpers.showInfoSnackBar(
          context,
          'AI Diet Generation coming soon!',
        ),
      ),
      _QuickAction(
        icon: Icons.analytics,
        label: 'Analytics',
        color: AppColors.info,
        onTap: () =>
            Helpers.showInfoSnackBar(context, 'Analytics feature coming soon!'),
      ),
      _QuickAction(
        icon: Icons.book,
        label: 'Food Database',
        color: AppColors.warning,
        onTap: () =>
            Helpers.showInfoSnackBar(context, 'Food database coming soon!'),
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacingM),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                crossAxisSpacing: UIConstants.spacingM,
                mainAxisSpacing: UIConstants.spacingM,
              ),
              itemCount: actions.length,
              itemBuilder: (context, index) {
                final action = actions[index];
                return QuickActionCard(
                  icon: action.icon,
                  label: action.label,
                  color: action.color,
                  onTap: action.onTap,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivityCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Activity',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacingM),
            ActivityItem(
              icon: Icons.person_add,
              title: 'New patient registered',
              subtitle: 'John Doe - Vata imbalance consultation',
              color: AppColors.primary,
            ),
            ActivityItem(
              icon: Icons.restaurant_menu,
              title: 'Diet plan created',
              subtitle: 'Customized plan for Jane Smith',
              color: AppColors.success,
            ),
            ActivityItem(
              icon: Icons.analytics,
              title: 'Monthly report generated',
              subtitle: 'Patient progress analytics',
              color: AppColors.info,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}
