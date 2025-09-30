import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/location_controller.dart';

class LocationView extends GetView<LocationController> {
  const LocationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: const CustomAppBar(
          showBackButton: false,
        ),
        body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
              
              // Location illustration
              Container(
                width: 150,
                height: 150,
                child: Stack(
                  children: [
                    Center(
                      child: Container(
                        width: 180,
                        height: 120,
                        child: Image.asset("assets/icon/map.png"),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppDimensions.paddingM),
              
              // Title
              Center(
                child: Text(
                  'Enable Location',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: AppDimensions.paddingM),
              
              // Description
              Center(
                child: Text(
                  'Kindly allow us to access your location to provide you with suggestions for nearby salons',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 40),

              // Enable button
              Obx(() => CustomButton(
                text: 'Enable',
                onPressed: controller.enableLocation,
                isLoading: controller.isLoading.value,
              )),
              
              const SizedBox(height: AppDimensions.paddingM),
              
              // Skip button
              TextButton(
                onPressed: controller.skipLocation,
                child: Text(
                  'Skip, Not Now',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              
              const SizedBox(height: AppDimensions.paddingXL),
            ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}
