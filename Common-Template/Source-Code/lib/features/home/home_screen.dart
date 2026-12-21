import 'package:material_ui/material_ui.dart';

import '../../data/first_aid_guides.dart';
import '../../models/first_aid_guide.dart';
import '../../state/app_state.dart';
import '../../widgets/emergency_call_button.dart';
import '../../widgets/guide_card.dart';
import '../guide/guide_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({required this.appState, super.key});

  final AppState appState;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<FirstAidGuide> get _filteredGuides {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return firstAidGuides;
    return firstAidGuides
        .where(
          (guide) =>
              guide.title.toLowerCase().contains(query) ||
              guide.subtitle.toLowerCase().contains(query) ||
              guide.summary.toLowerCase().contains(query),
        )
        .toList();
  }

  void _openGuide(FirstAidGuide guide) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GuideDetailScreen(
          guide: guide,
          appState: widget.appState,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final guides = _filteredGuides;
    final columns = MediaQuery.sizeOf(context).width > 650 ? 3 : 2;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.medical_services_rounded,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'FIRST AID ASSIST',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: colors.primary,
                              letterSpacing: 1.15,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      Text(
                        'Ready when it matters',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Icon(Icons.wifi_off_rounded, color: colors.onSurfaceVariant),
                  const SizedBox(width: 6),
                  Text(
                    'Works offline',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              _WelcomeCard(
                  onEmergency: () => showEmergencyConfirmation(context)),
              const SizedBox(height: 20),
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search an injury or emergency',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      _query.isEmpty ? 'First-aid guides' : 'Search results',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  Text(
                    '${guides.length} guides',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ]),
          ),
        ),
        if (guides.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 48),
              child: Column(
                children: [
                  Icon(Icons.search_off_rounded,
                      size: 44, color: colors.outline),
                  const SizedBox(height: 12),
                  Text(
                    'No matching guides',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Try another injury or symptom.',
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
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final guide = guides[index];
                  return GuideCard(
                    guide: guide,
                    onTap: () => _openGuide(guide),
                    trailing: widget.appState.isFavorite(guide.id)
                        ? const Icon(
                            Icons.favorite,
                            color: Color(0xFFCF3D48),
                            size: 19,
                          )
                        : Icon(
                            Icons.arrow_forward_rounded,
                            color: colors.onSurfaceVariant,
                            size: 19,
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
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need help now?',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                const EmergencyCallButton(),
                const SizedBox(height: 10),
                Text(
                  'For life-threatening emergencies in India, call 112. '
                  'Follow the emergency operator’s instructions.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 18),
                Text(
                  'First-aid information is guidance, not a diagnosis or a '
                  'replacement for professional medical care.',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.onEmergency});

  final VoidCallback onEmergency;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1769AA), Color(0xFF25518A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -14,
            top: -18,
            child: Icon(
              Icons.health_and_safety_rounded,
              size: 112,
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'SIMPLE · PRACTICAL · OFFLINE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                'Know what to do.\nBe there for someone.',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      height: 1.14,
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 9),
              const Text(
                'Clear first-aid steps for the moments that matter.',
                style: TextStyle(color: Colors.white70, height: 1.35),
              ),
              const SizedBox(height: 17),
              OutlinedButton.icon(
                onPressed: onEmergency,
                icon: const Icon(Icons.call_rounded, size: 18),
                label: const Text('Emergency help · 112'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.65)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
