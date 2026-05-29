import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


String formatDate(String dateString) {
  try {
    DateTime dateTime = DateTime.parse(dateString); // Parse ISO string
    return DateFormat('dd/MM/yyyy').format(dateTime); // Format to desired output
  } catch (e) {
    print("Date format error: $e");
    return dateString; // return original if parsing fails
  }
}

int? monthNameToNumber(String monthName) {
  const months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  final index = months.indexWhere(
          (m) => m.toLowerCase() == monthName.toLowerCase()
  );

  if (index == -1) {
    return null; // not found
  }

  return index + 1;
}

