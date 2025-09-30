import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/loading_overlay.dart';
import '../controllers/sign_in_controller.dart';

class SignInView extends GetView<SignInController> {
  const SignInView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
                  const SizedBox(height: AppDimensions.paddingXXL),
                  
                  // App logo
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      child: Image.asset("assets/icon/signin.png"),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingXL),
                  
                  // Welcome back title
                  Center(
                    child: Text(
                      AppStrings.welcomeBack,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingS),
                  
                  // Subtitle
                  Center(
                    child: Text(
                      AppStrings.pleaseLoginFirst,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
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
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingM),
                  
                  // Remember me and forgot password
                  Row(
                    children: [
                      Obx(() => Checkbox(
                        value: controller.rememberMe.value,
                        onChanged: (_) => controller.toggleRememberMe(),
                        activeColor: AppColors.primary,
                      )),
                      Text(
                        AppStrings.rememberMe,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: controller.goToForgotPassword,
                        child: Text(
                          AppStrings.forgotPassword,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingXL),
                  
                  // Sign in button
                  CustomButton(
                    text: AppStrings.signIn,
                    onPressed: controller.signIn,
                  ),
                  
                  const SizedBox(height: AppDimensions.paddingXL),
                  
                  // Sign up link
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.newToTheoryTest,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: controller.goToSignUp,
                          child: Text(
                            AppStrings.createAccount,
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
}
