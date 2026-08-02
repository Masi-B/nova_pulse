import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/health_provider.dart';

class HealthView extends StatelessWidget {
  const HealthView({super.key});

  @override
  Widget build(BuildContext context) {
    final health = Provider.of<HealthProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Health & Wellness Hub 🌿',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Monitor hydration, daily movement, sleep quality, and mental clarity',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.success.withAlpha(25),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.success.withAlpha(80)),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.favorite, color: AppColors.success, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Vitality Index 92%',
                      style: TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Top Vitals KPI Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 900
                  ? 4
                  : constraints.maxWidth > 600
                      ? 2
                      : 1;
              return GridView.count(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.9,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildVitalCard(
                    context,
                    title: 'Hydration',
                    value: '${health.waterMlDrank} / ${health.targetWaterMl} ml',
                    subtitle: '${health.waterGlassesDrank} of ${health.targetWaterGlasses} glasses',
                    icon: Icons.water_drop_outlined,
                    color: AppColors.secondary,
                  ),
                  _buildVitalCard(
                    context,
                    title: 'Step Counter',
                    value: '${health.stepsCount}',
                    subtitle: 'Goal: ${health.targetSteps} steps',
                    icon: Icons.directions_walk,
                    color: AppColors.success,
                  ),
                  _buildVitalCard(
                    context,
                    title: 'Sleep & Recovery',
                    value: '${health.sleepHours} hrs',
                    subtitle: 'Score: ${health.sleepQualityScore}% Optimal',
                    icon: Icons.bedtime_outlined,
                    color: AppColors.tertiary,
                  ),
                  _buildVitalCard(
                    context,
                    title: 'Active Energy',
                    value: '${health.caloriesBurned} kcal',
                    subtitle: '${health.activeMinutes} mins exercise',
                    icon: Icons.local_fire_department_outlined,
                    color: AppColors.warning,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 28),

          // Interactive Sections Grid
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 850) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _buildHydrationCard(context, health)),
                    const SizedBox(width: 20),
                    Expanded(flex: 2, child: _buildMoodCheckInCard(context, health)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildHydrationCard(context, health),
                    const SizedBox(height: 20),
                    _buildMoodCheckInCard(context, health),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 28),

          // Ergonomic & Wellness Reminders
          _buildWellnessTipsCard(context),
        ],
      ),
    );
  }

  Widget _buildVitalCard(
    BuildContext context, {
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 11,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHydrationCard(BuildContext context, HealthProvider health) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.water_drop, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text('Daily Water Intake', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 110,
                      height: 110,
                      child: CircularProgressIndicator(
                        value: health.waterProgress,
                        strokeWidth: 10,
                        backgroundColor: AppColors.darkBorder,
                        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondary),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(health.waterProgress * 100).toInt()}%',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text('Hydrated', style: TextStyle(fontSize: 10)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${health.waterMlDrank} ml of ${health.targetWaterMl} ml goal',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Drinking water regularly maintains energy levels and mental focus during deep work.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => health.addWaterGlass(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.secondary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('+1 Glass (250ml)'),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () => health.removeWaterGlass(),
                            icon: const Icon(Icons.remove_circle_outline),
                            tooltip: 'Remove 1 glass',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodCheckInCard(BuildContext context, HealthProvider health) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.psychology_outlined, color: AppColors.tertiary),
                const SizedBox(width: 8),
                Text('Mindfulness & Mood', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 8),
            Text('How are you feeling right now?', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildMoodChip(context, health, MoodType.energized, '⚡ Energized', AppColors.warning),
                _buildMoodChip(context, health, MoodType.calm, '🌿 Calm', AppColors.success),
                _buildMoodChip(context, health, MoodType.focused, '🎯 Focused', AppColors.primary),
                _buildMoodChip(context, health, MoodType.tired, '💤 Tired', AppColors.info),
                _buildMoodChip(context, health, MoodType.stressed, '🌋 Stressed', AppColors.danger),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: const [
                  Icon(Icons.self_improvement, color: AppColors.tertiary, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Suggested: 3-minute breathwork session to enter deep flow state.',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodChip(
    BuildContext context,
    HealthProvider health,
    MoodType mood,
    String label,
    Color color,
  ) {
    final isSelected = health.currentMood == mood;
    return ChoiceChip(
      selected: isSelected,
      label: Text(label),
      selectedColor: color.withAlpha(40),
      checkmarkColor: color,
      labelStyle: TextStyle(
        color: isSelected ? color : null,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      onSelected: (selected) {
        if (selected) health.setMood(mood);
      },
    );
  }

  Widget _buildWellnessTipsCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ergonomic & Well-being Reminders', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildTipTile(
                    context,
                    icon: Icons.remove_red_eye_outlined,
                    title: '20-20-20 Eye Rest',
                    description: 'Every 20 mins, look at something 20 feet away for 20 seconds.',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTipTile(
                    context,
                    icon: Icons.accessibility_new,
                    title: 'Posture Reset',
                    description: 'Keep back straight, shoulders relaxed, and feet flat on floor.',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTipTile(
                    context,
                    icon: Icons.directions_run,
                    title: 'Stand & Stretch',
                    description: 'Stand up and walk for 2 minutes after completing each Pomodoro.',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
