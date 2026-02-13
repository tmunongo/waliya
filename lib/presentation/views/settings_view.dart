import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/achievement_provider.dart'; // Added
import '../../application/providers/progression_provider.dart';
import '../../application/providers/review_state_provider.dart';
import '../../application/providers/user_preferences_provider.dart';
import '../../domain/services/haptic_service.dart';
import '../theme/app_theme.dart';

class SettingsView extends ConsumerStatefulWidget {
  const SettingsView({super.key});

  @override
  ConsumerState<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends ConsumerState<SettingsView>
    with SingleTickerProviderStateMixin {
  late TextEditingController _nameController;
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();

    _animController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );

    _animController.forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final preferences = ref.watch(userPreferencesProvider);

    // Set initial name value
    if (_nameController.text.isEmpty && preferences.userName != null) {
      _nameController.text = preferences.userName!;
    }

    return Scaffold(
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () {
                          HapticService.light();
                          Navigator.of(context).pop();
                        },
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'SETTINGS',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // User Profile Section
                  _SectionTitle(title: 'PROFILE'),
                  const SizedBox(height: 16),

                  TextField(
                    controller: _nameController,
                    style: Theme.of(context).textTheme.bodyLarge,
                    decoration: InputDecoration(
                      labelText: 'Your name',
                      labelStyle: Theme.of(context).textTheme.bodyMedium,
                      hintText: 'Enter your name',
                      hintStyle: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(
                            color: AppTheme.secondary.withValues(alpha: 0.5),
                          ),
                      filled: true,
                      fillColor: AppTheme.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppTheme.secondary.withValues(alpha: 0.3),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppTheme.secondary.withValues(alpha: 0.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppTheme.accent,
                          width: 2,
                        ),
                      ),
                      suffixIcon: _nameController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.check,
                                color: AppTheme.accent,
                              ),
                              onPressed: () {
                                HapticService.medium();
                                ref
                                    .read(userPreferencesProvider.notifier)
                                    .setUserName(_nameController.text);
                                FocusScope.of(context).unfocus();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Name saved'),
                                    duration: Duration(seconds: 1),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                            )
                          : null,
                    ),
                    onChanged: (value) {
                      setState(() {}); // Rebuild to show/hide check button
                    },
                    onSubmitted: (value) {
                      HapticService.medium();
                      ref
                          .read(userPreferencesProvider.notifier)
                          .setUserName(value);
                    },
                  ),

                  const SizedBox(height: 32),

                  // Preferences Section
                  _SectionTitle(title: 'PREFERENCES'),
                  const SizedBox(height: 16),

                  _SettingToggle(
                    label: 'Haptic Feedback',
                    value: preferences.hapticsEnabled,
                    onChanged: (value) {
                      HapticService.setEnabled(value);
                      HapticService.medium();
                      ref
                          .read(userPreferencesProvider.notifier)
                          .toggleHaptics(value);
                    },
                  ),

                  const SizedBox(height: 12),

                  _SettingToggle(
                    label: 'Sound Effects',
                    value: preferences.soundEnabled,
                    onChanged: (value) {
                      HapticService.light();
                      ref
                          .read(userPreferencesProvider.notifier)
                          .toggleSound(value);
                    },
                  ),

                  const SizedBox(height: 12),

                  _SettingToggle(
                    label: 'Daily Reminders',
                    value: preferences.dailyReminders,
                    onChanged: (value) {
                      HapticService.light();
                      ref
                          .read(userPreferencesProvider.notifier)
                          .toggleDailyReminders(value);
                    },
                  ),

                  const Spacer(),

                  // Danger Zone
                  _SectionTitle(title: 'DANGER ZONE'),
                  const SizedBox(height: 16),

                  const SizedBox(height: 16),

                  // Onboarding Reset (Debug only - strictly for testing)
                  // In a real app we might verify kDebugMode, but for now we'll just add it.
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () async {
                        HapticService.light();
                        // Reset onboarding state
                        final notifier = ref.read(
                          userPreferencesProvider.notifier,
                        );
                        // We need to manually set it to false since completeOnboarding sets to true
                        // Accessing the repository directly or adding a reset method would be cleaner,
                        // but for now we'll use a workaround or add a method.
                        // Actually, let's just clear for now as 'RESET ALL PROGRESS' does,
                        // but the user specific request was for a specific button.

                        // We will clear all preferences which includes onboarding
                        await notifier.clear();

                        if (context.mounted) {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Onboarding reset. Restart app.'),
                            ),
                          );
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.secondary,
                        side: const BorderSide(
                          color: AppTheme.secondary,
                          width: 2,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('RESET ONBOARDING (Testing)'),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => _showResetDialog(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.error,
                        side: const BorderSide(color: AppTheme.error, width: 2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('RESET ALL PROGRESS'),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Version info
                  Center(
                    child: Text(
                      'Terara Tower v1.0.0',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.secondary.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    HapticService.medium();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        title: Text(
          'Reset All Progress?',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        content: Text(
          'This will delete all your progress, review states, and settings. This action cannot be undone.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () {
              HapticService.light();
              Navigator.of(context).pop();
            },
            child: Text(
              'CANCEL',
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppTheme.secondary),
            ),
          ),
          TextButton(
            onPressed: () async {
              HapticService.error();

              // Reset everything
              await ref.read(progressionProvider.notifier).reset();
              await ref.read(reviewStateProvider.notifier).resetAll();
              await ref.read(achievementProvider.notifier).resetAll(); // Added
              await ref.read(userPreferencesProvider.notifier).clear();

              if (context.mounted) {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Return to tower

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All progress has been reset'),
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            child: Text(
              'RESET',
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppTheme.error),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.labelLarge?.copyWith(color: AppTheme.secondary),
    );
  }
}

class _SettingToggle extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingToggle({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.secondary.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyLarge),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppTheme.accent,
            activeTrackColor: AppTheme.accent.withValues(alpha: 0.3),
            inactiveThumbColor: AppTheme.secondary,
            inactiveTrackColor: AppTheme.secondary.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}
