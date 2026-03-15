import 'package:expense_tracker/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App renders', (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
