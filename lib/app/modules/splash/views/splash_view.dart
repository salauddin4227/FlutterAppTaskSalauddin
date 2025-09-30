import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Access the controller to trigger its initialization
    final splashController = controller;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App logo/icon
            Container(
              width: 180,
              height: 180,
              child: Image.asset(
                  'assets/icon/car.png'
                ),
            ),

            const SizedBox(height: AppDimensions.paddingM),

            // App name
            Text(
              AppStrings.onboardingTitle1,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppDimensions.paddingM),

            // Tagline
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 38.0),
              child: Text(
                AppStrings.onboardingSubtitle1,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 200),

            // Loading indicator
            SpinKitCircle(size:60,color: AppColors.primary)
          ],
        ),
      ),
    );
  }
}
