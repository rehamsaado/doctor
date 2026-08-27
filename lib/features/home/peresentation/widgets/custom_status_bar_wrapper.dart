import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomStatusBarWrapper extends StatelessWidget {
  final Widget child;

  const CustomStatusBarWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        // يجعل خلفية شريط الحالة شفاف ليظهر لَون الهيدر الممتد خلفه
        statusBarColor: Colors.transparent,
         statusBarIconBrightness: Brightness.light,

      ),
      child: child,
    );
  }
}