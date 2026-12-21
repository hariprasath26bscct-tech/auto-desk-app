import 'package:material_ui/material_ui.dart';

import '../../data/first_aid_guides.dart';
import '../../models/first_aid_guide.dart';
import '../../state/app_state.dart';
import '../../widgets/guide_card.dart';
import '../guide/guide_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({required this.appState, super.key});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final guides =
        firstAidGuides.where((guide) => appState.isFavorite(guide.id)).toList();
    final columns = MediaQuery.sizeOf(context).width > 650 ? 3 : 2;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saved guides',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Your go-to instructions, saved on this device.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ),
        if (guides.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.favorite_border_rounded,
                      size: 38,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'No saved guides yet',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Open any first-aid guide and tap the heart to keep it here.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final guide = guides[index];
                  return GuideCard(
                    guide: guide,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => GuideDetailScreen(
                          guide: guide,
                          appState: appState,
                        ),
                      ),
                    ),
                    trailing: IconButton(
                      tooltip: 'Remove ${guide.title} from saved guides',
                      onPressed: () => _toggleFavorite(context, guide),
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(
                        Icons.favorite,
                        color: Color(0xFFCF3D48),
                        size: 20,
                      ),
                    ),
                  );
                },
                childCount: guides.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 158,
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _toggleFavorite(
    BuildContext context,
    FirstAidGuide guide,
  ) async {
    try {
      await appState.toggleFavorite(guide.id);
    } on StateError catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message)),
      );
    }
  }
}
