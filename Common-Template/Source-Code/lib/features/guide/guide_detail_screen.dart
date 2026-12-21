import 'package:material_ui/material_ui.dart';

import '../../models/first_aid_guide.dart';
import '../../state/app_state.dart';
import '../../widgets/emergency_call_button.dart';

class GuideDetailScreen extends StatelessWidget {
  const GuideDetailScreen({
    required this.guide,
    required this.appState,
    super.key,
  });

  final FirstAidGuide guide;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: Text(guide.title),
          actions: [
            IconButton(
              tooltip: appState.isFavorite(guide.id)
                  ? 'Remove from saved guides'
                  : 'Save guide',
              onPressed: () => _toggleFavorite(context),
              icon: Icon(
                appState.isFavorite(guide.id)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: appState.isFavorite(guide.id)
                    ? const Color(0xFFCF3D48)
                    : null,
              ),
            ),
          ],
        ),
        body: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: guide.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: guide.color.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(17),
                          ),
                          child: Icon(guide.icon, color: guide.color, size: 29),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                guide.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                guide.summary,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(height: 1.45),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  _SectionTitle(
                    icon: Icons.check_circle_outline_rounded,
                    title: 'What to do',
                    color: colors.primary,
                  ),
                  const SizedBox(height: 10),
                  for (var index = 0; index < guide.steps.length; index++)
                    _NumberedStep(number: index + 1, text: guide.steps[index]),
                  const SizedBox(height: 22),
                  const _SectionTitle(
                    icon: Icons.do_not_disturb_on_outlined,
                    title: 'What NOT to do',
                    color: Color(0xFFB63C43),
                  ),
                  const SizedBox(height: 10),
                  _BulletPanel(
                    items: guide.doNot,
                    color: const Color(0xFFB63C43),
                    background: const Color(0xFFFFF1F1),
                  ),
                  const SizedBox(height: 22),
                  const _SectionTitle(
                    icon: Icons.warning_amber_rounded,
                    title: 'When to get urgent help',
                    color: Color(0xFFB63C43),
                  ),
                  const SizedBox(height: 10),
                  _BulletPanel(
                    items: guide.warnings,
                    color: const Color(0xFF9A3038),
                    background: const Color(0xFFFFF1F1),
                  ),
                  const SizedBox(height: 18),
                  const EmergencyCallButton(),
                  const SizedBox(height: 10),
                  Text(
                    'Call only when urgent help is needed. The button opens '
                    'your phone dialer; it does not place a call automatically.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'This guide is general first-aid information, not a '
                    'diagnosis. Follow the emergency operator and healthcare '
                    'professional’s instructions.',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.45,
                        ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleFavorite(BuildContext context) async {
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.icon,
    required this.title,
    required this.color,
  });

  final IconData icon;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 21, color: color),
        const SizedBox(width: 9),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
      ],
    );
  }
}

class _NumberedStep extends StatelessWidget {
  const _NumberedStep({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$number',
                  style: TextStyle(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(text, style: const TextStyle(height: 1.45)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BulletPanel extends StatelessWidget {
  const _BulletPanel({
    required this.items,
    required this.color,
    required this.background,
  });

  final List<String> items;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            if (index > 0) const SizedBox(height: 11),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.priority_high_rounded, color: color, size: 19),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    items[index],
                    style: const TextStyle(height: 1.4),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
