import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';

// ================= Theme & Colors Extensions =================
extension ThemeExtensions on BuildContext {
  Color get primaryColor => Theme.of(this).primaryColor;
  Color get scaffoldColor => Theme.of(this).scaffoldBackgroundColor;
}

// ================= Navigation Extensions =================
extension NavigationExtensions on BuildContext {
  void pop<T extends Object?>([T? result]) => Navigator.of(this).pop(result);

  Future<T?> pushNamed<T extends Object?>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }

  Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
      String routeName, {
        TO? result,
        Object? arguments,
      }) {
    return Navigator.of(this).pushReplacementNamed<T, TO>(
      routeName,
      result: result,
      arguments: arguments,
    );
  }

  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
      String routeName, {
        Object? arguments,
      }) {
    return Navigator.of(this).pushNamedAndRemoveUntil<T>(
      routeName,
          (route) => false,
      arguments: arguments,
    );
  }
}

// ================= Screen & MediaQuery Extensions =================
extension ScreenExtensions on BuildContext {
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
  double get aspectRatio => MediaQuery.of(this).size.aspectRatio;
  EdgeInsets get padding => MediaQuery.of(this).padding;

  void requestFocus([FocusNode? node]) =>
      FocusScope.of(this).requestFocus(node ?? FocusNode());

  void requestNewFocusNode() => requestFocus(FocusNode());
}

// ================= Dialogs & BottomSheet Extensions =================
extension CustomDialog on BuildContext {
  Future showCustomDialog({required Widget content}) {
    return showDialog(
      context: this,
      builder: (context) => Dialog(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(padding: const EdgeInsets.all(20), child: content),
      ),
    );
  }
}

extension ShowBottomSheet on BuildContext {
  void showBottomSheet({
    required Widget bottomSheetBody,
    bool isDismissible = true,
    Color backgroundColor = AppColors.white,
  }) {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      useSafeArea: true,
      context: this,
      isDismissible: isDismissible,
      builder: (context) => Container(
        width: width,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        constraints: BoxConstraints(
          maxHeight: height * 0.9,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: width * 0.30,
                height: 6,
                margin: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              bottomSheetBody,
            ],
          ),
        ),
      ),
    );
  }
}

extension ShowAlertDialog on BuildContext {
  Future<void> showCustomAlertDialog({
    required Widget dialog,
    bool barrierDismissible = false,
  }) async {
    return showDialog(
      context: this,
      barrierDismissible: barrierDismissible,
      builder: (context) => AlertDialog(
        content: dialog,
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
      ),
    );
  }
}

// ================= Number Formatting Extensions =================
extension IntExtensions on int {
  String get formatCount {
    if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(this % 1000 == 0 ? 0 : 1)}k';
    }
    return toString();
  }
}