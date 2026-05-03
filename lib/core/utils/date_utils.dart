import 'package:intl/intl.dart';

class AppDateUtils {
  const AppDateUtils._();

  static final _dateTime = DateFormat("dd/MM 'às' HH:mm", 'pt_BR');

  static String formatDateTime(DateTime value) => _dateTime.format(value);
}
