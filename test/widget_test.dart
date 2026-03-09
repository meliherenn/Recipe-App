import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeApp());
    expect(find.text('Recipe App'), findsOneWidget);
  });
}
