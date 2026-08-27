import 'package:flutter/material.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/themes/app_colors.dart';

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/icons/google.png', height: 20, errorBuilder: (_, __, ___) => const Icon(Icons.g_mobiledata, color: Colors.red)),
                const SizedBox(width: 8),
                Text(
                  context.tr('google'),
                  style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.black),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.facebook, color: Color(0xFF1877F2)),
                const SizedBox(width: 8),
                Text(
                  context.tr('facebook'),
                  style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.black),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}