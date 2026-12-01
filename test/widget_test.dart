import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:misoles_labactivity11/dashboard_page.dart';
import 'package:misoles_labactivity11/image_upload_page.dart';
import 'package:misoles_labactivity11/login_screen.dart';
import 'package:misoles_labactivity11/register_screen.dart';

void main() {
  testWidgets('LoginScreen validates email and password and opens Register',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsWidgets);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);

    await tester.tap(find.text('Create an account'));
    await tester.pumpAndSettle();

    expect(find.text('Register'), findsWidgets);
    expect(find.text('Confirm Password'), findsOneWidget);
  });

  testWidgets('RegisterScreen validates mismatched passwords',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'student@example.com');
    await tester.enterText(fields.at(1), 'secret123');
    await tester.enterText(fields.at(2), 'different123');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pumpAndSettle();

    expect(find.text('Passwords do not match.'), findsOneWidget);
  });

  testWidgets('DashboardPage shows account email and opens ImageUploadPage',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardPage(username: 'student@example.com'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome, student@example.com!'), findsOneWidget);
    expect(find.text('Manage Student Records'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Upload Image'),
      200,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Upload Image'), findsOneWidget);

    await tester.tap(find.text('Upload Image'));
    await tester.pumpAndSettle();

    expect(find.byType(ImageUploadPage), findsOneWidget);
    expect(find.text('Cloudinary Image Upload'), findsOneWidget);
    expect(find.text('No image selected'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Upload Image'),
      200,
      scrollable: find.byType(Scrollable),
    );
    final uploadButton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Upload Image'),
    );
    expect(uploadButton.onPressed, isNull);
  });
}
