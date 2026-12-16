import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

// Text and colors of the small status tag on each list row.
class StatusInfo {
  final String text;
  final Color color;
  final Color background;

  const StatusInfo(this.text, this.color, this.background);
}

const StatusInfo _pink = StatusInfo('', AppColors.pink, AppColors.pinkLight);
const StatusInfo _orange = StatusInfo('', AppColors.orange, AppColors.orangeLight);
const StatusInfo _red = StatusInfo('', AppColors.red, AppColors.redLight);
const StatusInfo _green = StatusInfo('', AppColors.green, AppColors.greenLight);
const StatusInfo _purple = StatusInfo(
  '',
  AppColors.primaryText,
  AppColors.primaryLight2,
);

StatusInfo _withText(StatusInfo base, String text) {
  return StatusInfo(text, base.color, base.background);
}

// "อีก 4 วัน", "อีก 3 เดือน", "อีก 2 ปี"
String timeLeftText(int days, {String prefix = 'อีก'}) {
  if (days >= 365) return '$prefix ${days ~/ 365} ปี';
  if (days >= 60) return '$prefix ${days ~/ 30} เดือน';
  return '$prefix $days วัน';
}

// Food list: ใกล้หมดอายุ / ควรใช้ / เร่งใช้ / ปกติ / หมดอายุแล้ว
StatusInfo foodStatus(int daysLeft) {
  if (daysLeft < 0) return _withText(_red, 'หมดอายุแล้ว');
  if (daysLeft <= 1) return _withText(_pink, 'ใกล้หมดอายุ');
  if (daysLeft <= 2) return _withText(_red, 'ควรใช้');
  if (daysLeft <= 4) return _withText(_orange, 'เร่งใช้');
  return _withText(_green, 'ปกติ');
}

// Subscription list: วันนี้ / อีก N วัน
StatusInfo subscriptionStatus(int daysLeft) {
  if (daysLeft <= 0) return _withText(_purple, 'วันนี้');
  if (daysLeft <= 7) return _withText(_orange, timeLeftText(daysLeft));
  return _withText(_green, timeLeftText(daysLeft));
}

// Warranty list: เหลืออีก N วัน
StatusInfo warrantyStatus(int daysLeft) {
  if (daysLeft < 0) return _withText(_red, 'หมดประกันแล้ว');
  return _withText(_purple, 'เหลืออีก $daysLeft วัน');
}

// Cosmetic grid: เหลือ N วัน
StatusInfo cosmeticStatus(int daysLeft) {
  if (daysLeft < 0) return _withText(_red, 'หมดอายุแล้ว');
  final String text = timeLeftText(daysLeft, prefix: 'เหลือ');
  if (daysLeft <= 7) return _withText(_pink, text);
  if (daysLeft <= 30) return _withText(_orange, text);
  return _withText(_green, text);
}

// Other / custom categories: อีก N วัน
StatusInfo generalStatus(int daysLeft) {
  if (daysLeft < 0) return _withText(_red, 'หมดอายุแล้ว');
  if (daysLeft <= 30) return _withText(_orange, timeLeftText(daysLeft));
  return _withText(_green, timeLeftText(daysLeft));
}

// History tags.
StatusInfo historyStatus(String action) {
  if (action == 'used') return _withText(_green, 'ใช้หมด');
  if (action == 'discarded') return _withText(_red, 'ทิ้ง');
  if (action == 'cancelled') return _withText(_purple, 'ยกเลิก');
  return _withText(_orange, 'หมดประกัน');
}
