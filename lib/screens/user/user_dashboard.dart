import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/goal_models.dart';
import '../../models/task_models.dart';
import '../../services/task_service.dart';
import '../../services/goal_service.dart';
import '../../services/consultation_booking_service.dart';
import '../../models/consultation_models.dart';

import '../../widgets/dialogs/add_task_dialog.dart';
import '../../widgets/dialogs/add_goal_dialog.dart';
import '../../utils/helpers.dart';
import '../../utils/constants.dart';

class UserDashboard extends StatefulWidget {
  const UserDashboard({super.key});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  final ConsultationBookingService _bookingService = ConsultationBookingService();

  @override
  void initState() {
    super.initState();
    _bookingService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<TaskService, GoalService>(
      builder: (context, taskService, goalService, child) {
        return CustomScrollView(
          slivers: [
            _buildModernAppBar(context),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 20),
                  _buildWelcomeCard(),
                  const SizedBox(height: 24),
                  _buildTodaysConsultations(),
                  const SizedBox(height: 24),
                  _buildDailyDoshaInsight(),
                  const SizedBox(height: 24),
                  _buildQuickActionsGrid(context, taskService, goalService),
                  const SizedBox(height: 24),
                  _buildWellnessOverview(taskService, goalService),
                  const SizedBox(height: 24),
                  _buildTodaysFocus(context, taskService, goalService),
                  const SizedBox(height: 24),
                  _buildAyurvedicRecommendations(),
                  const SizedBox(height: 24),
                  _buildProgressTracker(context, goalService),
                  const SizedBox(height: 32),
                ]),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildModernAppBar(BuildContext context) {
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
              AppColors.appBarGradientStart, // Light cream
              AppColors.appBarGradientEnd,   // Darker beige
              AppColors.appBarGradientDark,  // Even darker beige
            ],
            stops: const [0.0, 0.6, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.appBarGradientEnd.withOpacity(0.3),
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
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.eco,
                            color: AppColors.primary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ayurvarta',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              'Wellness Journey',
                              style: TextStyle(
                                color: AppColors.textSecondary,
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
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Builder(
                            builder: (context) => IconButton(
                              icon: Icon(
                                Icons.notifications_outlined,
                                color: AppColors.primary,
                                size: 22,
                              ),
                              onPressed: () => _showNotifications(context),
                              splashRadius: 24,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.person_outline,
                              color: AppColors.primary,
                              size: 22,
                            ),
                            onPressed: () => _showUserProfile(context),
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

  Widget _buildWelcomeCard() {
    final now = DateTime.now();
    final greeting = now.hour < 12
        ? 'Good Morning'
        : now.hour < 17
        ? 'Good Afternoon'
        : 'Good Evening';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.secondary.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              _getGreetingIcon(),
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$greeting!',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Begin your wellness journey today',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getGreetingIcon() {
    final hour = DateTime.now().hour;
    if (hour < 12) return Icons.wb_sunny;
    if (hour < 17) return Icons.wb_sunny_outlined;
    return Icons.nights_stay;
  }

  Widget _buildTodaysConsultations() {
    return AnimatedBuilder(
      animation: _bookingService,
      builder: (context, child) {
        final todaysBookings = _bookingService.todaysBookings;
        
        if (todaysBookings.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Today\'s Consultations',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[900],
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    // Navigate to assessment screen consultations
                    Navigator.pushNamed(context, '/assessment');
                  },
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...todaysBookings.map((booking) => _buildConsultationCard(booking)),
          ],
        );
      },
    );
  }

  Widget _buildConsultationCard(ConsultationBooking booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background, // Cream/beige background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: booking.statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  booking.typeIcon,
                  color: booking.statusColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.doctorName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.grey[900],
                      ),
                    ),
                    Text(
                      booking.doctorSpecialty,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: booking.statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  booking.statusDisplayName,
                  style: TextStyle(
                    color: booking.statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.access_time, size: 18, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                _formatConsultationTime(booking.scheduledDateTime),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '${booking.typeDisplayName} • ${booking.durationMinutes} min',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (booking.canStartCall && booking.type == ConsultationType.videoCall)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _startVideoCall(booking),
                icon: const Icon(Icons.video_call, size: 20),
                label: const Text('Join Video Call'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showConsultationDetails(booking),
                    icon: const Icon(Icons.info_outline, size: 18),
                    label: const Text('View Details'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: BorderSide(color: AppColors.primary),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () => _cancelConsultation(booking),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Cancel'),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _formatConsultationTime(DateTime dateTime) {
    final timeStr = '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    return timeStr;
  }

  void _startVideoCall(ConsultationBooking booking) {
    Navigator.pushNamed(context, '/video_call', arguments: {
      'booking': booking,
      'meetingLink': booking.meetingLink,
    });
  }

  void _showConsultationDetails(ConsultationBooking booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Consultation Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('Doctor', booking.doctorName),
            _buildDetailRow('Specialty', booking.doctorSpecialty),
            _buildDetailRow('Type', booking.typeDisplayName),
            _buildDetailRow('Time', _formatConsultationTime(booking.scheduledDateTime)),
            _buildDetailRow('Duration', '${booking.durationMinutes} minutes'),
            _buildDetailRow('Fee', '₹${booking.consultationFee.toInt()}'),
            _buildDetailRow('Status', booking.statusDisplayName),
            if (booking.notes != null && booking.notes!.isNotEmpty)
              _buildDetailRow('Notes', booking.notes!),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          if (booking.canStartCall && booking.type == ConsultationType.videoCall)
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _startVideoCall(booking);
              },
              child: const Text('Join Call'),
            ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  void _cancelConsultation(ConsultationBooking booking) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Cancel Consultation'),
        content: Text('Are you sure you want to cancel your consultation with ${booking.doctorName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await _bookingService.cancelBooking(booking.id);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Consultation cancelled successfully'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  Widget _buildDailyDoshaInsight() {
    final currentHour = DateTime.now().hour;
    final doshaTime = _getCurrentDoshaTime(currentHour);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background, // Cream/beige background
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: doshaTime['color'].withOpacity(0.2), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: doshaTime['color'].withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: doshaTime['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              doshaTime['icon'],
              color: doshaTime['color'],
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${doshaTime['name']} Time',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: doshaTime['color'],
                  ),
                ),
                Text(
                  doshaTime['description'],
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getCurrentDoshaTime(int hour) {
    if (hour >= 6 && hour < 10) {
      return {
        'name': 'Kapha',
        'color': AppColors.kapha,
        'icon': Icons.wb_sunny_outlined,
        'description': 'Perfect time for gentle exercise and light breakfast. Focus on energizing activities.',
      };
    } else if (hour >= 10 && hour < 14) {
      return {
        'name': 'Pitta',
        'color': AppColors.pitta,
        'icon': Icons.local_fire_department,
        'description': 'Peak digestive fire time. Ideal for your main meal and focused work.',
      };
    } else if (hour >= 14 && hour < 18) {
      return {
        'name': 'Vata',
        'color': AppColors.vata,
        'icon': Icons.air,
        'description': 'Time for creative activities and light snacks. Stay hydrated.',
      };
    } else {
      return {
        'name': 'Evening Kapha',
        'color': AppColors.kapha,
        'icon': Icons.nights_stay,
        'description': 'Wind down time. Perfect for relaxation, light dinner, and rest.',
      };
    }
  }

  Widget _buildQuickActionsGrid(BuildContext context, TaskService taskService, GoalService goalService) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            _buildActionCard(
              'Add Task',
              Icons.add_task,
              AppColors.primary,
              () => _showAddTaskDialog(context, taskService),
            ),
            _buildActionCard(
              'Create Goal',
              Icons.flag,
              AppColors.secondary,
              () => _showAddGoalDialog(context, goalService),
            ),
            _buildActionCard(
              'Diet Plan',
              Icons.restaurant_menu,
              AppColors.pitta,
              () => _navigateToDietPlan(context),
            ),
            _buildActionCard(
              'Meditation',
              Icons.spa,
              AppColors.kapha,
              () => _navigateToMeditation(context),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background, // Cream/beige background
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWellnessOverview(TaskService taskService, GoalService goalService) {
    final completedTasks = taskService.getCompletedTasksToday();
    final totalTasks = taskService.todayTasks.length;
    final activeGoals = goalService.activeGoals.length;
    final overallProgress = goalService.getOverallProgress();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background, // Cream/beige background
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.health_and_safety,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Wellness Overview',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildWellnessStat(
                  'Tasks Completed',
                  '$completedTasks/$totalTasks',
                  Icons.task_alt,
                  AppColors.vata,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildWellnessStat(
                  'Active Goals',
                  '$activeGoals',
                  Icons.flag,
                  AppColors.pitta,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildWellnessStat(
                  'Progress',
                  '${overallProgress.toStringAsFixed(0)}%',
                  Icons.trending_up,
                  AppColors.kapha,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWellnessStat(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildTodaysFocus(BuildContext context, TaskService taskService, GoalService goalService) {
    // Filter out completed tasks to hide them after completion
    final todayTasks = taskService.todayTasks
        .where((task) => task.status != TaskStatus.completed)
        .take(3)
        .toList();
    final topGoals = goalService.getTopPriorityGoals(limit: 2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Today\'s Focus',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            if (todayTasks.isNotEmpty || topGoals.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${todayTasks.length + topGoals.length} items',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (todayTasks.isEmpty && topGoals.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.background, // Cream/beige background
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primary.withOpacity(0.1)),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 48,
                  color: AppColors.vata.withOpacity(0.6),
                ),
                const SizedBox(height: 12),
                const Text(
                  'All tasks completed! 🎉',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Great job! Add more tasks or goals to continue your wellness journey',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        else
          Column(
            children: [
              if (todayTasks.isNotEmpty) ...[
                _buildFocusTaskSection(context, taskService, todayTasks),
                if (topGoals.isNotEmpty) const SizedBox(height: 16),
              ],
              if (topGoals.isNotEmpty)
                _buildFocusGoalSection(context, goalService, topGoals),
            ],
          ),
      ],
    );
  }

  Widget _buildFocusTaskSection(BuildContext context, TaskService taskService, List<Task> tasks) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background, // Cream/beige background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.task_alt,
                  color: AppColors.primary,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Priority Tasks',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${tasks.length}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...tasks.map((task) => _buildTaskFocusItem(context, task, taskService)),
        ],
      ),
    );
  }

  Widget _buildTaskFocusItem(BuildContext context, Task task, TaskService taskService) {
    final isCompleted = task.status == TaskStatus.completed;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCompleted ? AppColors.vata.withOpacity(0.05) : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted ? AppColors.vata.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () async {
              await taskService.toggleTaskStatus(task.id);
              // Show completion feedback
              if (task.status != TaskStatus.completed) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text('Task completed! Well done! 🎉'),
                      ],
                    ),
                    backgroundColor: AppColors.vata,
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              }
            },
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted ? AppColors.vata : AppColors.textSecondary,
                  width: 2,
                ),
                color: isCompleted ? AppColors.vata : Colors.transparent,
              ),
              child: isCompleted
                  ? Icon(
                      Icons.check,
                      size: 14,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isCompleted ? AppColors.textSecondary : AppColors.textPrimary,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Due today',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    if (task.priority == TaskPriority.high)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'High',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.red[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFocusGoalSection(BuildContext context, GoalService goalService, List<Goal> goals) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background, // Cream/beige background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.secondary.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.flag,
                  color: AppColors.secondary,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Active Goals',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${goals.length}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...goals.map((goal) => _buildGoalFocusItem(context, goal, goalService)),
        ],
      ),
    );
  }

  Widget _buildGoalFocusItem(BuildContext context, Goal goal, GoalService goalService) {
    final progress = goal.currentValue / goal.targetValue;
    final progressPercentage = (progress * 100).clamp(0, 100);
    
    return GestureDetector(
      onTap: () => _showGoalProgressDialog(context, goal, goalService),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: goal.color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: goal.color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: goal.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    goal.icon,
                    color: goal.color,
                    size: 14,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    goal.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Text(
                  '${progressPercentage.toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: goal.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: goal.color.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(goal.color),
                      minHeight: 6,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${goal.currentValue.toStringAsFixed(0)}/${goal.targetValue.toStringAsFixed(0)} ${goal.unit}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAyurvedicRecommendations() {
    final recommendations = _getAyurvedicRecommendations();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ayurvedic Recommendations',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: recommendations.length,
          itemBuilder: (context, index) {
            final recommendation = recommendations[index];
            return _buildRecommendationCard(
              recommendation['title']!,
              recommendation['description']!,
              recommendation['icon'] as IconData,
              recommendation['color'] as Color,
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecommendationCard(String title, String description, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background, // Cream/beige background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getAyurvedicRecommendations() {
    final hour = DateTime.now().hour;
    
    if (hour < 6) {
      return [
        {
          'title': 'Peaceful Sleep',
          'description': 'Deep rest for Kapha time. Focus on rejuvenation.',
          'icon': Icons.bedtime,
          'color': AppColors.kapha,
        },
        {
          'title': 'Gentle Breathing',
          'description': 'Pranayama to balance your energy flow.',
          'icon': Icons.air,
          'color': AppColors.vata,
        },
      ];
    } else if (hour < 10) {
      return [
        {
          'title': 'Morning Movement',
          'description': 'Light exercise to energize Kapha dominance.',
          'icon': Icons.fitness_center,
          'color': AppColors.kapha,
        },
        {
          'title': 'Warm Water',
          'description': 'Start your day with warm lemon water.',
          'icon': Icons.local_drink,
          'color': AppColors.pitta,
        },
      ];
    } else if (hour < 14) {
      return [
        {
          'title': 'Nourishing Meal',
          'description': 'Main meal during Pitta time for best digestion.',
          'icon': Icons.restaurant,
          'color': AppColors.pitta,
        },
        {
          'title': 'Mindful Eating',
          'description': 'Eat slowly and mindfully to aid digestion.',
          'icon': Icons.psychology,
          'color': AppColors.vata,
        },
      ];
    } else if (hour < 18) {
      return [
        {
          'title': 'Light Activity',
          'description': 'Gentle movement during Vata afternoon time.',
          'icon': Icons.directions_walk,
          'color': AppColors.vata,
        },
        {
          'title': 'Herbal Tea',
          'description': 'Soothing herbs to balance afternoon energy.',
          'icon': Icons.emoji_food_beverage,
          'color': AppColors.kapha,
        },
      ];
    } else if (hour < 22) {
      return [
        {
          'title': 'Light Dinner',
          'description': 'Easily digestible meal during evening Kapha.',
          'icon': Icons.dinner_dining,
          'color': AppColors.kapha,
        },
        {
          'title': 'Relaxation',
          'description': 'Wind down with gentle activities.',
          'icon': Icons.self_improvement,
          'color': AppColors.pitta,
        },
      ];
    } else {
      return [
        {
          'title': 'Prepare for Rest',
          'description': 'Begin your evening routine for better sleep.',
          'icon': Icons.bedtime,
          'color': AppColors.vata,
        },
        {
          'title': 'Digital Detox',
          'description': 'Reduce screen time before sleep.',
          'icon': Icons.phone_android,
          'color': AppColors.kapha,
        },
      ];
    }
  }

  Widget _buildProgressTracker(BuildContext context, GoalService goalService) {
    final activeGoals = goalService.activeGoals.take(3).toList();
    final overallProgress = goalService.getOverallProgress();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Progress Tracker',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '${overallProgress.toStringAsFixed(0)}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (activeGoals.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.background, // Cream/beige background
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primary.withOpacity(0.1)),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.track_changes,
                  size: 48,
                  color: AppColors.primary.withOpacity(0.5),
                ),
                const SizedBox(height: 12),
                const Text(
                  'No active goals to track',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Create goals to see your progress here',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => _showAddGoalDialog(context, goalService),
                  icon: const Icon(Icons.flag),
                  label: const Text('Create Goal'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          ...activeGoals.map((goal) => _buildProgressGoalCard(context, goal, goalService)),
      ],
    );
  }

  Widget _buildProgressGoalCard(BuildContext context, Goal goal, GoalService goalService) {
    final progress = goal.currentValue / goal.targetValue;
    final progressPercentage = (progress * 100).clamp(0, 100);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background, // Cream/beige background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: goal.color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: goal.color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: goal.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  goal.icon,
                  color: goal.color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${goal.currentValue.toStringAsFixed(0)}/${goal.targetValue.toStringAsFixed(0)} ${goal.unit}',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${progressPercentage.toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: goal.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: goal.color.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(goal.color),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _showGoalProgressDialog(context, goal, goalService),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Update Progress',
                    style: TextStyle(
                      fontSize: 14,
                      color: goal.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: goal.color,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Navigation and interaction methods
  void _showNotifications(BuildContext context) {
    Helpers.showInfoSnackBar(context, 'Notifications feature coming soon!');
  }

  void _showUserProfile(BuildContext context) {
    Helpers.showInfoSnackBar(context, 'User profile coming soon!');
  }

  void _navigateToDietPlan(BuildContext context) {
    Helpers.showInfoSnackBar(context, 'Diet plan feature coming soon!');
  }

  void _navigateToMeditation(BuildContext context) {
    Helpers.showInfoSnackBar(context, 'Meditation feature coming soon!');
  }

  void _showAddTaskDialog(BuildContext context, TaskService taskService) {
    showDialog(
      context: context,
      builder: (context) => AddTaskDialog(taskService: taskService),
    ).then((result) {
      if (result == true) {
        Helpers.showSuccessSnackBar(context, 'Task added successfully!');
      }
    });
  }

  void _showAddGoalDialog(BuildContext context, GoalService goalService) {
    showDialog(
      context: context,
      builder: (context) => AddGoalDialog(goalService: goalService),
    ).then((result) {
      if (result == true) {
        Helpers.showSuccessSnackBar(context, 'Goal created successfully!');
      }
    });
  }

  void _showGoalProgressDialog(
    BuildContext context,
    Goal goal,
    GoalService goalService,
  ) {
    showDialog(
      context: context,
      builder: (context) => _buildGoalProgressDialog(goal, goalService),
    );
  }





  Widget _buildGoalProgressDialog(Goal goal, GoalService goalService) {
    final TextEditingController progressController = TextEditingController();
    progressController.text = goal.currentValue.toString();

    return Builder(
      builder: (context) => AlertDialog(
        title: Text('Update ${goal.title}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current Progress: ${goal.currentValue} / ${goal.targetValue} ${goal.unit}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: goal.progressPercentage / 100,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(goal.color),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: progressController,
              decoration: InputDecoration(
                labelText: 'New Value',
                suffixText: goal.unit,
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newValue = double.tryParse(progressController.text);
              if (newValue != null) {
                goalService.updateGoalProgress(goal.id, newValue);
                Navigator.pop(context);
                Helpers.showSuccessSnackBar(context, 'Goal progress updated!');
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }




}
