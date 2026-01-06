import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HelperFunctions {
  static String timeOfDay() {
    final now = DateTime.now();
    if (now.hour < 12) {
      return 'Good Morning';
    } else if (now.hour < 18) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  static String dateFormatter(DateTime date) {
    return DateFormat('MMM d, yyyy').format(date);
  }

  static Color getJobApplicationStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'applied':
        return Colors.blue;
      case 'interview':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      case 'accepted':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
