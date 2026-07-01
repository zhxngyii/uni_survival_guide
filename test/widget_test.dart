import 'package:flutter_test/flutter_test.dart';
import 'package:uni_survival_guide/main.dart';

void main() {
  testWidgets('App starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const UniSurvivalApp());

    expect(find.text('Uni Survival Guide'), findsOneWidget);
  });
}