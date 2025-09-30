import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import 'custom_button.dart';

class SuccessDialog extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
  final VoidCallback? onButtonPressed;
  final Widget? icon;
  final bool barrierDismissible;

  const SuccessDialog({
    Key? key,
    required this.title,
    required this.message,
    this.buttonText = 'Continue',
    this.onButtonPressed,
    this.icon,
    this.barrierDismissible = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Close button
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Get.back(),
                color: AppColors.textLight,
              ),
            ),
            
            const SizedBox(height: AppDimensions.paddingM),
            
            // Success icon
            icon ?? Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: 40,
                color: AppColors.primary,
              ),
            ),
            
            const SizedBox(height: AppDimensions.paddingL),
            
            // Title
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppDimensions.paddingM),
            
            // Message
            Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppDimensions.paddingXL),
            
            // Button
            CustomButton(
              text: buttonText,
              onPressed: onButtonPressed ?? () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }

  static void show({
    required String title,
    required String message,
    String buttonText = 'Continue',
    VoidCallback? onButtonPressed,
    Widget? icon,
    bool barrierDismissible = false,
  }) {
    Get.dialog(
      SuccessDialog(
        title: title,
        message: message,
        buttonText: buttonText,
        onButtonPressed: onButtonPressed,
        icon: icon,
        barrierDismissible: barrierDismissible,
      ),
      barrierDismissible: barrierDismissible,
    );
  }
}
