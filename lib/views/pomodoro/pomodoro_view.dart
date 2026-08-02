import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/pomodoro_provider.dart';

class PomodoroView extends StatelessWidget {
  const PomodoroView({super.key});

  @override
  Widget build(BuildContext context) {
    final pomodoro = Provider.of<PomodoroProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 650),
          child: Column(
            children: [
              Text(
                'Deep Work Focus Chamber',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Eliminate distractions and enter flow state with timed Pomodoro cycles',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Mode Tabs Switcher
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.darkBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildModeButton(
                      context,
                      label: 'Focus (25m)',
                      mode: PomodoroMode.focus,
                      currentMode: pomodoro.mode,
                      onTap: () => pomodoro.switchMode(PomodoroMode.focus),
                    ),
                    _buildModeButton(
                      context,
                      label: 'Short Break (5m)',
                      mode: PomodoroMode.shortBreak,
                      currentMode: pomodoro.mode,
                      onTap: () => pomodoro.switchMode(PomodoroMode.shortBreak),
                    ),
                    _buildModeButton(
                      context,
                      label: 'Long Break (15m)',
                      mode: PomodoroMode.longBreak,
                      currentMode: pomodoro.mode,
                      onTap: () => pomodoro.switchMode(PomodoroMode.longBreak),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),

              // Circular Animated Timer
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 280,
                    height: 280,
                    child: CircularProgressIndicator(
                      value: pomodoro.progressPercentage,
                      strokeWidth: 14,
                      backgroundColor: AppColors.darkBorder.withAlpha(100),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        pomodoro.mode == PomodoroMode.focus
                            ? AppColors.primary
                            : AppColors.secondary,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        pomodoro.formattedTime,
                        style: const TextStyle(
                          fontSize: 54,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        pomodoro.mode == PomodoroMode.focus
                            ? 'STAY FOCUSED'
                            : 'TAKE A BREAK',
                        style: TextStyle(
                          color: pomodoro.mode == PomodoroMode.focus
                              ? AppColors.primary
                              : AppColors.secondary,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Timer Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      if (pomodoro.isRunning) {
                        pomodoro.pauseTimer();
                      } else {
                        pomodoro.startTimer();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: pomodoro.isRunning
                          ? AppColors.warning
                          : AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                    ),
                    icon: Icon(
                      pomodoro.isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      size: 28,
                    ),
                    label: Text(
                      pomodoro.isRunning ? 'PAUSE' : 'START FOCUS',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton.icon(
                    onPressed: () => pomodoro.resetTimer(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.refresh_rounded, size: 22),
                    label: const Text('RESET'),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Session Summary Metrics
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatPill(
                    context,
                    label: 'Sessions Today',
                    value: '${pomodoro.completedSessions}',
                    icon: Icons.check_circle_outline,
                  ),
                  _buildStatPill(
                    context,
                    label: 'Focus Minutes',
                    value: '${pomodoro.totalFocusMinutesToday}m',
                    icon: Icons.timelapse,
                  ),
                  _buildStatPill(
                    context,
                    label: 'Daily Target',
                    value: '8 Sessions',
                    icon: Icons.flag_outlined,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeButton(
    BuildContext context, {
    required String label,
    required PomodoroMode mode,
    required PomodoroMode currentMode,
    required VoidCallback onTap,
  }) {
    final isSelected = mode == currentMode;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.darkTextSecondary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildStatPill(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
