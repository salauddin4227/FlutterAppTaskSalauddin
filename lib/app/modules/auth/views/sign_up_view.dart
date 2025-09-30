import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/loading_overlay.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        onBackPressed: controller.goToSignIn,
      ),
      body: Obx(() => LoadingOverlay(
        isLoading: controller.isLoading.value,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimensions.paddingL),
                  
                  // Welcome title
                  Text(
                    AppStrings.welcomeToEduline,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingS),
                  
                  // Subtitle
                  Text(
                    AppStrings.letsJoinEduline,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.5,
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
                    textInputAction: TextInputAction.next,
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingL),
                  
                  // Full name field
                  CustomTextField(
                    label: AppStrings.fullName,
                    hintText: 'Pristia Candra',
                    controller: controller.fullNameController,
                    validator: controller.validateFullName,
                    textInputAction: TextInputAction.next,
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingL),
                  
                  // Password field
                  CustomTextField(
                    label: AppStrings.password,
                    hintText: '••••••••',
                    controller: controller.passwordController,
                    validator: controller.validatePassword,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    onChanged: controller.checkPasswordStrength,
                  ),

                  const SizedBox(height: AppDimensions.paddingM),

                  // Password strength indicator
                  Obx(() {
                    if (controller.passwordText.value.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Strength indicator bars and text
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // 4 hyphen indicators
                            Row(
                              children: List.generate(4, (index) {
                                return Container(
                                  margin: const EdgeInsets.only(right: 4),
                                  width: 50,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: _getIndicatorColor(index),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                );
                              }),
                            ),

                            //const SizedBox(width: 12),

                            // Strength text
                            Text(
                              controller.passwordStrengthText.value,
                              style: TextStyle(
                                color: _getStrengthTextColor(),
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Suggestion/warning text with icon
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              controller.passwordValidationPassed.value
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              size: 16,
                              color: controller.passwordValidationPassed.value
                                  ? Colors.green
                                  : Colors.red,
                            ),

                            const SizedBox(width: 8),

                            Expanded(
                              child: Text(
                                controller.passwordSuggestion.value,
                                style: TextStyle(
                                  color: controller.passwordValidationPassed.value
                                      ? Colors.green
                                      : Colors.red,
                                  fontSize: 12,
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  }),

                  const SizedBox(height: AppDimensions.paddingXL),
                  
                  // Sign up button
                  CustomButton(
                    text: AppStrings.label,
                    onPressed: controller.signUp,
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingXL),
                  
                  // Sign in link
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.alreadyHaveAccount,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: controller.goToSignIn,
                          child: Text(
                            AppStrings.signIn,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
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

  Widget _buildPasswordStrengthIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Strength indicator bars and text
        Row(
          children: [
            // 4 hyphen indicators
            Row(
              children: List.generate(4, (index) {
                return Container(
                  margin: const EdgeInsets.only(right: 4),
                  width: 20,
                  height: 4,
                  decoration: BoxDecoration(
                    color: _getIndicatorColor(index),
                    borderRadius: BorderRadius.circular(2),
                  ),
                );
              }),
            ),

            const SizedBox(width: 12),

            // Strength text
            Text(
              controller.passwordStrengthText.value,
              style: TextStyle(
                color: _getStrengthTextColor(),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Suggestion/warning text with icon
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              controller.passwordValidationPassed.value
                  ? Icons.check_circle
                  : Icons.cancel,
              size: 16,
              color: controller.passwordValidationPassed.value
                  ? Colors.green
                  : Colors.red,
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Text(
                controller.passwordSuggestion.value,
                style: TextStyle(
                  color: controller.passwordValidationPassed.value
                      ? Colors.green
                      : Colors.red,
                  fontSize: 12,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getIndicatorColor(int index) {
    final strength = controller.passwordStrengthLevel.value;

    if (index < strength) {
      switch (strength) {
        case 1:
          return Colors.red;
        case 2:
          return Colors.orange;
        case 3:
          return Colors.yellow;
        case 4:
          return Colors.green;
        default:
          return AppColors.border;
      }
    }

    return AppColors.border;
  }

  Color _getStrengthTextColor() {
    switch (controller.passwordStrengthLevel.value) {
      case 1:
        return Colors.red;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.yellow;
      case 4:
        return Colors.green;
      default:
        return AppColors.textSecondary;
    }
  }
}
