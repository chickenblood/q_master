import 'package:dots_indicator/dots_indicator.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../model/workout.dart';
import '../ui/adaptive_buttons.dart';
import '../ui/adaptive_icons.dart';
import '../ui/adaptive_scaffold.dart';
import '../utils/shared_app_prefs.dart';

// Use theme colorScheme.primary for accent color

final class BeatdownBrowser extends StatefulWidget {
  final Workout workout;

  const BeatdownBrowser({super.key, required this.workout});

  @override
  State<BeatdownBrowser> createState() => _BeatdownBrowserState();
}

class _BeatdownBrowserState extends State<BeatdownBrowser> {
  final _pageIndex = ValueNotifier<int>(0);
  final _pageController = PageController();
  double _initialScale = 1.0;

  @override
  void dispose() {
    _pageController.dispose();
    _pageIndex.dispose();
    super.dispose();
  }

  // Calculate the total number of pages with their content, based on exercises
  List<List<String>> _calculatePages({required int exercisesPerPage}) {
    if (exercisesPerPage <= 0) return [];
    final pages = <List<String>>[];

    for (final section in widget.workout.sections) {
      final pageContent = <String>[];

      for (final exercise in section.exercises.indexed) {
        pageContent.add(exercise.$2);
        if (((exercise.$1 + 1) % exercisesPerPage) == 0) {
          pages.add(List.of(pageContent));
          pageContent.clear();
        }
      }
      if (pageContent.isNotEmpty) {
        pages.add(List.of(pageContent));
        pageContent.clear();
      }
    }
    return pages;
  }

  String _exerciseTypeAtPage({
    required int pageIndex,
    required int exercisesPerPage,
  }) {
    if (exercisesPerPage <= 0) return '';
    var cumulativePages = 0;
    final sections = widget.workout.sections;
    for (final section in sections) {
      cumulativePages += (section.exercises.length / exercisesPerPage).ceil();
      if (pageIndex < cumulativePages) return section.name;
    }
    return sections.isNotEmpty ? sections.first.name : '';
  }

  void _onNextPage(
    BuildContext context, {
    required int pageIndex,
    required int pageCount,
  }) {
    if ((pageIndex + 1) < pageCount) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }

  void _handleScaleStart(ScaleStartDetails details) {
    final prefs = SharedAppPrefs.instance;
    _initialScale =
        prefs.exercisesPerPage.value.toDouble() /
        SharedAppPrefs.maxExercisesPerPage;
    // Must reset to first page before changing exercises per page, so
    // that the current page index is still valid.
    _pageIndex.value = 0;
    _pageController.jumpToPage(0);
  }

  void _handleScaleUpdate(ScaleUpdateDetails details) {
    final prefs = SharedAppPrefs.instance;
    final maxPerPage = SharedAppPrefs.maxExercisesPerPage;

    late double updatedScale;
    if (details.scale >= 1.0) {
      updatedScale = _initialScale + (details.scale - 1);
    } else if (details.scale < 1.0) {
      updatedScale = _initialScale - (1 - details.scale);
    }
    prefs.exercisesPerPage.value = (updatedScale * maxPerPage)
        .clamp(1, maxPerPage)
        .toInt();
  }

