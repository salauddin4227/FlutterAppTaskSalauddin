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

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({Key? key}) : super(key: key);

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
              key: controller.forgotPasswordFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimensions.paddingXL),
                  
                  // Title
                  Center(
                    child: Text(
                      AppStrings.forgotPasswordTitle,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingS),
                  
                  // Subtitle
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(left:20,right:20),
                      child: Text(
                        AppStrings.forgotPasswordSubtitle,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingXXL),
                  
                  // Email field
                  CustomTextField(
                    label: AppStrings.emailAddress,
                    hintText: 'pristia@gmail.com',
                    controller: controller.emailController,
                    validator: controller.validateEmail,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingXXL),
                  
                  // Continue button
                  CustomButton(
                    text: 'Continue',
                    onPressed: controller.sendVerificationCode,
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
