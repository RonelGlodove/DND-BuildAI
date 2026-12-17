import 'package:flutter_test/flutter_test.dart';
import 'package:dnd_build_ai/main.dart';

void main() {
  Future<void> openLogin(WidgetTester tester) async {
    await tester.pumpWidget(const Loading());
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();
  }

  testWidgets('loading opens the login screen', (WidgetTester tester) async {
    await openLogin(tester);

    expect(find.text('Sign in as client'), findsOneWidget);
  });

  testWidgets('new client link opens registration', (
    WidgetTester tester,
  ) async {
    await openLogin(tester);

    final createAccount = find.text('Create a client account');
    await tester.ensureVisible(createAccount);
    await tester.tap(createAccount);
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
  });

  testWidgets('sample sign-in opens the menu', (WidgetTester tester) async {
    await openLogin(tester);

    final signIn = find.text('Sign in as client');
    await tester.ensureVisible(signIn);
    await tester.tap(signIn);
    await tester.pumpAndSettle();

    expect(find.text('CLIENT WORKSPACE'), findsOneWidget);
  });
}
