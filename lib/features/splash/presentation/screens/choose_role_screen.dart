import 'package:doctor/core/extensions/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/themes/app_colors.dart';
import '../widgets/role_card_widget.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  String selectedRole = 'patient';

  void _onContinuePressed() {
    if (selectedRole == 'patient') {
      context.pushNamedAndRemoveUntil(AppRoutes.loginPage);
    } else {
      context.pushNamedAndRemoveUntil(AppRoutes.loginPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/logo.png', width: 36, height: 36),
                  const SizedBox(width: 8),
                  Text(
                    context.tr('app_name'),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMain,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              Text(
                context.tr('choose_role_title'),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textMain,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  context.tr('choose_role_subtitle'),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ),
              const SizedBox(height: 32),

              RoleCardWidget(
                title: context.tr('patient_role_title'),
                subtitle: context.tr('patient_role_subtitle'),
                icon: const Icon(
                  Icons.person_outline_rounded,
                  color: AppColors.primary,
                ),
                isSelected: selectedRole == 'patient',
                onTap: () {
                  setState(() => selectedRole = 'patient');
                },
              ),
              const SizedBox(height: 16),

              RoleCardWidget(
                title: context.tr('admin_role_title'),
                subtitle: context.tr('admin_role_subtitle'),
                icon: const Icon(
                  Icons.grid_view_rounded,
                  color: AppColors.primary,
                ),
                isSelected: selectedRole == 'admin',
                onTap: () {
                  setState(() => selectedRole = 'admin');
                },
              ),
              const Spacer(),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _onContinuePressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    context.tr('continue'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
