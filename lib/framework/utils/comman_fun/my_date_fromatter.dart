import 'package:intl/intl.dart';

final DateFormat _dateFormat = DateFormat("dd/MM/yyyy hh:mm - a");

String getFormatedDate({required DateTime date}) {
  return _dateFormat.format(date);
}
