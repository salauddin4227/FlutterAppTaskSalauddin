import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Responsive {
  static double get width => Get.width;
  static double get height => Get.height;
  
  // Screen size breakpoints
  static bool get isMobile => width < 768;
  static bool get isTablet => width >= 768 && width < 1024;
  static bool get isDesktop => width >= 1024;
  
  // Responsive values
  static double wp(double percentage) => width * percentage / 100;
  static double hp(double percentage) => height * percentage / 100;
  
  // Responsive font sizes
  static double sp(double size) {
    if (isMobile) return size;
    if (isTablet) return size * 1.1;
    return size * 1.2;
  }
  
  // Responsive padding
  static EdgeInsets get screenPadding {
    if (isMobile) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
    } else if (isTablet) {
      return const EdgeInsets.symmetric(horizontal: 48, vertical: 24);
    } else {
      return const EdgeInsets.symmetric(horizontal: 80, vertical: 32);
    }
  }
  
  // Responsive margins
  static EdgeInsets get screenMargin {
    if (isMobile) {
      return const EdgeInsets.all(16);
    } else if (isTablet) {
      return const EdgeInsets.all(24);
    } else {
      return const EdgeInsets.all(32);
    }
  }
  
  // Maximum content width for larger screens
  static double get maxContentWidth {
    if (isMobile) return width;
    if (isTablet) return 600;
    return 800;
  }
  
  // Responsive container
  static Widget responsiveContainer({
    required Widget child,
    EdgeInsets? padding,
    EdgeInsets? margin,
  }) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(maxWidth: maxContentWidth),
      padding: padding ?? screenPadding,
      margin: margin ?? screenMargin,
      child: child,
    );
  }
  
  // Responsive center wrapper
  static Widget responsiveCenter({required Widget child}) {
    if (isMobile) {
      return child;
    }
    
    return Center(
      child: Container(
        width: maxContentWidth,
        child: child,
      ),
    );
  }
  
  // Responsive grid columns
  static int get gridColumns {
    if (isMobile) return 1;
    if (isTablet) return 2;
    return 3;
  }
  
  // Responsive spacing
  static double get spacing {
    if (isMobile) return 16;
    if (isTablet) return 24;
    return 32;
  }
  
  // Responsive button height
  static double get buttonHeight {
    if (isMobile) return 56;
    if (isTablet) return 60;
    return 64;
  }
  
  // Responsive input height
  static double get inputHeight {
    if (isMobile) return 56;
    if (isTablet) return 60;
    return 64;
  }
  
  // Responsive icon size
  static double get iconSize {
    if (isMobile) return 24;
    if (isTablet) return 28;
    return 32;
  }
  
  // Safe area padding
  static EdgeInsets get safeAreaPadding {
    return EdgeInsets.only(
      top: Get.mediaQuery.padding.top,
      bottom: Get.mediaQuery.padding.bottom,
      left: Get.mediaQuery.padding.left,
      right: Get.mediaQuery.padding.right,
    );
  }
  
  // Keyboard height
  static double get keyboardHeight => Get.mediaQuery.viewInsets.bottom;
  
  // Is keyboard visible
  static bool get isKeyboardVisible => keyboardHeight > 0;
}
