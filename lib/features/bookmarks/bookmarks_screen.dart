/// Bookmarks screen displaying all saved bookmarks.
///
/// Shows a list of bookmarked verses with chapter and verse info.
/// Supports tap-to-navigate and swipe-to-remove.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/utils/string_utils.dart';
import '../../data/datasource/gita_local_datasource.dart';
import '../../shared/widgets/empty_state.dart';
import 'bookmarks_provider.dart';

class BookmarksScreen extends ConsumerWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarks = ref.watch(bookmarksProvider);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.shortestSide >= 600;
    final horizontalPadding =
        isTablet ? size.width * 0.1 : AppConstants.screenPadding;

    // Sort bookmarks by chapter then verse
    final sortedBookmarks = bookmarks.toList()
      ..sort((a, b) {
        final aParts = a.split(':').map(int.parse).toList();
        final bParts = b.split(':').map(int.parse).toList();
        final chapterCompare = aParts[0].compareTo(bParts[0]);
        if (chapterCompare != 0) return chapterCompare;
        return aParts[1].compareTo(bParts[1]);
      });

    return Scaffold(
      appBar: AppBar(
        title: const Text('ବୁକ୍‌ମାର୍କ'),
      ),
      body: sortedBookmarks.isEmpty
          ? const EmptyState(
              icon: Icons.bookmark_outline_rounded,
              message: 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ବୁକ୍‌ମାର୍କ ନାହିଁ\nଶ୍ଲୋକ ପଢ଼ିବା ସମୟରେ ବୁକ୍‌ମାର୍କ କରନ୍ତୁ',
            )
          : ListView.builder(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 8,
              ),
              itemCount: sortedBookmarks.length,
              itemBuilder: (context, index) {
                final key = sortedBookmarks[index];
                final parts = key.split(':');
                final chapterId = int.parse(parts[0]);
                final verseId = int.parse(parts[1]);

                final chapter =
                    GitaLocalDatasource.instance.getChapter(chapterId);
                final verse =
                    GitaLocalDatasource.instance.getVerse(chapterId, verseId);

                if (chapter == null || verse == null) {
                  return const SizedBox.shrink();
                }

                return Dismissible(
                  key: Key(key),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) {
                    ref.read(bookmarksProvider.notifier).removeBookmark(key);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('ବୁକ୍‌ମାର୍କ ହଟାଗଲା'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius,
                      ),
                    ),
                    child: Icon(
                      Icons.delete_outline_rounded,
                      color: theme.colorScheme.error,
                    ),
                  ),
                  child: Card(
                    child: InkWell(
                      onTap: () => context.push(
                        AppRoutes.versePath(chapterId, verseId),
                      ),
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.cardPadding),
                        child: Row(
                          children: [
                            // Bookmark icon
                            Icon(
                              Icons.bookmark_rounded,
                              color: theme.colorScheme.primary,
                              size: 24,
                            ),
                            const SizedBox(width: 12),

                            // Verse info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'ଅଧ୍ୟାୟ ${StringUtils.toOdiaNumeral(chapterId)} · ଶ୍ଲୋକ ${StringUtils.toOdiaNumeral(verseId)}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    chapter.chapterName,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    StringUtils.truncate(
                                      StringUtils.firstLine(verse.sanskritOdia),
                                      maxLength: 50,
                                    ),
                                    style: theme.textTheme.bodySmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),

                            Icon(
                              Icons.chevron_right_rounded,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
