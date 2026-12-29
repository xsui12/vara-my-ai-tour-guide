import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vara_my_ai_tour_guide/app/app.dart';

void main() {
  testWidgets('renders the VARA app shell', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: VaraApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('VARA'), findsWidgets);
    expect(find.text('VARA foundation'), findsOneWidget);
  });
}
