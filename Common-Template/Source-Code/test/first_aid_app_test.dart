import 'package:auto_desk/app/first_aid_app.dart';
import 'package:auto_desk/data/first_aid_guides.dart';
import 'package:auto_desk/state/app_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('includes all ten requested first-aid categories', () {
    expect(firstAidGuides, hasLength(10));
    expect(
      firstAidGuides.map((guide) => guide.id),
      containsAll([
        'bleeding',
        'burns',
        'fractures',
        'sprains',
        'nosebleed',
        'choking',
        'fainting',
        'animal-bites',
        'electric-shock',
        'cpr',
      ]),
    );
    for (final guide in firstAidGuides) {
      expect(guide.steps, isNotEmpty);
      expect(guide.doNot, isNotEmpty);
      expect(guide.warnings, isNotEmpty);
    }
  });

  test('favourites persist locally across app state reloads', () async {
    final state = await AppState.load();
    await state.toggleFavorite('choking');

    final reloadedState = await AppState.load();
    expect(reloadedState.isFavorite('choking'), isTrue);

    await reloadedState.toggleFavorite('choking');
    final finalState = await AppState.load();
    expect(finalState.isFavorite('choking'), isFalse);
    state.dispose();
    reloadedState.dispose();
    finalState.dispose();
  });

  testWidgets('search opens the guide and shows safety instructions', (
    tester,
  ) async {
    final state = await AppState.load();
    addTearDown(state.dispose);
    await tester.pumpWidget(FirstAidApp(appState: state));

    await tester.enterText(find.byType(TextField), 'choking');
    await tester.pumpAndSettle();
    expect(find.text('Choking'), findsOneWidget);
    expect(find.text('1 guides'), findsOneWidget);

    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choking'));
    await tester.pumpAndSettle();
    expect(find.text('What to do'), findsOneWidget);

    await tester.drag(
      find.byType(CustomScrollView).last,
      const Offset(0, -600),
    );
    await tester.pumpAndSettle();
    expect(find.text('What NOT to do'), findsOneWidget);
    expect(find.text('When to get urgent help'), findsOneWidget);

    await tester.fling(
      find.byType(CustomScrollView).last,
      const Offset(0, -1200),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Call emergency services'), findsOneWidget);
  });

  testWidgets('emergency button asks before handing off to the dialer', (
    tester,
  ) async {
    final state = await AppState.load();
    addTearDown(state.dispose);
    await tester.pumpWidget(FirstAidApp(appState: state));

    await tester.ensureVisible(find.text('Emergency help · 112'));
    await tester.tap(find.text('Emergency help · 112'));
    await tester.pumpAndSettle();
    expect(find.text('Call emergency services?'), findsOneWidget);
    expect(find.text('Continue to call'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Call emergency services?'), findsNothing);
  });
}
