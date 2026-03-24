import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../repositories/streak_manager.dart';
import '../../repositories/vocab_repository.dart';
import '../../theme_provider.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatefulWidget {
  final String userId;
  const DashboardScreen({Key? key, required this.userId}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final StreakManager _streakManager = StreakManager();
  final VocabRepository _vocabRepository = VocabRepository();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Text("Thống kê & Tiến độ", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: context.textPrimary)),
          const SizedBox(height: 4),
          Text("Theo dõi hành trình học tập của bạn", style: TextStyle(fontSize: 14, color: context.textSecondary)),
          const SizedBox(height: 20),
          _buildDailyGoalSection(),
          const SizedBox(height: 24),
          _buildStreakSection(),
          const SizedBox(height: 24),
          _buildStudyTimeChart(),
          const SizedBox(height: 24),
          Text("Phân tích Kho từ vựng", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: context.textPrimary)),
          const SizedBox(height: 16),
          _buildChartsSection(),
          const SizedBox(height: 32),
          _buildRecentActivitySection(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildStreakSection() {
    return StreamBuilder<User?>(
      stream: _streakManager.getUserStream(widget.userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: context.accentGreen));
        }
        if (!snapshot.hasData || snapshot.data == null) {
          return const Text("Không thể tải thông tin Tiến độ.", style: TextStyle(color: Colors.grey));
        }
        final user = snapshot.data!;
        
        return Column(
          children: [
            // Streak & Record Stat Cards Row
            Row(
              children: [
                Expanded(child: _StatCard(
                  icon: Icons.local_fire_department_rounded,
                  iconColor: const Color(0xFFFF9600),
                  title: "Lửa (Chuỗi)",
                  value: "${user.currentStreak}",
                  bgGradient: context.isDark ? [const Color(0xFF2D1F00), context.cardBgElevated] : [const Color(0xFFFFF3E0), context.cardBg],
                )),
                const SizedBox(width: 16),
                Expanded(child: _StatCard(
                  icon: Icons.emoji_events_rounded,
                  iconColor: const Color(0xFFFFC800),
                  title: "Kỷ lục",
                  value: "${user.longestStreak}",
                  bgGradient: context.isDark ? [const Color(0xFF2D2800), context.cardBgElevated] : [const Color(0xFFFFF8E1), context.cardBg],
                )),
              ],
            ),
            const SizedBox(height: 16),
            
            // Badges Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: context.accentYellow.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.stars_rounded, color: context.accentYellow, size: 22),
                        ),
                        const SizedBox(width: 12),
                        const Text("Huy hiệu đã mở khoá", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8, runSpacing: 8,
                      children: user.unlockedBadges.isEmpty 
                        ? [Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(color: context.cardBgElevated, borderRadius: BorderRadius.circular(12)),
                            child: Text("Học 3 ngày liên tiếp để nhận huy hiệu đầu tiên!", style: TextStyle(color: context.textSecondary, fontSize: 13)),
                          )]
                        : user.unlockedBadges.map((badge) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: context.isDark ? [const Color(0xFF3D2E00), const Color(0xFF2D2800)] : [const Color(0xFFFFF8E1), const Color(0xFFFFF3E0)]),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: context.accentYellow.withOpacity(0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.star_rounded, color: context.accentYellow, size: 18),
                                const SizedBox(width: 6),
                                Text(badge, style: TextStyle(fontWeight: FontWeight.w700, color: context.accentYellow, fontSize: 13)),
                              ],
                            ),
                          )).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStudyTimeChart() {
    // Fake data: Thời gian học trực tuyến 7 ngày qua (phút)
    final List<double> dailyMinutes = [45, 60, 30, 85, 20, 15, 55];
    final days = ["T2", "T3", "T4", "T5", "T6", "T7", "CN"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Thời gian học tập", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: context.textPrimary)),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.only(top: 24.0, right: 24.0, left: 16.0, bottom: 16.0),
            child: SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  minY: 0,
                  maxY: 100,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 25,
                    getDrawingHorizontalLine: (value) => FlLine(color: context.borderColor, strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          if (value < 0 || value >= days.length) return const Text("");
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(days[value.toInt()], style: TextStyle(color: context.textSecondary, fontSize: 12, fontWeight: FontWeight.w600)),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 25,
                        reservedSize: 32,
                        getTitlesWidget: (value, meta) {
                          return Text("${value.toInt()}p", style: TextStyle(color: context.textSecondary, fontSize: 11, fontWeight: FontWeight.w600));
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: dailyMinutes.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList(),
                      isCurved: true,
                      color: context.accentGreen,
                      barWidth: 4,
                      isStrokeCapRound: true,
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [context.accentGreen.withOpacity(0.3), context.accentGreen.withOpacity(0.0)],
                          begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        ),
                      ),
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                          radius: 4, color: Colors.white, strokeWidth: 3, strokeColor: context.accentGreen,
                        ),
                      ),
                    ),
                  ],
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      tooltipBgColor: context.accentGreen,
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((spot) => LineTooltipItem(
                          "${spot.y.toInt()} phút",
                          const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                        )).toList();
                      }
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChartsSection() {
    return FutureBuilder(
      future: Future.wait([
        _vocabRepository.getWordTypeStats(widget.userId),
        _vocabRepository.getCefrStats(widget.userId)
      ]),
      builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: SizedBox(height: 200, child: Center(child: CircularProgressIndicator(color: context.accentGreen))));
        }
        if (snapshot.hasError) return Text("Lỗi tải biểu đồ: ${snapshot.error}", style: const TextStyle(color: Colors.red));
        
        final wordTypeStats = snapshot.data![0] as Map<String, int>;
        final cefrStats = snapshot.data![1] as Map<String, int>;
        
        // Calculate accurately from repository
        final totalVocabs = wordTypeStats.values.fold(0, (sum, val) => sum + val);

        final chartColors = [
          context.accentGreen, context.accentBlue, context.accentPurple,
          context.accentYellow, context.accentOrange, context.accentRed,
        ];

        return Column(
          children: [
            // Từ đã học & Pie Chart
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Tổng từ đã học", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: context.textPrimary)),
                            const SizedBox(height: 4),
                            Text("$totalVocabs từ", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 32, color: context.accentBlue)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: context.accentBlue.withOpacity(0.1), shape: BoxShape.circle),
                          child: Icon(Icons.menu_book_rounded, color: context.accentBlue, size: 32),
                        )
                      ],
                    ),
                    const SizedBox(height: 24),
                    Divider(color: context.borderColor),
                    const SizedBox(height: 16),
                    const Text("Phân bổ Loại từ", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 210,
                      child: wordTypeStats.isEmpty 
                        ? Center(child: Text("Chưa có Dữ liệu...", style: TextStyle(color: context.textSecondary)))
                        : PieChart(PieChartData(
                          sectionsSpace: 3,
                          centerSpaceRadius: 40,
                          sections: wordTypeStats.entries.toList().asMap().entries.map((entry) {
                            return PieChartSectionData(
                              value: entry.value.value.toDouble(),
                              title: "${entry.value.key}\n(${entry.value.value})",
                              radius: 55,
                              titleStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white),
                              color: chartColors[entry.key % chartColors.length],
                            );
                          }).toList(),
                        )),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Bar Chart
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text("Phân bổ Cấp độ (CEFR)", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 200,
                      child: cefrStats.isEmpty
                        ? Center(child: Text("Chưa có Dữ liệu...", style: TextStyle(color: context.textSecondary)))
                        : BarChart(BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: cefrStats.values.isEmpty ? 10 : cefrStats.values.reduce((a, b) => a > b ? a : b) + 3.0,
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  final levels = cefrStats.keys.toList();
                                  if (value.toInt() < 0 || value.toInt() >= levels.length) return const Text("");
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(levels[value.toInt()], style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: context.textSecondary)),
                                  );
                                }
                              )
                            ),
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          ),
                          gridData: const FlGridData(show: false),
                          borderData: FlBorderData(show: false),
                          barGroups: cefrStats.entries.toList().asMap().entries.map((entry) {
                            return BarChartGroupData(
                              x: entry.key,
                              barRods: [
                                BarChartRodData(
                                  toY: entry.value.value.toDouble(),
                                  gradient: LinearGradient(
                                    colors: [chartColors[entry.key % chartColors.length], chartColors[entry.key % chartColors.length].withOpacity(0.6)],
                                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                                  ),
                                  width: 28,
                                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                                )
                              ]
                            );
                          }).toList(),
                        )),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // >>> NEW: Daily Goal & Review Call-to-action
  Widget _buildDailyGoalSection() {
    return Column(
      children: [
        // Daily Goal
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 60, height: 60,
                      child: CircularProgressIndicator(
                        value: 0.75, // 15/20 words
                        strokeWidth: 8,
                        backgroundColor: context.borderColor,
                        valueColor: AlwaysStoppedAnimation<Color>(context.accentGreen),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Icon(Icons.flag_rounded, color: context.accentGreen, size: 28),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Mục tiêu hàng ngày", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: context.textPrimary)),
                      const SizedBox(height: 4),
                      Text("Đã học 15/20 từ vựng hôm nay", style: TextStyle(color: context.textSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Text("Tuyệt vời! Bạn sắp đạt chỉ tiêu rồi.", style: TextStyle(color: context.accentGreen, fontSize: 12, fontWeight: FontWeight.w700)),
                    ]
                  ),
                ),
              ],
            ),
          )
        ),
        const SizedBox(height: 12),
        // Spaced Repetition Review
        Card(
          color: context.accentBlue.withOpacity(0.1),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: context.accentBlue.withOpacity(0.3))),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: context.accentBlue, shape: BoxShape.circle),
                  child: const Icon(Icons.psychology_rounded, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Ôn tập ngắt quãng", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: context.accentBlue)),
                      const SizedBox(height: 4),
                      Text("Đến hạn ôn tập 12 từ vựng cũ.", style: TextStyle(color: context.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
                    ]
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.accentBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  child: const Text("Ôn ngay", style: TextStyle(fontWeight: FontWeight.w700)),
                )
              ],
            ),
          )
        )
      ],
    );
  }

  // >>> NEW: Recent Activity Timeline
  Widget _buildRecentActivitySection() {
    final activities = [
      {"icon": Icons.add_circle_outline_rounded, "color": context.accentGreen, "title": "Đã thêm từ mới", "desc": "Bạn vừa lưu từ vựng 'computer'.", "time": "Vừa xong"},
      {"icon": Icons.quiz_rounded, "color": context.accentOrange, "title": "Bài tập Ngữ pháp", "desc": "Đạt 9/10 điểm bài Hiện tại Đơn.", "time": "2 giờ trước"},
      {"icon": Icons.local_fire_department_rounded, "color": const Color(0xFFFF9600), "title": "Chuỗi học tập", "desc": "Đạt chuỗi 5 ngày học liên tiếp!", "time": "Hôm qua"},
      {"icon": Icons.emoji_events_rounded, "color": const Color(0xFFFFC800), "title": "Huy hiệu mới", "desc": "Mở khoá thành công huy hiệu '3_DAYS'.", "time": "2 ngày trước"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Hoạt động gần đây", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: context.textPrimary)),
        const SizedBox(height: 16),
        Card(
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            separatorBuilder: (context, index) => Divider(color: context.borderColor, height: 1),
            itemBuilder: (context, index) {
              final act = activities[index];
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: (act["color"] as Color).withOpacity(0.15), shape: BoxShape.circle),
                  child: Icon(act["icon"] as IconData, color: act["color"] as Color, size: 24),
                ),
                title: Text(act["title"] as String, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: context.textPrimary)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(act["desc"] as String, style: TextStyle(color: context.textSecondary, fontSize: 13)),
                ),
                trailing: Text(act["time"] as String, style: TextStyle(color: context.textSecondary, fontSize: 11, fontWeight: FontWeight.w600)),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;
  final List<Color> bgGradient;

  const _StatCard({required this.icon, required this.iconColor, required this.title, required this.value, required this.bgGradient});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: bgGradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.borderColor),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: context.textPrimary)),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(fontSize: 11, color: context.textSecondary), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
