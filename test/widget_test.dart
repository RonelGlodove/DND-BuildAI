import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dnd_build_ai/main.dart';

void main() {
  Future<void> openLogin(WidgetTester tester) async {
    await tester.pumpWidget(const Loading());
    await tester.pump(const Duration(milliseconds: 3100));
    await tester.pumpAndSettle();
  }

  testWidgets('loading screen stays visible before login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Loading());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.brightness, Brightness.light);
    expect(app.themeMode, ThemeMode.light);

    expect(find.text('Loading...'), findsOneWidget);
    expect(find.text('Sign in'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Loading...'), findsOneWidget);
    expect(find.text('Sign in'), findsNothing);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Loading...'), findsNothing);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('loading opens the login screen', (WidgetTester tester) async {
    await openLogin(tester);

    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Client'), findsNothing);
    expect(find.text('Administrator'), findsNothing);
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

    final signIn = find.text('Sign in');
    await tester.ensureVisible(signIn);
    await tester.tap(signIn);
    await tester.pumpAndSettle();

    expect(find.text('CLIENT WORKSPACE'), findsOneWidget);
  });
}
