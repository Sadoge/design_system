import 'package:flutter_test/flutter_test.dart';

import 'package:design_system/main.dart' as app;

void main() {
  testWidgets('catalog host boots', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Design System Catalog'), findsOneWidget);
  });
}
