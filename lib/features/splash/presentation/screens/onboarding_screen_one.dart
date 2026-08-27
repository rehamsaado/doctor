import 'package:doctor/core/extensions/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../widgets/onboarding_body_widget.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingBodyWidget(
      imagePath: 'assets/images/onboarding1.png',
      title: context.tr('onboarding_title_1'),
      description: context.tr('onboarding_desc_1'),
      onNextPressed: () {
        context.pushNamed(AppRoutes.onboardingTwo);
      },
      onSkipPressed: () {
        context.pushNamedAndRemoveUntil(AppRoutes.chooseRole);
      },
    );
  }
}