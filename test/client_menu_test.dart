import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dnd_build_ai/Views/client/menu.dart';

void main() {
  testWidgets(
    'dashboard header stays fixed and submit inquiry opens a fixed-header form',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: MenuScreen()));

      expect(find.text('CLIENT WORKSPACE'), findsOneWidget);

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -500),
      );
      await tester.pumpAndSettle();
      expect(find.text('CLIENT WORKSPACE'), findsOneWidget);

      final submitInquiry = find.text('Submit Inquiry');
      await tester.ensureVisible(submitInquiry);
      await tester.tap(submitInquiry);
      await tester.pumpAndSettle();

      expect(find.text("Let's talk about your space"), findsOneWidget);
      expect(find.text('+ Choose an image'), findsOneWidget);
      expect(find.text('living-room-reference.jpg'), findsNothing);
      expect(tester.widget<TextField>(find.byType(TextField).last).maxLines, 6);

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -700),
      );
      await tester.pumpAndSettle();

      expect(find.text("Let's talk about your space"), findsOneWidget);
    },
  );
}
