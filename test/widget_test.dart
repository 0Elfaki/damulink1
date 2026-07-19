import 'package:flutter_test/flutter_test.dart';

import 'package:blood_donor_app/main.dart';

void main() {
  testWidgets('App renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const BloodDonorApp());
    await tester.pump();
    expect(find.text('DamuLink'), findsOneWidget);
  });
}
