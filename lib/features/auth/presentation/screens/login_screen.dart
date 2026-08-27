import 'package:flutter/material.dart';
import 'package:doctor/core/extensions/extensions/context_extensions.dart';
import 'package:doctor/core/localization/app_strings.dart';
import 'package:doctor/core/router/app_router.dart';
import 'package:doctor/core/themes/app_colors.dart';
import '../../widgets/app_text_form_field_widget.dart';
import '../../widgets/forgot_password_sheets.dart';
import '../../widgets/social_login_buttons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordObscure = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Text(
                context.tr('welcome_back'),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr('join_us_subtitle'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),
              const SocialLoginButtons(),
              const SizedBox(height: 32),


              AppTextFormField(
                controller: _emailController,
                hintText: context.tr('email'),
                keyboardType: TextInputType.emailAddress,
                suffixIcon: const Icon(
                  Icons.check,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(height: 16),


              AppTextFormField(
                controller: _passwordController,
                hintText: context.tr('password'),
                obscureText: _isPasswordObscure,
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordObscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.grey,
                    size: 20,
                  ),
                  onPressed: () => setState(
                        () => _isPasswordObscure = !_isPasswordObscure,
                  ),
                ),
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () =>
                      context.pushReplacementNamed(AppRoutes.homeScreen),
                  child: Text(context.tr('login')),
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => showForgotPasswordBottomSheet(context),
                child: Text(
                  context.tr('forgot_password_title'),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              GestureDetector(
                onTap: () => context.pushNamed(AppRoutes.signUpPage),
                child: Text(
                  context.tr('dont_have_account_join'),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}