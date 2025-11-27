import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_app_bar.dart';
import '../../theme/app_theme.dart';
import '../../services/progress_service.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progressService = Provider.of<ProgressService>(context);
    
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: GlassAppBar(
                title: 'Progress',
              ),
            ),
            
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Overall Progress
                  GlassCard(
                    gradient: true,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Text(
                            'Overall Progress',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 24),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 150,
                                height: 150,
                                child: CircularProgressIndicator(
                                  value: progressService.overallProgress / 100,
                                  strokeWidth: 12,
                                  backgroundColor: AppTheme.neutralGray,
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                    AppTheme.primaryOrange,
                                  ),
                                ),
                              ),
                              Text(
                                '${progressService.overallProgress}%',
                                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                  color: AppTheme.primaryOrange,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Module Progress
                  Text(
                    'Module Progress',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  _buildModuleProgress(context, 'Listening', 0.45, Colors.blue),
                  const SizedBox(height: 12),
                  _buildModuleProgress(context, 'Reading', 0.60, Colors.green),
                  const SizedBox(height: 12),
                  _buildModuleProgress(context, 'Writing', 0.30, Colors.purple),
                  const SizedBox(height: 12),
                  _buildModuleProgress(context, 'Speaking', 0.55, AppTheme.primaryOrange),
                  
                  const SizedBox(height: 24),
                  
                  // Study Stats
                  Text(
                    'Study Statistics',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GlassCard(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.local_fire_department,
                                  size: 40,
                                  color: AppTheme.primaryOrange,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${progressService.studyStreak}',
                                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                    color: AppTheme.primaryOrange,
                                  ),
                                ),
                                Text(
                                  'Day Streak',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GlassCard(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.access_time,
                                  size: 40,
                                  color: AppTheme.primaryOrange,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${progressService.weeklyHours}h',
                                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                    color: AppTheme.primaryOrange,
                                  ),
                                ),
                                Text(
                                  'This Week',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildModuleProgress(BuildContext context, String module, double progress, Color color) {
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  module,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppTheme.neutralGray,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ],
        ),
      ),
    );
  }
}
