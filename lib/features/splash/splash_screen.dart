/// Splash screen displayed during app initialization.
///
/// Shows the app logo and name while loading JSON data,
/// initializing Hive, and restoring user preferences.
/// Automatically navigates to [HomeScreen] once ready.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import 'splash_provider.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splashState = ref.watch(splashProvider);

    // Navigate to home when initialization is complete
    ref.listen(splashProvider, (previous, next) {
      next.whenData((_) {
        if (context.mounted) {
          context.go(AppRoutes.home);
        }
      });
    });

    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: splashState.when(
          loading: () => _buildSplashContent(context, theme),
          data: (_) => _buildSplashContent(context, theme),
          error: (error, _) => _buildErrorContent(context, theme, error),
        ),
      ),
    );
  }

  Widget _buildSplashContent(BuildContext context, ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // App logo
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            AppConstants.appLogoPath,
            width: 120,
            height: 120,
            errorBuilder: (context, error, stackTrace) => Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                size: 60,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),

        // App name
        Text(
          AppConstants.appName,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          AppConstants.appSubtitle,
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 48),

        // Loading indicator
        SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildErrorContent(
    BuildContext context,
    ThemeData theme,
    Object error,
  ) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 64,
            color: theme.colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            'ଆପ୍ ଲୋଡ୍ କରିବାରେ ତ୍ରୁଟି ହେଲା',
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            error.toString(),
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
