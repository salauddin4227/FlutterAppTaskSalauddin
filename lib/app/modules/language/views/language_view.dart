import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/language_controller.dart';

class LanguageView extends GetView<LanguageController> {
  const LanguageView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        onBackPressed: controller.goToLocation,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              const SizedBox(height: AppDimensions.paddingL),
              
              // Title
              Text(
                'What is Your Mother Language',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: AppDimensions.paddingM),
              
              // Description
              Text(
                'Discover what is a podcast description and podcast summary',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              
              const SizedBox(height: AppDimensions.paddingXL),
              
              // Language list
              SizedBox(
                height: 450, // Fixed height for the list
                child: ListView.builder(
                  itemCount: controller.languages.length,
                  itemBuilder: (context, index) {
                    final language = controller.languages[index];

                    return Obx(() {
                      final isSelected = controller.selectedLanguage.value == language;
                    
                    return Container(
                      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
                      decoration: BoxDecoration(
                        color: isSelected?Colors.white:const Color.fromARGB(255, 232, 229, 229),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                        border: Border.all(
                          color: AppColors.border,
                          width: 1,
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingL,
                          vertical: AppDimensions.paddingS,
                        ),
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _getFlagColor(language.code),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              language.flag,
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                        ),
                        title: Text(
                          language.name,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.border,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            isSelected ? 'Selected' : 'Select',
                            style: TextStyle(
                              color: isSelected ? Colors.white : AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        onTap: () => controller.selectLanguage(language),
                      ),
                    );
                    });
                  },
                ),
              ),
              
              const SizedBox(height: AppDimensions.paddingL),
              
              // Continue button
              Obx(() => CustomButton(
                text: 'Continue',
                onPressed: controller.continueToHome,
                isLoading: controller.isLoading.value,
              )),
              
              const SizedBox(height: AppDimensions.paddingL),
            ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getFlagColor(String code) {
    switch (code) {
      case 'en_US':
        return Colors.blue.withValues(alpha: 0.1);
      case 'id_ID':
        return Colors.red.withValues(alpha: 0.1);
      case 'af_AF':
        return Colors.green.withValues(alpha: 0.1);
      case 'ar_DZ':
        return Colors.green.withValues(alpha: 0.1);
      case 'ms_MY':
        return Colors.blue.withValues(alpha: 0.1);
      case 'ar_SA':
        return Colors.green.withValues(alpha: 0.1);
      default:
        return Colors.grey.withValues(alpha: 0.1);
    }
  }
}
