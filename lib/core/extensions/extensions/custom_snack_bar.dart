import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:doctor/core/localization/app_strings.dart';
import 'package:flutter/material.dart';

import '../../themes/app_colors.dart';

enum SnackBarStatus { success, error, warning }

extension CustomSnackBar on BuildContext {
  Color _getSnackBarColor(SnackBarStatus status) {
    switch (status) {
      case SnackBarStatus.success:
        return AppColors.success;
      case SnackBarStatus.error:
        return AppColors.danger;
      case SnackBarStatus.warning:
        return AppColors.warning;
    }
  }

  IconData _getSnackBarIcon(SnackBarStatus status) {
    switch (status) {
      case SnackBarStatus.success:
        return Icons.check_circle_rounded;
      case SnackBarStatus.error:
        return Icons.error_rounded;
      case SnackBarStatus.warning:
        return Icons.warning_rounded;
    }
  }


  void showCustomSnackBar({
    required String message,
    String? desc,
    SnackBarStatus status = SnackBarStatus.error,
  }) {
    final bgColor = _getSnackBarColor(status);

    ScaffoldMessenger.of(this).clearSnackBars();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: bgColor,
        elevation: 4,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Row(
          children: [
            Icon(_getSnackBarIcon(status), color: AppColors.white, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (desc != null && desc.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      desc,
                      style: TextStyle(
                        color: AppColors.white.withOpacity(0.85),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension InternetSnackBar on BuildContext {
  void initInternetListeners() {
    Connectivity().onConnectivityChanged.listen((
        List<ConnectivityResult> results,
        ) {
      if (results.contains(ConnectivityResult.none)) {
        _showInternetOfflineSnackBar();
      } else {
        _showInternetOnlineSnackBar();
      }
    });
  }

  void _showInternetOfflineSnackBar() {
    ScaffoldMessenger.of(this).clearSnackBars();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.danger,
        duration: const Duration(days: 1),
        showCloseIcon: true,
        closeIconColor: AppColors.white,
        content: Text(
          tr('error_network'),
          style: const TextStyle(color: AppColors.white, fontSize: 14),
        ),
      ),
    );
  }

  void _showInternetOnlineSnackBar() {
    ScaffoldMessenger.of(this).clearSnackBars();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 3),
        content: Text(
          tr('internet_connected'),
          style: const TextStyle(color: AppColors.white, fontSize: 14),
        ),
      ),
    );
  }
}