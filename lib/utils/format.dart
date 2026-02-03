import 'package:intl/intl.dart';

class DateFormatUtil {
  static String formatDate(String inputDate) {
    final inputFormat = DateFormat('dd/MM/yyyy');
    final date = inputFormat.parse(inputDate);

    final outputFormat = DateFormat('dd MMM');
    return outputFormat.format(date);
  }
}
