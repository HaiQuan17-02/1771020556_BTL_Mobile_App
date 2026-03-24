import 'dart:async';
import '../models/models.dart';

/// BẢN DEMO BTL: Giả lập lưu trữ từ vựng và thuật toán AI sinh nghĩa
class VocabRepository {
  static final List<Vocab> _vocabs = [
    // 1. Sức khoẻ & Y tế
    Vocab(id: "h1", word: "Prescription", partOfSpeech: "Noun", ipa: "/prɪˈskrɪp.ʃən/", meaningVi: "Đơn thuốc", exampleSentence: "The doctor gave me a prescription for antibiotics.", cefrLevel: "B2", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 5000000),
    Vocab(id: "h2", word: "Symptom", partOfSpeech: "Noun", ipa: "/ˈsɪmp.təm/", meaningVi: "Triệu chứng", exampleSentence: "A fever is a common symptom of the flu.", cefrLevel: "B1", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 4900000),
    Vocab(id: "h3", word: "Diagnose", partOfSpeech: "Verb", ipa: "/ˌdaɪ.əɡˈnoʊz/", meaningVi: "Chẩn đoán", exampleSentence: "He was diagnosed with diabetes last year.", cefrLevel: "C1", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 4800000),
    Vocab(id: "h4", word: "Vaccine", partOfSpeech: "Noun", ipa: "/ˈvæk.siːn/", meaningVi: "Vắc-xin", exampleSentence: "Scientists are developing a new vaccine.", cefrLevel: "A2", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 4700000),
    Vocab(id: "h5", word: "Chronic", partOfSpeech: "Adj", ipa: "/ˈkrɑː.nɪk/", meaningVi: "Mãn tính", exampleSentence: "She suffers from chronic back pain.", cefrLevel: "C1", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 4600000),

    // 2. Du lịch & Khám phá
    Vocab(id: "t1", word: "Itinerary", partOfSpeech: "Noun", ipa: "/aɪˈtɪn.ə.rer.i/", meaningVi: "Lịch trình", exampleSentence: "We planned a strict itinerary for our trip.", cefrLevel: "C1", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 4500000),
    Vocab(id: "t2", word: "Destination", partOfSpeech: "Noun", ipa: "/ˌdes.təˈneɪ.ʃən/", meaningVi: "Điểm đến", exampleSentence: "Paris is a popular tourist destination.", cefrLevel: "A2", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 4400000),
    Vocab(id: "t3", word: "Luggage", partOfSpeech: "Noun", ipa: "/ˈlʌɡ.ɪdʒ/", meaningVi: "Hành lý", exampleSentence: "Do not leave your luggage unattended.", cefrLevel: "A2", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 4300000),
    Vocab(id: "t4", word: "Excursion", partOfSpeech: "Noun", ipa: "/ɪkˈskɝː.ʃən/", meaningVi: "Chuyến dã ngoại", exampleSentence: "We went on an excursion to the mountains.", cefrLevel: "B2", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 4200000),
    Vocab(id: "t5", word: "Souvenir", partOfSpeech: "Noun", ipa: "/ˌsuː.vəˈnɪr/", meaningVi: "Quà lưu niệm", exampleSentence: "I bought souvenirs for my family in Hanoi.", cefrLevel: "A2", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 4100000),

    // 3. Ẩm thực
    Vocab(id: "f1", word: "Ingredient", partOfSpeech: "Noun", ipa: "/ɪnˈɡriː.di.ənt/", meaningVi: "Nguyên liệu", exampleSentence: "Fresh ingredients are crucial for a good salad.", cefrLevel: "B1", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 4000000),
    Vocab(id: "f2", word: "Recipe", partOfSpeech: "Noun", ipa: "/ˈres.ə.pi/", meaningVi: "Công thức nẫu ăn", exampleSentence: "I followed my mom's recipe for this cake.", cefrLevel: "A2", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 3900000),
    Vocab(id: "f3", word: "Nutritious", partOfSpeech: "Adj", ipa: "/nuːˈtrɪʃ.əs/", meaningVi: "Bổ dưỡng", exampleSentence: "A nutritious breakfast gives you energy.", cefrLevel: "B2", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 3800000),
    Vocab(id: "f4", word: "Beverage", partOfSpeech: "Noun", ipa: "/ˈbev.ɚ.ɪdʒ/", meaningVi: "Đồ uống", exampleSentence: "Hot beverages are served in the lounge.", cefrLevel: "B2", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 3700000),
    Vocab(id: "f5", word: "Vegetarian", partOfSpeech: "Noun", ipa: "/ˌvedʒ.əˈter.i.ən/", meaningVi: "Người ăn chay", exampleSentence: "Are there any vegetarian options on the menu?", cefrLevel: "A2", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 3600000),

    // 4. Mua sắm
    Vocab(id: "s1", word: "Discount", partOfSpeech: "Noun", ipa: "/ˈdɪs.kaʊnt/", meaningVi: "Giảm giá", exampleSentence: "Students get a 10% discount here.", cefrLevel: "A2", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 3500000),
    Vocab(id: "s2", word: "Receipt", partOfSpeech: "Noun", ipa: "/rɪˈsiːt/", meaningVi: "Biên lai", exampleSentence: "Keep the receipt in case you want to return it.", cefrLevel: "A2", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 3400000),
    Vocab(id: "s3", word: "Refund", partOfSpeech: "Noun", ipa: "/ˈriː.fʌnd/", meaningVi: "Hoàn tiền", exampleSentence: "I would like to request a full refund.", cefrLevel: "B1", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 3300000),
    Vocab(id: "s4", word: "Bargain", partOfSpeech: "Noun", ipa: "/ˈbɑːr.ɡɪn/", meaningVi: "Món hời", exampleSentence: "At \$10, this shirt is a real bargain.", cefrLevel: "B2", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 3200000),
    Vocab(id: "s5", word: "Warranty", partOfSpeech: "Noun", ipa: "/ˈwɔːr.ən.t̬i/", meaningVi: "Bảo hành", exampleSentence: "The laptop comes with a two-year warranty.", cefrLevel: "B2", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 3100000),

    // 5. Tài chính & Ngân hàng
    Vocab(id: "fi1", word: "Investment", partOfSpeech: "Noun", ipa: "/ɪnˈvest.mənt/", meaningVi: "Khoản đầu tư", exampleSentence: "Buying property is a long-term investment.", cefrLevel: "B2", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 3000000),
    Vocab(id: "fi2", word: "Inflation", partOfSpeech: "Noun", ipa: "/ɪnˈfleɪ.ʃən/", meaningVi: "Lạm phát", exampleSentence: "High inflation decreases our purchasing power.", cefrLevel: "C1", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 2900000),
    Vocab(id: "fi3", word: "Mortgage", partOfSpeech: "Noun", ipa: "/ˈmɔːr.ɡɪdʒ/", meaningVi: "Thế chấp", exampleSentence: "They took out a mortgage to buy their house.", cefrLevel: "B2", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 2800000),
    Vocab(id: "fi4", word: "Budget", partOfSpeech: "Noun", ipa: "/ˈbʌdʒ.ɪt/", meaningVi: "Ngân sách", exampleSentence: "We are traveling on a tight budget.", cefrLevel: "B1", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 2700000),
    Vocab(id: "fi5", word: "Debt", partOfSpeech: "Noun", ipa: "/det/", meaningVi: "Khoản nợ", exampleSentence: "He is struggling to pay off his credit card debt.", cefrLevel: "B1", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 2600000),

    // 6. Công nghệ & Đổi mới
    Vocab(id: "te1", word: "Innovation", partOfSpeech: "Noun", ipa: "/ˌɪn.əˈveɪ.ʃən/", meaningVi: "Đổi mới", exampleSentence: "Innovation is moving faster than ever.", cefrLevel: "B2", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 2500000),
    Vocab(id: "te2", word: "Algorithm", partOfSpeech: "Noun", ipa: "/ˈæl.ɡə.rɪ.ðəm/", meaningVi: "Thuật toán", exampleSentence: "The app uses a complex algorithm.", cefrLevel: "C1", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 2400000),
    Vocab(id: "te3", word: "Cybersecurity", partOfSpeech: "Noun", ipa: "/ˌsaɪ.bɚ.səˈkjʊr.ə.t̬i/", meaningVi: "An ninh mạng", exampleSentence: "Banks invest heavily in cybersecurity.", cefrLevel: "C1", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 2300000),
    Vocab(id: "te4", word: "Hardware", partOfSpeech: "Noun", ipa: "/ˈhɑːrd.wer/", meaningVi: "Phần cứng", exampleSentence: "You need powerful hardware to play this game.", cefrLevel: "B1", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 2200000),
    Vocab(id: "te5", word: "Bandwidth", partOfSpeech: "Noun", ipa: "/ˈbænd.wɪdθ/", meaningVi: "Băng thông", exampleSentence: "Streaming 4K video requires high bandwidth.", cefrLevel: "C1", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 2100000),

    // 7. Giao thông
    Vocab(id: "tr1", word: "Congestion", partOfSpeech: "Noun", ipa: "/kənˈdʒes.tʃən/", meaningVi: "Ùn tắc", exampleSentence: "Traffic congestion is a major problem.", cefrLevel: "C1", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 2000000),
    Vocab(id: "tr2", word: "Commute", partOfSpeech: "Verb", ipa: "/kəˈmjuːt/", meaningVi: "Đi làm", exampleSentence: "He has a long daily commute to his office.", cefrLevel: "B2", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 1900000),
    Vocab(id: "tr3", word: "Pedestrian", partOfSpeech: "Noun", ipa: "/pəˈdes.tri.ən/", meaningVi: "Người đi bộ", exampleSentence: "The bridge is built solely for pedestrians.", cefrLevel: "B1", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 1800000),
    Vocab(id: "tr4", word: "Intersection", partOfSpeech: "Noun", ipa: "/ˌɪn.t̬ɚˈsek.ʃən/", meaningVi: "Ngã tư", exampleSentence: "Turn left at the next intersection.", cefrLevel: "B2", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 1700000),
    Vocab(id: "tr5", word: "Passenger", partOfSpeech: "Noun", ipa: "/ˈpæs.ən.dʒɚ/", meaningVi: "Hành khách", exampleSentence: "The bus can carry up to 50 passengers.", cefrLevel: "A2", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 1600000),

    // 8. Giáo dục
    Vocab(id: "ed1", word: "Curriculum", partOfSpeech: "Noun", ipa: "/kəˈrɪk.jə.ləm/", meaningVi: "Chương trình học", exampleSentence: "Coding is now part of the curriculum.", cefrLevel: "B2", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 1500000),
    Vocab(id: "ed2", word: "Scholarship", partOfSpeech: "Noun", ipa: "/ˈskɑː.lɚ.ʃɪp/", meaningVi: "Học bổng", exampleSentence: "She won a full scholarship to Harvard.", cefrLevel: "A2", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 1400000),
    Vocab(id: "ed3", word: "Assignment", partOfSpeech: "Noun", ipa: "/əˈsaɪn.mənt/", meaningVi: "Bài tập lớn", exampleSentence: "I have a difficult history assignment.", cefrLevel: "B1", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 1300000),
    Vocab(id: "ed4", word: "Lecturer", partOfSpeech: "Noun", ipa: "/ˈlek.tʃɚ.ɚ/", meaningVi: "Giảng viên", exampleSentence: "The university lecturer gave an inspiring talk.", cefrLevel: "B2", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 1200000),
    Vocab(id: "ed5", word: "Enroll", partOfSpeech: "Verb", ipa: "/ɪnˈroʊl/", meaningVi: "Ghi danh", exampleSentence: "I decided to enroll in an online course.", cefrLevel: "B2", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 1100000),

    // 9. Gia đình
    Vocab(id: "fa1", word: "Sibling", partOfSpeech: "Noun", ipa: "/ˈsɪb.lɪŋ/", meaningVi: "Anh chị em ruột", exampleSentence: "I have three siblings in my family.", cefrLevel: "B2", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 1000000),
    Vocab(id: "fa2", word: "Spouse", partOfSpeech: "Noun", ipa: "/spaʊs/", meaningVi: "Vợ / Chồng", exampleSentence: "Employees and their spouses are invited.", cefrLevel: "B2", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 900000),
    Vocab(id: "fa3", word: "Upbringing", partOfSpeech: "Noun", ipa: "/ˈʌpˌbrɪŋ.ɪŋ/", meaningVi: "Sự nuôi dưỡng", exampleSentence: "She had a strict upbringing back in the village.", cefrLevel: "C1", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 800000),
    Vocab(id: "fa4", word: "Ancestor", partOfSpeech: "Noun", ipa: "/ˈæn.ses.tɚ/", meaningVi: "Tổ tiên", exampleSentence: "My ancestors came from a small island.", cefrLevel: "B2", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 700000),
    Vocab(id: "fa5", word: "Relative", partOfSpeech: "Noun", ipa: "/ˈrel.ə.t̬ɪv/", meaningVi: "Họ hàng", exampleSentence: "All of his close relatives attended the wedding.", cefrLevel: "A2", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 600000),

    // 10. Thể thao & Giải trí
    Vocab(id: "sp1", word: "Tournament", partOfSpeech: "Noun", ipa: "/ˈtʊr.nə.mənt/", meaningVi: "Giải đấu", exampleSentence: "They won the regional tennis tournament.", cefrLevel: "B1", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 500000),
    Vocab(id: "sp2", word: "Athlete", partOfSpeech: "Noun", ipa: "/ˈæθ.liːt/", meaningVi: "Vận động viên", exampleSentence: "Professional athletes train very hard.", cefrLevel: "B1", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 400000),
    Vocab(id: "sp3", word: "Referee", partOfSpeech: "Noun", ipa: "/ˌref.əˈriː/", meaningVi: "Trọng tài", exampleSentence: "The referee blew his whistle.", cefrLevel: "B2", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 300000),
    Vocab(id: "sp4", word: "Opponent", partOfSpeech: "Noun", ipa: "/əˈpoʊ.nənt/", meaningVi: "Đối thủ", exampleSentence: "He knocked out his opponent.", cefrLevel: "B2", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 200000),
    Vocab(id: "sp5", word: "Endurance", partOfSpeech: "Noun", ipa: "/ɪnˈdʊr.əns/", meaningVi: "Sức bền", exampleSentence: "Running a marathon requires incredible endurance.", cefrLevel: "C1", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 100000),

    // --- BATCH 2: NEXT 50 WORDS ---
    
    // 1. Sức khoẻ & Y tế (5 thêm)
    Vocab(id: "h6", word: "Immune", partOfSpeech: "Adj", ipa: "/ɪˈmjuːn/", meaningVi: "Miễn dịch", exampleSentence: "A good diet boosts your immune system.", cefrLevel: "B2", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 90000),
    Vocab(id: "h7", word: "Rehabilitation", partOfSpeech: "Noun", ipa: "/ˌriː.həˌbɪl.əˈteɪ.ʃən/", meaningVi: "Phục hồi chức năng", exampleSentence: "He needs months of physical rehabilitation.", cefrLevel: "C2", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 89000),
    Vocab(id: "h8", word: "Epidemic", partOfSpeech: "Noun", ipa: "/ˌep.əˈdem.ɪk/", meaningVi: "Bệnh dịch", exampleSentence: "The flu epidemic spread rapidly.", cefrLevel: "C1", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 88000),
    Vocab(id: "h9", word: "Surgeon", partOfSpeech: "Noun", ipa: "/ˈsɝː.dʒən/", meaningVi: "Bác sĩ phẫu thuật", exampleSentence: "The surgeon successfully removed the tumor.", cefrLevel: "B2", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 87000),
    Vocab(id: "h10", word: "Treatment", partOfSpeech: "Noun", ipa: "/ˈtriːt.mənt/", meaningVi: "Sự điều trị", exampleSentence: "She is responding well to the new treatment.", cefrLevel: "A2", topic: "Sức khoẻ & Y tế", createdAt: DateTime.now().millisecondsSinceEpoch - 86000),

    // 2. Du lịch & Khám phá (5 thêm)
    Vocab(id: "t6", word: "Picturesque", partOfSpeech: "Adj", ipa: "/ˌpɪk.tʃərˈesk/", meaningVi: "Đẹp như tranh vẽ", exampleSentence: "We stayed in a picturesque fishing village.", cefrLevel: "C1", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 85000),
    Vocab(id: "t7", word: "Wanderlust", partOfSpeech: "Noun", ipa: "/ˈwɑːn.dɚ.lʌst/", meaningVi: "Niềm đam mê du lịch", exampleSentence: "His wanderlust led him to 50 countries.", cefrLevel: "C2", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 84000),
    Vocab(id: "t8", word: "Aviation", partOfSpeech: "Noun", ipa: "/ˌeɪ.viˈeɪ.ʃən/", meaningVi: "Hàng không", exampleSentence: "The aviation industry was hit hard.", cefrLevel: "C1", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 83000),
    Vocab(id: "t9", word: "Accommodation", partOfSpeech: "Noun", ipa: "/əˌkɑː.məˈdeɪ.ʃən/", meaningVi: "Chỗ ở", exampleSentence: "The price includes flights and accommodation.", cefrLevel: "B1", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 82000),
    Vocab(id: "t10", word: "Passport", partOfSpeech: "Noun", ipa: "/ˈpæs.pɔːrt/", meaningVi: "Hộ chiếu", exampleSentence: "You need a valid passport to travel abroad.", cefrLevel: "A1", topic: "Du lịch & Khám phá", createdAt: DateTime.now().millisecondsSinceEpoch - 81000),

    // 3. Ẩm thực (5 thêm)
    Vocab(id: "f6", word: "Gastronomy", partOfSpeech: "Noun", ipa: "/ɡæsˈtrɑː.nə.mi/", meaningVi: "Nghệ thuật ẩm thực", exampleSentence: "French gastronomy is renowned worldwide.", cefrLevel: "C2", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 80000),
    Vocab(id: "f7", word: "Flavorful", partOfSpeech: "Adj", ipa: "/ˈfleɪ.vɚ.fəl/", meaningVi: "Đậm đà hương vị", exampleSentence: "The soup was rich and flavorful.", cefrLevel: "C1", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 79000),
    Vocab(id: "f8", word: "Appetizer", partOfSpeech: "Noun", ipa: "/ˈæp.ə.taɪ.zɚ/", meaningVi: "Món khai vị", exampleSentence: "We ordered spring rolls as an appetizer.", cefrLevel: "B2", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 78000),
    Vocab(id: "f9", word: "Cuisine", partOfSpeech: "Noun", ipa: "/kwɪˈziːn/", meaningVi: "Phong cách ẩm thực", exampleSentence: "Vietnamese cuisine is famous for fresh herbs.", cefrLevel: "B1", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 77000),
    Vocab(id: "f10", word: "Delicious", partOfSpeech: "Adj", ipa: "/dɪˈlɪʃ.əs/", meaningVi: "Ngon miệng", exampleSentence: "This Pho bowl is absolutely delicious.", cefrLevel: "A1", topic: "Ẩm thực", createdAt: DateTime.now().millisecondsSinceEpoch - 76000),

    // 4. Mua sắm (5 thêm)
    Vocab(id: "s6", word: "Counterfeit", partOfSpeech: "Adj", ipa: "/ˈkaʊn.t̬ɚ.fɪt/", meaningVi: "Hàng giả", exampleSentence: "Selling counterfeit goods is illegal.", cefrLevel: "C1", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 75000),
    Vocab(id: "s7", word: "Extravagant", partOfSpeech: "Adj", ipa: "/ɪkˈstræv.ə.ɡənt/", meaningVi: "Phung phí, xa hoa", exampleSentence: "He bought an extravagant gift for his wife.", cefrLevel: "C1", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 74000),
    Vocab(id: "s8", word: "Retail", partOfSpeech: "Noun", ipa: "/ˈriː.teɪl/", meaningVi: "Bán lẻ", exampleSentence: "The retail price is higher than wholesale.", cefrLevel: "B2", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 73000),
    Vocab(id: "s9", word: "Affordable", partOfSpeech: "Adj", ipa: "/əˈfɔːr.də.bəl/", meaningVi: "Giá cả phải chăng", exampleSentence: "We need more affordable housing.", cefrLevel: "B1", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 72000),
    Vocab(id: "s10", word: "Cart", partOfSpeech: "Noun", ipa: "/kɑːrt/", meaningVi: "Giỏ hàng", exampleSentence: "I added three items to my shopping cart.", cefrLevel: "A1", topic: "Mua sắm", createdAt: DateTime.now().millisecondsSinceEpoch - 71000),

    // 5. Tài chính & Ngân hàng (5 thêm)
    Vocab(id: "fi6", word: "Lucrative", partOfSpeech: "Adj", ipa: "/ˈluː.krə.t̬ɪv/", meaningVi: "Sinh lời, béo bở", exampleSentence: "She has a highly lucrative career in IT.", cefrLevel: "C2", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 70000),
    Vocab(id: "fi7", word: "Deficit", partOfSpeech: "Noun", ipa: "/ˈdef.ə.sɪt/", meaningVi: "Sự thâm hụt", exampleSentence: "The government needs to reduce the budget deficit.", cefrLevel: "C1", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 69000),
    Vocab(id: "fi8", word: "Bankruptcy", partOfSpeech: "Noun", ipa: "/ˈbæŋ.krəpt.si/", meaningVi: "Phá sản", exampleSentence: "The company was forced to declare bankruptcy.", cefrLevel: "C1", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 68000),
    Vocab(id: "fi9", word: "Asset", partOfSpeech: "Noun", ipa: "/ˈæs.et/", meaningVi: "Tài sản", exampleSentence: "Knowledge is your most valuable asset.", cefrLevel: "C1", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 67000),
    Vocab(id: "fi10", word: "Interest", partOfSpeech: "Noun", ipa: "/ˈɪn.trɪst/", meaningVi: "Lãi suất", exampleSentence: "The bank offers a high interest rate.", cefrLevel: "A2", topic: "Tài chính & Ngân hàng", createdAt: DateTime.now().millisecondsSinceEpoch - 66000),

    // 6. Công nghệ & Đổi mới (5 thêm)
    Vocab(id: "te6", word: "Cutting-edge", partOfSpeech: "Adj", ipa: "/ˌkʌt̬.ɪŋˈedʒ/", meaningVi: "Tối tân, hiện đại nhất", exampleSentence: "Their facility utilizes cutting-edge equipment.", cefrLevel: "C1", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 65000),
    Vocab(id: "te7", word: "Glitch", partOfSpeech: "Noun", ipa: "/ɡlɪtʃ/", meaningVi: "Lỗi kỹ thuật nhỏ", exampleSentence: "A computer glitch delayed the flights.", cefrLevel: "C1", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 64000),
    Vocab(id: "te8", word: "Virtual", partOfSpeech: "Adj", ipa: "/ˈvɝː.tʃu.əl/", meaningVi: "Ảo", exampleSentence: "Virtual reality is becoming popular in gaming.", cefrLevel: "B2", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 63000),
    Vocab(id: "te9", word: "Outdated", partOfSpeech: "Adj", ipa: "/ˌaʊtˈdeɪ.t̬ɪd/", meaningVi: "Lỗi thời", exampleSentence: "This software uses an outdated architecture.", cefrLevel: "B2", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 62000),
    Vocab(id: "te10", word: "Database", partOfSpeech: "Noun", ipa: "/ˈdeɪ.t̬ə.beɪs/", meaningVi: "Cơ sở dữ liệu", exampleSentence: "The information is stored in a secure database.", cefrLevel: "B1", topic: "Công nghệ & Đổi mới", createdAt: DateTime.now().millisecondsSinceEpoch - 61000),

    // 7. Giao thông (5 thêm)
    Vocab(id: "tr6", word: "Emission", partOfSpeech: "Noun", ipa: "/iˈmɪʃ.ən/", meaningVi: "Khí thải", exampleSentence: "We must reduce carbon emissions from cars.", cefrLevel: "C1", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 60000),
    Vocab(id: "tr7", word: "Overtake", partOfSpeech: "Verb", ipa: "/ˌoʊ.vɚˈteɪk/", meaningVi: "Vượt qua", exampleSentence: "It is dangerous to overtake on a bend.", cefrLevel: "B2", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 59000),
    Vocab(id: "tr8", word: "Navigate", partOfSpeech: "Verb", ipa: "/ˈnæv.ə.ɡeɪt/", meaningVi: "Định vị", exampleSentence: "We used GPS to navigate through the forest.", cefrLevel: "B2", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 58000),
    Vocab(id: "tr9", word: "Vehicle", partOfSpeech: "Noun", ipa: "/ˈviː.ə.kəl/", meaningVi: "Phương tiện", exampleSentence: "Electric vehicles are better for the environment.", cefrLevel: "B1", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 57000),
    Vocab(id: "tr10", word: "Fare", partOfSpeech: "Noun", ipa: "/fer/", meaningVi: "Tiền xe, Giá vé", exampleSentence: "Train fares are going up again this year.", cefrLevel: "B1", topic: "Giao thông", createdAt: DateTime.now().millisecondsSinceEpoch - 56000),

    // 8. Giáo dục (5 thêm)
    Vocab(id: "ed6", word: "Pedagogy", partOfSpeech: "Noun", ipa: "/ˈped.ə.ɡɑː.dʒi/", meaningVi: "Sư phạm", exampleSentence: "He is studying modern changes in pedagogy.", cefrLevel: "C2", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 55000),
    Vocab(id: "ed7", word: "Comprehend", partOfSpeech: "Verb", ipa: "/ˌkɑːm.prəˈhend/", meaningVi: "Lĩnh hội, hiểu", exampleSentence: "He failed to comprehend the teacher's rules.", cefrLevel: "C1", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 54000),
    Vocab(id: "ed8", word: "Plagiarism", partOfSpeech: "Noun", ipa: "/ˈpleɪ.dʒɚ.ɪ.zəm/", meaningVi: "Đạo văn", exampleSentence: "Plagiarism is strictly forbidden in academia.", cefrLevel: "C1", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 53000),
    Vocab(id: "ed9", word: "Illiterate", partOfSpeech: "Adj", ipa: "/ɪˈlɪt̬.ɚ.ət/", meaningVi: "Mù chữ", exampleSentence: "A large percentage of the population is illiterate.", cefrLevel: "C1", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 52000),
    Vocab(id: "ed10", word: "Graduation", partOfSpeech: "Noun", ipa: "/ˌɡrædʒ.uˈeɪ.ʃən/", meaningVi: "Tốt nghiệp", exampleSentence: "Her family came to attend the graduation.", cefrLevel: "B1", topic: "Giáo dục", createdAt: DateTime.now().millisecondsSinceEpoch - 51000),

    // 9. Gia đình (5 thêm)
    Vocab(id: "fa6", word: "Offspring", partOfSpeech: "Noun", ipa: "/ˈɔːf.sprɪŋ/", meaningVi: "Con cháu, hậu duệ", exampleSentence: "The traits are transmitted to their offspring.", cefrLevel: "C1", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 50000),
    Vocab(id: "fa7", word: "Nurture", partOfSpeech: "Verb", ipa: "/ˈnɝː.tʃɚ/", meaningVi: "Vun đắp", exampleSentence: "Parents should nurture their children's talents.", cefrLevel: "C1", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 49000),
    Vocab(id: "fa8", word: "Guardian", partOfSpeech: "Noun", ipa: "/ˈɡɑːr.di.ən/", meaningVi: "Người giám hộ", exampleSentence: "A signature from a legal guardian is required.", cefrLevel: "B2", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 48000),
    Vocab(id: "fa9", word: "Inherit", partOfSpeech: "Verb", ipa: "/ɪnˈher.ɪt/", meaningVi: "Thừa kế", exampleSentence: "She inherited a fortune from her grandfather.", cefrLevel: "B2", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 47000),
    Vocab(id: "fa10", word: "Divorce", partOfSpeech: "Noun", ipa: "/dɪˈvɔːrs/", meaningVi: "Sự ly hôn", exampleSentence: "The divorce rate is generally increasing today.", cefrLevel: "B1", topic: "Gia đình", createdAt: DateTime.now().millisecondsSinceEpoch - 46000),

    // 10. Thể thao & Giải trí (5 thêm)
    Vocab(id: "sp6", word: "Gymnastics", partOfSpeech: "Noun", ipa: "/dʒɪmˈnæs.tɪks/", meaningVi: "Thể dục dụng cụ", exampleSentence: "She won a gold medal in gymnastics.", cefrLevel: "B2", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 45000),
    Vocab(id: "sp7", word: "Tackle", partOfSpeech: "Verb", ipa: "/ˈtæk.əl/", meaningVi: "Cản phá", exampleSentence: "The defender made a brilliant tackle.", cefrLevel: "B2", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 44000),
    Vocab(id: "sp8", word: "Spectator", partOfSpeech: "Noun", ipa: "/spekˈteɪ.t̬ɚ/", meaningVi: "Khán giả (tại sân)", exampleSentence: "The cheering spectators made the match loud.", cefrLevel: "B2", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 43000),
    Vocab(id: "sp9", word: "Defeat", partOfSpeech: "Noun", ipa: "/dɪˈfiːt/", meaningVi: "Đánh bại/Thất bại", exampleSentence: "Arsenal suffered a heavy defeat.", cefrLevel: "B1", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 42000),
    Vocab(id: "sp10", word: "Stadium", partOfSpeech: "Noun", ipa: "/ˈsteɪ.di.əm/", meaningVi: "Sân vận động", exampleSentence: "The huge stadium holds up to 80,000 people.", cefrLevel: "A2", topic: "Thể thao & Giải trí", createdAt: DateTime.now().millisecondsSinceEpoch - 41000),
  ];
  
