import 'package:flutter/material.dart';
import '../../theme_provider.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====== GREETING ======
          Text("Xin chào! 👋", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: context.textPrimary)),
          const SizedBox(height: 4),
          Text("Khám phá tin tức & cơ hội học tập hôm nay", style: TextStyle(fontSize: 14, color: context.textSecondary)),
          const SizedBox(height: 20),

          // ====== BANNER CHÍNH ======
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF58CC02), Color(0xFF89E219)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: const Color(0xFF58CC02).withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(20)),
                  child: const Text("🔥 HOT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)),
                ),
                const SizedBox(height: 12),
                const Text("Kỳ thi IELTS tháng 4/2026", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 6),
                const Text("Đăng ký ngay kỳ thi IELTS Academic tại IDP. Hạn cuối: 28/03/2026. Nhận ưu đãi giảm 10% phí thi cho sinh viên.",
                  style: TextStyle(fontSize: 13, color: Colors.white70, height: 1.5)),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: const Text("Xem chi tiết →", style: TextStyle(color: Color(0xFF58CC02), fontWeight: FontWeight.w800, fontSize: 13)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ====== CHỨNG CHỈ ĐANG TUYỂN ======
          _sectionHeader(context, "📜 Chứng chỉ đang tuyển sinh"),
          const SizedBox(height: 12),
          SizedBox(
            height: 165,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _certCard(context, title: "IELTS Academic", org: "British Council", date: "15/04/2026", fee: "4.895.000đ",
                  color1: const Color(0xFF1CB0F6), color2: const Color(0xFF0095D9), icon: "🌍"),
                _certCard(context, title: "TOEIC L&R", org: "IIG Vietnam", date: "20/04/2026", fee: "1.330.000đ",
                  color1: const Color(0xFFFF9600), color2: const Color(0xFFFF6B00), icon: "📊"),
                _certCard(context, title: "VSTEP B2", org: "Đại học Ngoại ngữ", date: "25/04/2026", fee: "1.800.000đ",
                  color1: const Color(0xFFCE82FF), color2: const Color(0xFF9B59B6), icon: "🎓"),
                _certCard(context, title: "Cambridge B2", org: "Hội đồng Anh", date: "10/05/2026", fee: "4.200.000đ",
                  color1: const Color(0xFFFF4B4B), color2: const Color(0xFFE91E63), icon: "🏆"),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ====== TIN TỨC ======
          _sectionHeader(context, "📰 Tin tức mới nhất"),
          const SizedBox(height: 12),
          _newsCard(context,
            tag: "Giáo dục", tagColor: context.accentBlue,
            title: "Bộ GD&ĐT: Yêu cầu bắt buộc chứng chỉ Ngoại ngữ tốt nghiệp ĐH từ 2027",
            desc: "Sinh viên tốt nghiệp từ năm 2027 phải đạt trình độ B1 trở lên theo khung CEFR.",
            time: "2 giờ trước"),
          _newsCard(context,
            tag: "IELTS", tagColor: context.accentGreen,
            title: "Mẹo đạt 7.0 IELTS Writing Task 2 trong 30 ngày",
            desc: "Hướng dẫn chi tiết cách luyện viết essay hiệu quả với phương pháp 3P.",
            time: "5 giờ trước"),
          _newsCard(context,
            tag: "Sự kiện", tagColor: context.accentOrange,
            title: "Workshop miễn phí: Chinh phục TOEIC 900+ cùng chuyên gia",
            desc: "Tham gia workshop trực tuyến ngày 30/03 với giảng viên 990/990 TOEIC.",
            time: "1 ngày trước"),
          const SizedBox(height: 24),

          // ====== KHÓA HỌC NỔI BẬT ======
          _sectionHeader(context, "🎯 Khóa học nổi bật"),
          const SizedBox(height: 12),
          _courseCard(context, title: "IELTS Intensive 6.5+", teacher: "Ms. Nguyễn Thanh Hà",
            rating: "4.9", students: "2.3K", price: "2.500.000đ", oldPrice: "4.000.000đ",
            gradient: [const Color(0xFF1CB0F6), const Color(0xFF0077B6)]),
          const SizedBox(height: 12),
          _courseCard(context, title: "TOEIC 700+ trong 2 tháng", teacher: "Mr. Trần Văn Minh",
            rating: "4.8", students: "1.8K", price: "1.800.000đ", oldPrice: "3.200.000đ",
            gradient: [const Color(0xFFFF9600), const Color(0xFFE67E00)]),
          const SizedBox(height: 12),
          _courseCard(context, title: "Giao tiếp Tiếng Anh A-Z", teacher: "Ms. Lê Thị Mai",
            rating: "4.7", students: "3.1K", price: "990.000đ", oldPrice: "2.000.000đ",
            gradient: [const Color(0xFF58CC02), const Color(0xFF3DA302)]),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String text) {
    return Row(children: [
      Expanded(child: Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: context.textPrimary))),
      Text("Xem tất cả", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.accentBlue)),
    ]);
  }

  Widget _certCard(BuildContext context, {required String title, required String org, required String date, required String fee, required Color color1, required Color color2, required String icon}) {
    return Container(
      width: 160, margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color1, color2], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: color1.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(icon, style: const TextStyle(fontSize: 28)),
        const Spacer(),
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
        const SizedBox(height: 2),
        Text(org, style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.8))),
        const SizedBox(height: 6),
        Row(children: [
          Icon(Icons.calendar_today, size: 11, color: Colors.white.withOpacity(0.8)),
          const SizedBox(width: 4),
          Text(date, style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.8))),
        ]),
        const SizedBox(height: 2),
        Text(fee, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
      ]),
    );
  }

  Widget _newsCard(BuildContext context, {required String tag, required Color tagColor, required String title, required String desc, required String time}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: context.cardBg, borderRadius: BorderRadius.circular(18), border: Border.all(color: context.borderColor)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: tagColor.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
            child: Text(tag, style: TextStyle(color: tagColor, fontWeight: FontWeight.w700, fontSize: 11)),
          ),
          const Spacer(),
          Text(time, style: TextStyle(color: context.textHint, fontSize: 11)),
        ]),
        const SizedBox(height: 10),
        Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: context.textPrimary, height: 1.4)),
        const SizedBox(height: 6),
        Text(desc, style: TextStyle(fontSize: 13, color: context.textSecondary, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
      ]),
    );
  }

  Widget _courseCard(BuildContext context, {required String title, required String teacher, required String rating,
    required String students, required String price, required String oldPrice, required List<Color> gradient}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: context.cardBg, borderRadius: BorderRadius.circular(18), border: Border.all(color: context.borderColor)),
      child: Row(children: [
        Container(
          width: 60, height: 60,
          decoration: BoxDecoration(gradient: LinearGradient(colors: gradient), borderRadius: BorderRadius.circular(16)),
          child: const Center(child: Text("📚", style: TextStyle(fontSize: 28))),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: context.textPrimary)),
          const SizedBox(height: 3),
          Text(teacher, style: TextStyle(fontSize: 12, color: context.textSecondary)),
          const SizedBox(height: 6),
          Row(children: [
            Icon(Icons.star_rounded, color: context.accentYellow, size: 16),
            const SizedBox(width: 2),
            Text(rating, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: context.textPrimary)),
            const SizedBox(width: 8),
            Icon(Icons.people_alt_outlined, color: context.textHint, size: 14),
            const SizedBox(width: 3),
            Text(students, style: TextStyle(fontSize: 12, color: context.textSecondary)),
            const Spacer(),
            Text(oldPrice, style: TextStyle(fontSize: 11, color: context.textHint, decoration: TextDecoration.lineThrough)),
            const SizedBox(width: 6),
            Text(price, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: context.accentGreen)),
          ]),
        ])),
      ]),
    );
  }
}
