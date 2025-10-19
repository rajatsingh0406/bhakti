import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class Helper {
  String formatFestivalDateShort(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final day = date.day.toString().padLeft(2, '0');
      final month = _monthShortName(date.month);
      final year = date.year;
      return '$day $month $year';
    } catch (e) {
      return dateStr;
    }
  }

  String formatFestivalDateTime(DateTime? date) {
     if (date == null) return '';
    try {
      final day = date.day.toString().padLeft(2, '0');
      final month = _monthShortName(
        date.month,
      ); // Your custom short month name function
      final year = date.year;
      return '$day $month $year';
    } catch (e) {
      return date.toString();
    }
  }

  String _monthShortName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

 // Get day number only
  String getDayNumber(DateTime? date) {
    if (date == null) return '--';
    return date.day.toString().padLeft(2, '0');
  }

  // Get Hindi day name
  String getHindiDayName(DateTime? date) {
    if (date == null) return '';
    const hindiDays = ['सोमवार', 'मंगलवार', 'बुधवार', 'गुरुवार', 'शुक्रवार', 'शनिवार', 'रविवार'];
    return hindiDays[date.weekday - 1];
  }

  // Get English day name
  String getEnglishDayName(DateTime? date) {
    if (date == null) return '';
    const englishDays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return englishDays[date.weekday - 1];
  }

  // Get formatted date and day for calendar display
  Map<String, String> getDateAndDay(DateTime? date) {
    if (date == null) {
      return {
        'day': '--',
        'hindiDayName': '',
        'englishDayName': '',
      };
    }
    
    return {
      'day': date.day.toString().padLeft(2, '0'),
      'hindiDayName': getHindiDayName(date),
      'englishDayName': '(${getEnglishDayName(date)})',
    };
  }
  

  String formatFestivalDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final day = date.day;
      final month = _monthShortName(date.month);
      final year = date.year;
      final suffix = _getDaySuffix(day);
      return '$day$suffix $month $year';
    } catch (e) {
      return dateStr;
    }
  }

  String _getDaySuffix(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  // String _monthShortName(int month) {
  //   const months = [
  //     'Jan',
  //     'Feb',
  //     'Mar',
  //     'Apr',
  //     'May',
  //     'Jun',
  //     'Jul',
  //     'Aug',
  //     'Sep',
  //     'Oct',
  //     'Nov',
  //     'Dec',
  //   ];
  //   return months[month - 1];
  // }

  String getRelativeTime(dynamic dateTime) {
    try {
      DateTime inputTime;

      if (dateTime == null) {
        return 'Just now';
      }

      if (dateTime is DateTime) {
        inputTime = dateTime;
      } else if (dateTime is String && dateTime.isNotEmpty) {
        inputTime = DateTime.parse(dateTime).toLocal();
      } else if (dateTime is Timestamp) {
        inputTime = dateTime.toDate();
      } else {
        return 'Just now';
      }

      final now = DateTime.now();
      final difference = now.difference(inputTime);

      if (difference.inSeconds < 60) {
        return '${difference.inSeconds} seconds ago';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes} minutes ago';
      } else if (difference.inHours < 24) {
        return '${difference.inHours} hours ago';
      } else if (difference.inDays < 30) {
        return '${difference.inDays} days ago';
      } else if (difference.inDays < 365) {
        final months = (difference.inDays / 30).floor();
        return '$months month${months > 1 ? 's' : ''} ago';
      } else {
        final years = (difference.inDays / 365).floor();
        return '$years year${years > 1 ? 's' : ''} ago';
      }
    } catch (e) {
      print('getRelativeTime error: $e');
      return 'Just now';
    }
  }

  String formatDate(dynamic dateTime, {String format = 'dd MMM yyyy'}) {
    try {
      DateTime inputTime;

      if (dateTime == null) return '';

      if (dateTime is DateTime) {
        inputTime = dateTime;
      } else if (dateTime is String && dateTime.isNotEmpty) {
        inputTime = DateTime.parse(dateTime).toLocal();
      } else if (dateTime is Timestamp) {
        inputTime = dateTime.toDate();
      } else if (dateTime is int) {
        inputTime = dateTime > 1000000000000
            ? DateTime.fromMillisecondsSinceEpoch(dateTime)
            : DateTime.fromMillisecondsSinceEpoch(dateTime * 1000);
      } else {
        return '';
      }

      return DateFormat(format).format(inputTime);
    } catch (e) {
      print('formatDate error: $e');
      return '';
    }
  }
}