  static final StreamController<List<Vocab>> _controller = StreamController<List<Vocab>>.broadcast()..add(_vocabs);

  Stream<List<Vocab>> searchVocabularies(String userId, String query) {
    // Sắp xếp mặc định: từ mới thêm sẽ hiển thị trên cùng
    _vocabs.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    Future.microtask(() => _controller.add(_vocabs));
    
    return _controller.stream.map((list) {
      if (query.isEmpty) return list;
      return list.where((v) => 
        v.word.toLowerCase().contains(query.toLowerCase()) ||
        v.meaningVi.toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

  // Tự điển Mini AI cho Bản Demo
  static final Map<String, Map<String, String>> _mockAIDb = {
    "apple": {"pos": "Noun", "ipa": "/ˈæp.əl/", "vi": "Quả táo (AI Phân tích)", "ex": "I eat an apple every morning to stay healthy.", "level": "A1", "topic": "Ẩm thực"},
    "book": {"pos": "Noun", "ipa": "/bʊk/", "vi": "Quyển sách", "ex": "I am reading a very interesting book about history.", "level": "A1", "topic": "Giáo dục"},
    "car": {"pos": "Noun", "ipa": "/kɑːr/", "vi": "Xe hơi", "ex": "He just bought a brand new electric car.", "level": "A1", "topic": "Giao thông"},
    "beautiful": {"pos": "Adj", "ipa": "/ˈbjuː.t̬ə.fəl/", "vi": "Xinh đẹp, tuyệt vời", "ex": "She is a beautiful and smart woman.", "level": "A1", "topic": "Gia đình"},
    "run": {"pos": "Verb", "ipa": "/rʌn/", "vi": "Chạy, điều hành", "ex": "I run 5 kilometers every day to improve my stamina.", "level": "A1", "topic": "Thể thao & Giải trí"},
    "computer": {"pos": "Noun", "ipa": "/kəmˈpjuː.t̬ɚ/", "vi": "Máy vi tính", "ex": "I use my computer for programming and gaming.", "level": "A2", "topic": "Công nghệ & Đổi mới"},
    "money": {"pos": "Noun", "ipa": "/ˈmʌn.i/", "vi": "Tiền bạc", "ex": "Money cannot buy everything in life.", "level": "A2", "topic": "Tài chính & Ngân hàng"},
    "travel": {"pos": "Verb", "ipa": "/ˈtræv.əl/", "vi": "Đi du lịch", "ex": "We love to travel around the world during summer.", "level": "A2", "topic": "Du lịch & Khám phá"},
    "health": {"pos": "Noun", "ipa": "/helθ/", "vi": "Sức khoẻ", "ex": "Health is the most important wealth one can have.", "level": "A2", "topic": "Sức khoẻ & Y tế"},
    "buy": {"pos": "Verb", "ipa": "/baɪ/", "vi": "Mua sắm", "ex": "I want to buy some new clothes today at the mall.", "level": "A1", "topic": "Mua sắm"},
  };

  Future<void> processAndSaveVocab(String userId, String word, {String modelName = 'llama3'}) async {
    // Giả lập Loading AI
    await Future.delayed(const Duration(seconds: 2));
    
    final w = word.toLowerCase().trim();
    final mockData = _mockAIDb[w];
    
    // Nếu không có trong Mock DB, dùng rule Regex cơ bản giả lập AI fallback
    final pos = mockData != null ? mockData["pos"]! : (w.endsWith("tion") || w.endsWith("ment") ? "Noun" : (w.endsWith("ly") ? "Adverb" : "Noun/Verb"));
    final ipa = mockData != null ? mockData["ipa"]! : "/${w}/";
    final meaning = mockData != null ? mockData["vi"]! : "Thuật ngữ chuyên ngành '${word}'";
    final ex = mockData != null ? mockData["ex"]! : "The context of '${word}' implies a significant role in modern applications.";
    final lvl = mockData != null ? mockData["level"]! : (w.length > 8 ? "C1" : (w.length > 5 ? "B2" : "B1"));
    final tpc = mockData != null ? mockData["topic"]! : "Khác";

    final newVocab = Vocab(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      word: word,
      partOfSpeech: pos,
      ipa: ipa,
      meaningVi: meaning,
      exampleSentence: ex,
      cefrLevel: lvl,
      topic: tpc,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );
    
    _vocabs.insert(0, newVocab);
    _controller.add(_vocabs);
  }

  void deleteVocab(String id) {
    _vocabs.removeWhere((v) => v.id == id);
    _controller.add(_vocabs);
  }

  void clearAllVocabs() {
    _vocabs.clear();
    _controller.add(_vocabs);
  }

  void editVocab(String id, String newWord, String newMeaning, String newExample) {
    int idx = _vocabs.indexWhere((v) => v.id == id);
    if (idx != -1) {
      final old = _vocabs[idx];
      _vocabs[idx] = Vocab(
        id: old.id,
        word: newWord,
        ipa: old.ipa,
        partOfSpeech: old.partOfSpeech,
        meaningVi: newMeaning,
        exampleSentence: newExample,
        cefrLevel: old.cefrLevel,
        topic: old.topic,
        createdAt: old.createdAt,
      );
      _controller.add(_vocabs);
    }
  }

  // Tự động phân tích Dữ liệu vẽ biểu đồ PieChart
  Future<Map<String, int>> getWordTypeStats(String userId) async {
    Map<String, int> stats = {};
    for (var v in _vocabs) {
      stats[v.partOfSpeech] = (stats[v.partOfSpeech] ?? 0) + 1;
    }
    return stats;
  }

  // Tự động phân tích Dữ liệu vẽ biểu đồ BarChart
  Future<Map<String, int>> getCefrStats(String userId) async {
    Map<String, int> stats = {"A1":0, "A2":0, "B1":0, "B2":0, "C1":0, "C2":0};
    for (var v in _vocabs) {
      if (stats.containsKey(v.cefrLevel)) {
        stats[v.cefrLevel] = stats[v.cefrLevel]! + 1;
      }
    }
    return stats;
  }
}
