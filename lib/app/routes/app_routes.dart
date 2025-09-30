part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const ONBOARDING = _Paths.ONBOARDING;
  static const SIGN_IN = _Paths.SIGN_IN;
  static const SIGN_UP = _Paths.SIGN_UP;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;
  static const RESET_PASSWORD = _Paths.RESET_PASSWORD;
  static const VERIFY_CODE = _Paths.VERIFY_CODE;
  static const SUCCESS = _Paths.SUCCESS;
  static const LOCATION = _Paths.LOCATION;
  static const LANGUAGE_SELECTION = _Paths.LANGUAGE_SELECTION;
  static const HOME = _Paths.HOME;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const ONBOARDING = '/onboarding';
  static const SIGN_IN = '/sign-in';
  static const SIGN_UP = '/sign-up';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const RESET_PASSWORD = '/reset-password';
  static const VERIFY_CODE = '/verify-code';
  static const SUCCESS = '/success';
  static const LOCATION = '/location';
  static const LANGUAGE_SELECTION = '/language-selection';
  static const HOME = '/home';
}
