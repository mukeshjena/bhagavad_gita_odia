/// Settings screen for theme and font size configuration.
///
/// Provides theme selection (System/Light/Dark) and a font size
/// adjustment slider. All changes are persisted immediately.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = ref.watch(themeModeProvider);
    final currentFontSize = ref.watch(fontSizeProvider);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.shortestSide >= 600;
    final horizontalPadding =
        isTablet ? size.width * 0.1 : AppConstants.screenPadding;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ସେଟିଂସ୍'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Theme Section ──────────────────────────────
            Text(
              'ଥିମ୍',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            // System theme
            _ThemeOption(
              title: 'ସିଷ୍ଟମ୍',
              subtitle: 'ଡିଭାଇସ୍ ସେଟିଂ ଅନୁସାରେ',
              icon: Icons.brightness_auto_rounded,
              isSelected: currentTheme == ThemeMode.system,
              onTap: () {
                ref
                    .read(themeModeProvider.notifier)
                    .setThemeMode(ThemeMode.system);
              },
            ),

            // Light theme
            _ThemeOption(
              title: 'ଲାଇଟ୍',
              subtitle: 'ହାଲୁକା ରଙ୍ଗ',
              icon: Icons.light_mode_rounded,
              isSelected: currentTheme == ThemeMode.light,
              onTap: () {
                ref
                    .read(themeModeProvider.notifier)
                    .setThemeMode(ThemeMode.light);
              },
            ),

            // Dark theme
            _ThemeOption(
              title: 'ଡାର୍କ',
              subtitle: 'ଗାଢ଼ ରଙ୍ଗ',
              icon: Icons.dark_mode_rounded,
              isSelected: currentTheme == ThemeMode.dark,
              onTap: () {
                ref
                    .read(themeModeProvider.notifier)
                    .setThemeMode(ThemeMode.dark);
              },
            ),

            const SizedBox(height: 32),

            // ── Font Size Section ──────────────────────────
            Text(
              'ଅକ୍ଷର ଆକାର',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            // Font size preview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.cardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ଉଦାହରଣ ପାଠ୍ୟ',
                      style: TextStyle(
                        fontSize: currentFontSize,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ଧର୍ମକ୍ଷେତ୍ରେ କୁରୁକ୍ଷେତ୍ରେ ସମବେତା ଯୁୟୁତ୍ସବଃ',
                      style: TextStyle(
                        fontSize: currentFontSize,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Font size selector
            Row(
              children: [
                Text(
                  'ଛୋଟ',
                  style: theme.textTheme.bodySmall,
                ),
                Expanded(
                  child: Slider(
                    value: currentFontSize,
                    min: AppConstants.fontSizeSmall,
                    max: AppConstants.fontSizeExtraLarge,
                    divisions: 3,
                    label: _getFontSizeLabel(currentFontSize),
                    activeColor: theme.colorScheme.primary,
                    onChanged: (value) {
                      ref.read(fontSizeProvider.notifier).setFontSize(value);
                    },
                  ),
                ),
                Text(
                  'ବଡ଼',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            Center(
              child: Text(
                _getFontSizeLabel(currentFontSize),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),

            const SizedBox(height: 48),

            // App info
            Center(
              child: Column(
                children: [
                  Text(
                    AppConstants.appName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'ସଂସ୍କରଣ ୧.୦.୦',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getFontSizeLabel(double size) {
    if (size <= AppConstants.fontSizeSmall) return 'ଛୋଟ';
    if (size <= AppConstants.fontSizeMedium) return 'ମଧ୍ୟମ';
    if (size <= AppConstants.fontSizeLarge) return 'ବଡ଼';
    return 'ଅତି ବଡ଼';
  }
}

/// A selectable theme option tile.
class _ThemeOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        side: BorderSide(
          color: isSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface.withValues(alpha: 0.08),
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.cardPadding),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_circle_rounded,
                  color: theme.colorScheme.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