  /// Finds the largest whole-point font size from 12 to 60 that fits all
  /// exercise lines within the page, including their vertical padding.
  ///
  /// Measures wrapping with the current text direction, locale, and text
  /// scaling. Returns 12 when even that size does not fit; the surrounding
  /// [FittedBox] then scales the entire page down.
  double _pageFontSize(
    BuildContext context,
    BoxConstraints constraints,
    List<String> lines,
    TextStyle style,
    EdgeInsets textPadding,
  ) {
    bool fits(int fontSize) {
      var height = 0.0;
      for (final line in lines) {
        final painter = TextPainter(
          text: TextSpan(
            text: line,
            style: DefaultTextStyle.of(context).style
                .merge(style.copyWith(fontSize: fontSize.toDouble())),
          ),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          locale: Localizations.maybeLocaleOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        height += painter.height + textPadding.vertical;
        painter.dispose();
        if (height > constraints.maxHeight) return false;
      }
      return true;
    }

    var lower = 12;
    var upper = 60;
    while (lower < upper) {
      final candidate = (lower + upper + 1) ~/ 2;
      if (fits(candidate)) {
        lower = candidate;
      } else {
        upper = candidate - 1;
      }
    }
    return lower.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final SharedAppPrefs prefs = SharedAppPrefs.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([prefs.exercisesPerPage, _pageIndex]),
      builder: (_, _) {
        final exercisesPerPage = prefs.exercisesPerPage.value;
        final pages = _calculatePages(exercisesPerPage: exercisesPerPage);
        final sectionName = _exerciseTypeAtPage(
          pageIndex: _pageIndex.value,
          exercisesPerPage: exercisesPerPage,
        );
        return AdaptiveScaffold(
          body: SafeArea(
            child: GestureDetector(
              onScaleStart: _handleScaleStart,
              onScaleUpdate: _handleScaleUpdate,
              child: Column(
                children: [
                  // Red section identity bar
                  if (sectionName.isNotEmpty)
                    Container(
                      color: Theme.of(context).colorScheme.primary,
                      width: double.infinity,
                      height: 44,
                      child: Row(
                        children: [
                          AdaptiveIconButton(
                            icon: Icon(
                              AdaptiveIcons.back(context),
                              color: Theme.of(context).colorScheme.onPrimary,
                              size: 24,
                            ),
                            onPressed: () => Navigator.of(context).pop(),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          Expanded(
                            child: Text(
                              textAlign: .center,
                              sectionName.toUpperCase(),
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                                color: Theme.of(context).colorScheme.onPrimary,
                                overflow: .ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 32,
                          ), // To balance the back button
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (pages.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 12, bottom: 4),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: LinearProgressIndicator(
                                value: (_pageIndex.value + 1) / pages.length,
                                minHeight: 3,
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                        bottom: kTextTabBarHeight,
                      ),
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: pages.length,
                        onPageChanged: (index) => _pageIndex.value = index,
                        itemBuilder: (context, index) {
                          final pageLines = pages[index];
                          return Column(
                            crossAxisAlignment: .end,
                            children: [
                              Expanded(
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    final textStyle = TextStyle(
                                      fontWeight: FontWeight.w900,
                                      color:
                                          Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Theme.of(context)
                                                .colorScheme
                                                .onPrimary
                                          : Theme.of(context)
                                                .colorScheme
                                                .onSurface,
                                      letterSpacing: -2,
                                      height: 1.05,
                                    );
                                    const textPadding = EdgeInsets.symmetric(
                                      vertical: 8,
                                    );
                                    final fontSize = _pageFontSize(
                                      context,
                                      constraints,
                                      pageLines,
                                      textStyle,
                                      textPadding,
                                    );
                                    return FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: SizedBox(
                                        width: constraints.maxWidth,
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            minHeight: constraints.maxHeight,
                                          ),
                                          child: Column(
                                            mainAxisSize: .min,
                                            mainAxisAlignment: .spaceAround,
                                            crossAxisAlignment:
                                                exercisesPerPage == 1
                                                ? .center
                                                : .start,
                                            children: [
                                              for (final line in pageLines)
                                                Padding(
                                                  padding: textPadding,
                                                  child: Text(
                                                    line,
                                                    textAlign:
                                                        exercisesPerPage == 1
                                                        ? TextAlign.center
                                                        : TextAlign.left,
                                                    style: textStyle.copyWith(
                                                      fontSize: fontSize,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              SizedBox(
                                width: double.infinity,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 1,
                                  ),
                                  child: AdaptiveElevatedButton(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary,

                                    onPressed: () => _onNextPage(
                                      context,
                                      pageIndex: index,
                                      pageCount: pages.length,
                                    ),
                                    child: (index + 1) < pages.length
                                        ? Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                L10n.of(context)!
                                                    .beatdownBrowserNextLabel,
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.white54,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Flexible(
                                                child: Text(
                                                  '${pages[index + 1].first} →',
                                                  style: const TextStyle(
                                                    fontSize: 17,
                                                    fontWeight: FontWeight.w800,
                                                    color: Colors.white,
                                                  ),
                                                  textAlign: TextAlign.right,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 2,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Text(
                                            L10n.of(context)!
                                                .workoutCompleteText,
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.white,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                  if (pages.isNotEmpty)
                    DotsIndicator(
                      animate: true,
                      dotsCount: pages.length,
                      decorator: DotsDecorator(
                        color: Theme.of(context).colorScheme.onSurface
                            .withAlpha((0.24 * 255).round()),
                        activeColor: Theme.of(context).colorScheme.primary,
                      ),
                      position: _pageIndex.value.toDouble(),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
