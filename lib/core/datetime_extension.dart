import 'package:intl/intl.dart';

extension DatetimeExtension on DateTime {
  String toShortFormat() {
    return DateFormat('dd/MM/yyyy').format(this);
  }
}
