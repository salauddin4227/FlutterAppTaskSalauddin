import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/loading_overlay.dart';
import '../controllers/forgot_password_controller.dart';

class ResetPasswordView extends GetView<ForgotPasswordController> {
  const ResetPasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(),
      body: Obx(() => LoadingOverlay(
        isLoading: controller.isLoading.value,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
            child: Form(
              key: controller.resetPasswordFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimensions.paddingXL),
                  
                  // Title
                  Center(
                    child: Text(
                      AppStrings.resetPassword,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingS),
                  
                  // Subtitle
                  Center(
                    child: Text(
                      AppStrings.resetPasswordSubtitle,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: AppDimensions.paddingXXL),

                  // New password field
                  CustomTextField(
                    label: AppStrings.newPassword,
                    hintText: '••••••••',
                    controller: controller.newPasswordController,
                    validator: controller.validatePassword,
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.visibility_off),
                      onPressed: () {},
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingL),
                  
                  // Confirm password field
                  CustomTextField(
                    label: AppStrings.confirmPassword,
                    hintText: '••••••••',
                    controller: controller.confirmPasswordController,
                    validator: controller.validateConfirmPassword,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.visibility_off),
                      onPressed: () {},
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingXXL),
                  
                  // Submit button
                  CustomButton(
                    text: 'Submit',
                    onPressed: controller.resetPassword,
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingL),
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
}
