import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/filter_chips.dart';

// 20 สรุปภาพรวม — bars are plain Containers, the donut uses fl_chart PieChart.
class SummaryPage extends StatefulWidget {
  const SummaryPage({super.key});

  @override
  State createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  final List<String> ranges = ['เดือนนี้', '3 เดือน', '6 เดือน', '1 ปี'];
  int selectedRange = 0;

  // Sample spending per period (will be summed from the items table).
  final List<double> bars = [22, 34, 28, 46, 38, 52, 44, 62, 50, 70];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'สรุปภาพรวม',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        children: [
          FilterChipsRow(
            labels: ranges,
            selected: selectedRange,
            onSelected: (index) {
              setState(() {
                selectedRange = index;
              });
            },
          ),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ค่าใช้จ่าย Subscription',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: '1,200 ',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
                        children: [
                          TextSpan(text: 'บาท', style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: '↑ 12% ',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.green,
                          fontWeight: FontWeight.w600,
                        ),
                        children: [
                          TextSpan(
                            text: '30 วัน',
                            style: TextStyle(
                              color: AppColors.text2,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 84,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (int i = 0; i < bars.length; i++)
                        Expanded(
                          child: Container(
                            height: bars[i],
                            margin: EdgeInsets.only(left: i == 0 ? 0 : 9),
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(5),
                                bottom: Radius.circular(2),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: i.isOdd
                                    ? const [Color(0xFF9E85FF), Color(0xFF7B5CFA)]
                                    : const [Color(0xFFB9A6FF), Color(0xFF9C86FF)],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StatCard(
                    image: 'ic_cutlery.png',
                    title: 'อาหารที่ใช้ไป',
                    value: '12 รายการ',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _StatCard(
                    image: 'ic_warning.png',
                    title: 'ของที่ใกล้หมดอายุ',
                    value: '3 รายการ',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'สถิติการใช้งาน',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    SizedBox(
                      width: 104,
                      height: 104,
                      child: PieChart(
                        PieChartData(
                          centerSpaceRadius: 30,
                          sectionsSpace: 0,
                          startDegreeOffset: -90,
                          sections: [
                            _section(45, AppColors.primary),
                            _section(35, AppColors.green),
                            _section(20, AppColors.yellow),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    const Expanded(
                      child: Column(
                        children: [
                          _Legend(color: AppColors.primary, label: 'Subscription', value: '45%'),
                          SizedBox(height: 7),
                          _Legend(color: AppColors.green, label: 'อาหาร', value: '35%'),
                          SizedBox(height: 7),
                          _Legend(color: AppColors.yellow, label: 'อื่น ๆ', value: '20%'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PieChartSectionData _section(double value, Color color) {
    return PieChartSectionData(
      value: value,
      color: color,
      radius: 14,
      showTitle: false,
    );
  }
}

class _StatCard extends StatelessWidget {
  final String image;
  final String title;
  final String value;

  const _StatCard({required this.image, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AssetImageBox(name: image, width: 40, height: 40),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _Legend({required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
      ],
    );
  }
}
