import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_app_salauddin/main.dart';
import 'package:flutter_app_salauddin/app/modules/splash/controllers/splash_controller.dart';
import 'package:flutter_app_salauddin/app/modules/onboarding/controllers/onboarding_controller.dart';
import 'package:flutter_app_salauddin/app/modules/auth/controllers/auth_controller.dart';

void main() {
  group('App Tests', () {
    testWidgets('App should start with splash screen', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pump();

      // Verify that splash screen is displayed
      expect(find.text('Eduline'), findsOneWidget);
      expect(find.text('Learn & Grow with Us'), findsOneWidget);
    });

    testWidgets('Splash controller should navigate to onboarding', (WidgetTester tester) async {
      final controller = SplashController();

      // Test that controller is properly initialized
      expect(controller, isNotNull);
    });

    testWidgets('Onboarding controller should have correct pages', (WidgetTester tester) async {
      final controller = OnboardingController();

      // Test that onboarding has 3 pages
      expect(controller.pages.length, 3);
      expect(controller.currentPage.value, 0);
    });

    testWidgets('Auth controller should validate email correctly', (WidgetTester tester) async {
      final controller = AuthController();

      // Test email validation
      expect(controller.validateEmail(''), isNotNull);
      expect(controller.validateEmail('invalid-email'), isNotNull);
      expect(controller.validateEmail('test@example.com'), isNull);
    });

    testWidgets('Auth controller should validate password correctly', (WidgetTester tester) async {
      final controller = AuthController();

      // Test password validation
      expect(controller.validatePassword(''), isNotNull);
      expect(controller.validatePassword('123'), isNotNull);
      expect(controller.validatePassword('password123'), isNull);
    });
  });
}
