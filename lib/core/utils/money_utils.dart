import 'package:intl/intl.dart';

class MoneyUtils {
  const MoneyUtils._();

  static final _formatter = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

  static String format(num value) => _formatter.format(value);
}
