import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/item.dart';
import '../services/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/date_utils.dart';
import '../widgets/app_card.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/base_page.dart';
import '../widgets/common_widgets.dart';

// 15 ปฏิทินวันหมดอายุ — bottom tab 1.
// Month grid built with GridView (7 columns); a colored dot marks a day
// that has an item. The list shows items due from the selected day + 2 days.
class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final List<String> weekDays = ['อา', 'จ', 'อ', 'พ', 'พฤ', 'ศ', 'ส'];
  late DateTime month;
  late DateTime selectedDay;

  @override
  void initState() {
    super.initState();
    month = DateTime(MockData.today.year, MockData.today.month);
    selectedDay = MockData.today;
  }

  bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Item? _firstItemOn(DateTime day) {
    for (final Item item in MockData.items) {
      if (_sameDay(item.expiryDate, day)) return item;
    }
    return null;
  }

  void _changeMonth(int step) {
    setState(() {
      month = DateTime(month.year, month.month + step);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Item> dayItems = MockData.items.where((item) {
      final int d = daysBetween(selectedDay, item.expiryDate);
      return d >= 0 && d <= 2;
    }).toList();
    dayItems.sort((a, b) => a.expiryDate.compareTo(b.expiryDate));

    final bool isToday = _sameDay(selectedDay, MockData.today);
    final String listTitle = isToday
        ? 'รายการในวันนี้ (${dayItems.length} รายการ)'
        : 'รายการวันที่ ${thaiDayMonth(selectedDay)} (${dayItems.length} รายการ)';

    final Widget body = ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      children: [
        AppCard(
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left_rounded),
                    onPressed: () => _changeMonth(-1),
                  ),
                  Expanded(
                    child: Text(
                      thaiMonthYear(month),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right_rounded),
                    onPressed: () => _changeMonth(1),
                  ),
                ],
              ),
              Row(
                children: [
                  for (int i = 0; i < 7; i++)
                    Expanded(
                      child: Text(
                        weekDays[i],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: i == 0 ? AppColors.red : AppColors.text2,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              _buildMonthGrid(),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SectionTitle(title: listTitle),
        const SizedBox(height: 8),
        if (dayItems.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: Text('ไม่มีรายการ', style: subStyle)),
          )
        else
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Column(
              children: [
                for (int i = 0; i < dayItems.length; i++) ...[
                  if (i > 0) const LineDivider(),
                  _buildDayRow(dayItems[i]),
                ],
              ],
            ),
          ),
      ],
    );

    return BasePage(index: 1, title: 'ปฏิทินวันหมดอายุ', body: body);
  }

  Widget _buildMonthGrid() {
    final int firstWeekday = DateTime(month.year, month.month, 1).weekday % 7;
    final int daysInMonth = DateTime(month.year, month.month + 1, 0).day;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: firstWeekday + daysInMonth,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisExtent: 40,
      ),
      itemBuilder: (context, index) {
        if (index < firstWeekday) return const SizedBox();

        final DateTime day = DateTime(
          month.year,
          month.month,
          index - firstWeekday + 1,
        );
        final bool selected = _sameDay(day, selectedDay);
        final bool today = _sameDay(day, MockData.today);
        final Item? item = _firstItemOn(day);

        Color? circle;
        Color textColor = day.weekday == DateTime.sunday
            ? AppColors.red
            : AppColors.text;
        if (selected) {
          circle = AppColors.primary;
          textColor = Colors.white;
        } else if (today) {
          circle = AppColors.blue;
          textColor = Colors.white;
        }

        return InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            setState(() {
              selectedDay = day;
            });
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: circle, shape: BoxShape.circle),
                child: Text(
                  '${day.day}',
                  style: TextStyle(
                    fontSize: 13,
                    color: textColor,
                    fontWeight: circle == null
                        ? FontWeight.w400
                        : FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: item == null || circle != null
                      ? Colors.transparent
                      : Color(MockData.categoryById(item.categoryId).colorValue),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDayRow(Item item) {
    final int days = daysBetween(MockData.today, item.expiryDate);
    final bool isSubscription = item.categoryId == 1;

    Widget leading;
    if (item.imageName == null) {
      leading = LetterLogo(
        text: item.logoText ?? item.name[0],
        color: Color(item.logoColor ?? 0xFF7B5CFA),
        textColor: Color(item.logoTextColor ?? 0xFFFFFFFF),
        size: 40,
      );
    } else {
      leading = AssetImageBox(name: item.imageName!, width: 40, height: 40);
    }

    Widget trailing;
    if (days <= 0) {
      trailing = const Text(
        'วันนี้',
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      );
    } else {
      trailing = const Icon(Icons.warning_rounded, color: AppColors.yellow);
    }

    String subtitle;
    if (isSubscription) {
      subtitle = days <= 0 ? 'ต่ออายุสมาชิก' : 'ต่ออายุในอีก $days วัน';
    } else {
      subtitle = days <= 0 ? 'หมดอายุวันนี้' : 'หมดอายุใน $days วัน';
    }

    return InkWell(
      onTap: () => context.push('/item/${item.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: boldStyle),
                  Text(subtitle, style: subStyle),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
