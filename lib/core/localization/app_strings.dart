import 'package:flutter/cupertino.dart';

class AppStrings {
  AppStrings._();

  static const Map<String, Map<String, String>> _values = {
    // ================= General & App Info =================
    'app_name': {'ar': 'دكتور هانت', 'en': 'Doctor Hunt'},

    // ================= Buttons & Actions =================
    'next': {'ar': 'التالي', 'en': 'Next'},
    'skip': {'ar': 'تخطي', 'en': 'Skip'},
    'continue': {'ar': 'متابعة', 'en': 'Continue'},
    'get_started': {'ar': 'ابدأ الآن', 'en': 'Get Started'},
    'login': {'ar': 'تسجيل الدخول', 'en': 'Log In'},
    'sign_up': {'ar': 'إنشاء حساب', 'en': 'Sign Up'},
    'logout': {'ar': 'تسجيل الخروج', 'en': 'Log Out'},
    'submit': {'ar': 'إرسال', 'en': 'Submit'},
    'verify': {'ar': 'تأكيد', 'en': 'Verify'},
    'resend_code': {'ar': 'إعادة إرسال الرمز', 'en': 'Resend Code'},

    // ================= Onboarding Screens =================
    'onboarding_title_1': {
      'ar': 'ابحث عن أطباء موثوقين',
      'en': 'Find Trusted Doctors',
    },
    'onboarding_desc_1': {
      'ar':
          'على عكس الاعتقاد السائد، فإن لوريم إيبسوم ليس مجرد نص عشوائي، بل له جذور متأصلة منذ أكثر من 2000 عام.',
      'en':
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
    },
    'onboarding_title_2': {
      'ar': 'اختر أفضل الأطباء',
      'en': 'Choose Best Doctors',
    },
    'onboarding_desc_2': {
      'ar':
          'على عكس الاعتقاد السائد، فإن لوريم إيبسوم ليس مجرد نص عشوائي، بل له جذور متأصلة منذ أكثر من 2000 عام.',
      'en':
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
    },
    'onboarding_title_3': {
      'ar': 'حجز مواعيد بسهولة',
      'en': 'Easy Appointments',
    },
    'onboarding_desc_3': {
      'ar':
          'على عكس الاعتقاد السائد، فإن لوريم إيبسوم ليس مجرد نص عشوائي، بل له جذور متأصلة منذ أكثر من 2000 عام.',
      'en':
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
    },

    // ================= Choose Role Screen =================
    'choose_role_title': {'ar': 'اختر دورك', 'en': 'Choose your role'},
    'choose_role_subtitle': {
      'ar': 'يحدد الدور المحدد التجربة والميزات المتاحة.',
      'en':
          'The selected role determines the experience and available features.',
    },
    'patient_role_title': {'ar': 'مريض', 'en': 'Patient'},
    'patient_role_subtitle': {
      'ar': 'ابحث عن الأطباء، احجز المواعيد، وأدر سجلاتك الطبية.',
      'en': 'Find doctors, book appointments, and manage your medical records.',
    },
    'admin_role_title': {'ar': 'مسؤول', 'en': 'Admin'},
    'admin_role_subtitle': {
      'ar': 'إدارة الأطباء، المواعيد، المستخدمين، والمنصة.',
      'en': 'Manage doctors, appointments, users, and the platform.',
    },

    // ================= Auth - General & Login =================
    'welcome_back': {'ar': 'مرحباً بعودتك', 'en': 'Welcome Back'},
    'login_to_continue': {
      'ar': 'قم بتسجيل الدخول للمتابعة',
      'en': 'Log in to continue',
    },
    'full_name': {'ar': 'الاسم الكامل', 'en': 'Full Name'},
    'email': {'ar': 'البريد الإلكتروني', 'en': 'Email'},
    'password': {'ar': 'كلمة المرور', 'en': 'Password'},
    'confirm_password': {'ar': 'تأكيد كلمة المرور', 'en': 'Confirm Password'},
    'forgot_password': {'ar': 'هل نسيت كلمة المرور؟', 'en': 'Forgot Password?'},
    'dont_have_account': {
      'ar': 'ليس لديك حساب؟ ',
      'en': "Don't have an account? ",
    },
    'already_have_account': {
      'ar': 'لديك حساب بالفعل؟ ',
      'en': 'Already have an account? ',
    },
    'or_login_with': {'ar': 'أو سجل الدخول باستخدام', 'en': 'Or log in with'},
    'or_sign_up_with': {
      'ar': 'أو أنشئ حساباً باستخدام',
      'en': 'Or sign up with',
    },

    // ================= Auth - Sign Up & Terms =================
    'create_account': {'ar': 'إنشاء حساب جديد', 'en': 'Create Account'},
    'sign_up_subtitle': {
      'ar': 'سجل الآن للاستفادة من كامل خدماتنا الطبية.',
      'en': 'Sign up now to access all medical services.',
    },
    'i_agree_to': {'ar': 'أوافق على ', 'en': 'I agree to the '},
    'terms_and_conditions': {
      'ar': 'الشروط والأحكام',
      'en': 'Terms & Conditions',
    },
    'and': {'ar': ' و ', 'en': ' and '},
    'privacy_policy': {'ar': 'سياسة الخصوصية', 'en': 'Privacy Policy'},

    // ================= Auth - Forgot & Reset Password =================
    'reset_password': {'ar': 'إعادة تعيين كلمة المرور', 'en': 'Reset Password'},
    'forgot_password_subtitle': {
      'ar': 'أدخل بريدك الإلكتروني وسنرسل لك رمز التحقيق.',
      'en':
          'Enter your email address and we will send you a verification code.',
    },
    'enter_otp_code': {
      'ar': 'أدخل رمز التحقق',
      'en': 'Enter Verification Code',
    },
    'otp_sent_to': {
      'ar': 'تم إرسال رمز التحقق إلى ',
      'en': 'Verification code sent to ',
    },
    'new_password': {'ar': 'كلمة المرور الجديدة', 'en': 'New Password'},

    // ================= Auth Validations & Messages =================
    'please_enter_name': {
      'ar': 'يرجى إدخال الاسم الكامل',
      'en': 'Please enter full name',
    },
    'please_enter_email': {
      'ar': 'يرجى إدخال البريد الإلكتروني',
      'en': 'Please enter email',
    },
    'please_enter_valid_email': {
      'ar': 'يرجى إدخال بريد إلكتروني صحيح',
      'en': 'Please enter a valid email',
    },
    'please_enter_password': {
      'ar': 'يرجى إدخال كلمة المرور',
      'en': 'Please enter password',
    },
    'password_too_short': {
      'ar': 'كلمة المرور يجب أن تكون 6 خانات على الأقل',
      'en': 'Password must be at least 6 characters',
    },
    'passwords_do_not_match': {
      'ar': 'كلمتا المرور غير متطابقتين',
      'en': 'Passwords do not match',
    },
    'must_accept_terms': {
      'ar': 'يجب الموافقة على الشروط والأحكام للمتابعة',
      'en': 'You must accept terms & conditions to proceed',
    },
    'login_success': {
      'ar': 'تم تسجيل الدخول بنجاح',
      'en': 'Logged in successfully',
    },
    'sign_up_success': {
      'ar': 'تم إنشاء الحساب بنجاح',
      'en': 'Account created successfully',
    },
    'password_reset_sent': {
      'ar': 'تم إرسال رابط إعادة التعيين لبريدك',
      'en': 'Reset link sent to your email',
    },
    'join_us_to_start': {
      'ar': 'انضم إلينا للبدء بالبحث',
      'en': 'Join us to start searching',
    },
    'join_us_subtitle': {
      'ar': 'يمكنك البحث عن الدورات والتطبيق والمزيد',
      'en':
          'You can search course, apply course and find scholarship for abroad studies',
    },
    'google': {'ar': 'جوجل', 'en': 'Google'},
    'facebook': {'ar': 'فيسبوك', 'en': 'Facebook'},
    'name': {'ar': 'الاسم', 'en': 'Name'},
    'i_agree_terms': {
      'ar': 'أوافق على شروط الخدمة وسياسة الخصوصية',
      'en': 'I agree with the Terms of Service & Privacy Policy',
    },
    'already_have_account_login': {
      'ar': 'لديك حساب بالفعل؟ تسجيل الدخول',
      'en': 'Have an account? Log in',
    },
    'dont_have_account_join': {
      'ar': 'ليس لديك حساب؟ انضم إلينا',
      'en': "Don't have an account? Join us",
    },
    'forgot_password_title': {
      'ar': 'نسيت كلمة المرور',
      'en': 'Forgot password',
    },
    'forgot_password_desc': {
      'ar':
          'أدخل بريدك الإلكتروني لعملية التحقق، وسنرسل لك رمزاً مكوناً من 4 أرقام.',
      'en':
          'Enter your email for the verification process, we will send 4 digits code to your email.',
    },
    'enter_4_digits_code': {
      'ar': 'أدخل الرمز المكون من 4 أرقام',
      'en': 'Enter 4 Digits Code',
    },
    'enter_4_digits_desc': {
      'ar': 'أدخل الرمز المكون من 4 أرقام الذي استلمته على بريدك الإلكتروني.',
      'en': 'Enter the 4 digits code that you received on your email.',
    },
    'reset_password_title': {
      'ar': 'إعادة تعيين كلمة المرور',
      'en': 'Reset Password',
    },
    'reset_password_desc': {
      'ar':
          'قم بضبط كلمة المرور الجديدة لحسابك لتتمكن من تسجيل الدخول الوصول لجميع الميزات.',
      'en':
          'Set the new password for your account so you can login and access all the features.',
    },

    're_enter_password': {
      'ar': 'إعادة إدخال كلمة المرور',
      'en': 'Re-enter Password',
    },
    'update_password': {'ar': 'تحديث كلمة المرور', 'en': 'Update Password'},

    // ================= Profile & Cache Errors =================
    'failed_to_cache_profile': {
      'ar': 'فشل تخزين الملف الشخصي',
      'en': 'Failed to cache profile',
    },
    'no_cached_profile_found': {
      'ar': 'لم يتم العثور على ملف شخصي مخزن',
      'en': 'No cached profile found',
    },
  };

  static String of(String key, String languageCode) {
    return _values[key]?[languageCode] ?? key;
  }
}

extension LocalizationExtension on BuildContext {
  String tr(String key) {
    final langCode = Localizations.localeOf(this).languageCode;
    return AppStrings.of(key, langCode);
  }
}
