import 'package:doctor/core/localization/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateTimeFormat on DateTime {
  /// Adjust time according to the device's time zone
  DateTime get adjustForTimeZone {
    final Duration timeZoneOffset = DateTime.now().timeZoneOffset;
    return add(timeZoneOffset);
  }

  /// Format date: 20/08/2026
  String formattedDate(String languageCode) {
    return DateFormat('dd / MM / yyyy', languageCode).format(adjustForTimeZone);
  }

  /// Format time: 08:30 AM
  String formattedTime(String languageCode) {
    return DateFormat('hh : mm a', languageCode).format(adjustForTimeZone);
  }

  /// Check if the date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if the date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Check if the date is older than yesterday
  bool get isOlder {
    return !isToday && !isYesterday;
  }

  /// Grouping label (Today / Yesterday / Date) based on context
  String groupingLabel(BuildContext context) {
    final langCode = Localizations.localeOf(context).languageCode;
    if (isToday) {
      return context.tr('today');
    } else if (isYesterday) {
      return context.tr('yesterday');
    } else {
      return formattedDate(langCode);
    }
  }
}