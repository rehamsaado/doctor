import 'package:doctor/core/extensions/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../widgets/onboarding_body_widget.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingBodyWidget(
      imagePath: 'assets/images/onboarding3.png',
      title: context.tr('onboarding_title_3'),
      description: context.tr('onboarding_desc_3'),
      onNextPressed: () {
        context.pushNamedAndRemoveUntil(AppRoutes.chooseRole);
      },
      onSkipPressed: () {
        context.pushNamedAndRemoveUntil(AppRoutes.chooseRole);
      },
    );
  }
}