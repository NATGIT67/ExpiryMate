// Thai date helpers. Years are shown in the Buddhist era (B.E. = A.D. + 543).

const List<String> thaiMonths = [
  'มกราคม', 'กุมภาพันธ์', 'มีนาคม', 'เมษายน', 'พฤษภาคม', 'มิถุนายน',
  'กรกฎาคม', 'สิงหาคม', 'กันยายน', 'ตุลาคม', 'พฤศจิกายน', 'ธันวาคม',
];

const List<String> thaiMonthsShort = [
  'ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
  'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.',
];

String _two(int n) => n.toString().padLeft(2, '0');

// 16/12/2569
String thaiDate(DateTime date) {
  return '${_two(date.day)}/${_two(date.month)}/${date.year + 543}';
}

// 17 ธ.ค. 69
String thaiShortDate(DateTime date) {
  final String year = (date.year + 543).toString().substring(2);
  return '${date.day} ${thaiMonthsShort[date.month - 1]} $year';
}

// 15 ธ.ค.
String thaiDayMonth(DateTime date) {
  return '${date.day} ${thaiMonthsShort[date.month - 1]}';
}

// ธันวาคม 2569
String thaiMonthYear(DateTime date) {
  return '${thaiMonths[date.month - 1]} ${date.year + 543}';
}

// 08:00
String timeText(int hour, int minute) {
  return '${_two(hour)}:${_two(minute)}';
}

// Number of whole days from [from] to [to] (time of day is ignored).
int daysBetween(DateTime from, DateTime to) {
  final DateTime a = DateTime(from.year, from.month, from.day);
  final DateTime b = DateTime(to.year, to.month, to.day);
  return b.difference(a).inDays;
}

// Adds months and keeps the day inside the month (31 Jan + 1 month = 28/29 Feb).
DateTime addMonths(DateTime date, int months) {
  final int totalMonths = date.month - 1 + months;
  final int year = date.year + totalMonths ~/ 12;
  final int month = totalMonths % 12 + 1;
  final int lastDay = DateTime(year, month + 1, 0).day;
  final int day = date.day > lastDay ? lastDay : date.day;
  return DateTime(year, month, day);
}

// 1,200 / 8,990
String moneyText(double value) {
  final String digits = value.round().toString();
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return buffer.toString();
}
