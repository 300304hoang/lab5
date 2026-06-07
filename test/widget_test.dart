import 'package:flutter_test/flutter_test.dart';
import 'package:lab5/main.dart';

void main() {
  testWidgets(
    'Pet Store app test',
        (WidgetTester tester) async {

      await tester.pumpWidget(
        const PetStoreApp(),
      );

      expect(
        find.text('Pet Store'),
        findsOneWidget,
      );

      expect(
        find.text('Dogs'),
        findsOneWidget,
      );

      expect(
        find.text('Cats'),
        findsOneWidget,
      );
    },
  );
}