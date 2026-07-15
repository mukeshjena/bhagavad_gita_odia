/// Search screen for finding verses by content, chapter, or verse number.
///
/// Features a text input field and instant results list.
/// Searches across Sanskrit (Odia script), meaning, explanation,
/// chapter number, and verse number.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/utils/string_utils.dart';
import '../../shared/widgets/empty_state.dart';
import 'search_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Auto-focus the search field
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(searchResultsProvider);
    final query = ref.watch(searchQueryProvider);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.shortestSide >= 600;
    final horizontalPadding =
        isTablet ? size.width * 0.1 : AppConstants.screenPadding;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ଖୋଜନ୍ତୁ'),
      ),
      body: Column(
        children: [
          // Search input
          Padding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              8,
              horizontalPadding,
              8,
            ),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: (value) {
                ref.read(searchQueryProvider.notifier).state = value;
              },
              decoration: InputDecoration(
                hintText: 'ଶ୍ଲୋକ, ଅର୍ଥ, ବା ଅଧ୍ୟାୟ ଖୋଜନ୍ତୁ...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _controller.clear();
                          ref.read(searchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  borderSide: BorderSide(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  borderSide: BorderSide(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  borderSide: BorderSide(
                    color: theme.colorScheme.primary,
                  ),
                ),
                filled: true,
                fillColor: theme.colorScheme.surface,
              ),
            ),
          ),

          // Results
          Expanded(
            child: query.isEmpty
                ? const EmptyState(
                    icon: Icons.search_rounded,
                    message: 'ଶ୍ଲୋକ ଖୋଜିବା ପାଇଁ ଟାଇପ୍ କରନ୍ତୁ',
                  )
                : results.isEmpty
                    ? const EmptyState(
                        icon: Icons.search_off_rounded,
                        message: 'କିଛି ମିଳିଲା ନାହିଁ',
                      )
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                          vertical: 4,
                        ),
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                          final result = results[index];
                          return _buildSearchResult(
                            context,
                            theme,
                            result,
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResult(
    BuildContext context,
    ThemeData theme,
    dynamic result,
  ) {
    final chapter = result.chapter;
    final verse = result.verse;

    return Card(
      child: InkWell(
        onTap: () => context.push(
          AppRoutes.versePath(chapter.chapter, verse.verse),
        ),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chapter and verse info
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'ଅଧ୍ୟାୟ ${StringUtils.toOdiaNumeral(chapter.chapter)} · ଶ୍ଲୋକ ${StringUtils.toOdiaNumeral(verse.verse)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Sanskrit preview
              Text(
                StringUtils.firstLine(verse.sanskritOdia),
                style: theme.textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),

              // Meaning preview
              Text(
                StringUtils.truncate(verse.meaning, maxLength: 80),
                style: theme.textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
