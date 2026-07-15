/// Chapters list screen displaying all 18 chapters.
///
/// Shows each chapter in a scrollable list with chapter number
/// (Odia numerals), name, and verse count.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../shared/widgets/chapter_card.dart';
import 'chapters_provider.dart';

class ChaptersScreen extends ConsumerWidget {
  const ChaptersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapters = ref.watch(chaptersProvider);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ଅଧ୍ୟାୟ ସମୂହ'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? size.width * 0.1 : AppConstants.screenPadding,
          vertical: 8,
        ),
        itemCount: chapters.length,
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          return ChapterCard(
            chapter: chapter,
            onTap: () => context.push(
              AppRoutes.chapterPath(chapter.chapter),
            ),
          );
        },
      ),
    );
  }
}
