import 'dart:async';
import '../models/models.dart';

/// BẢN DEMO BTL: Giả lập thuật toán AI chấm điểm chi tiết (Bypass Ollama API)
class GrammarRepository {
  static final List<GrammarCheck> _history = [
    GrammarCheck(
      id: "1", originalText: "I goes to school by bus everydays.", score: 4,
      feedbackErrors: [
        "❌ Sai chia động từ: 'I goes' → Chủ ngữ 'I' là ngôi thứ nhất, phải dùng 'go' (không thêm 's').",
        "❌ Sai chính tả: 'everydays' → Từ đúng là 'every day' (tách rời, không thêm 's').",
      ],
      feedbackStyleSuggestions: ["✅ Câu đúng: I go to school by bus every day."],
      createdAt: DateTime.now().millisecondsSinceEpoch - 86400000 * 3,
      modelName: 'llama3',
      responseTimeMs: 1320,
    ),
    GrammarCheck(
      id: "2", originalText: "She don't like playing football.", score: 5,
      feedbackErrors: [
        "❌ Sai trợ động từ: 'She don't' → Chủ ngữ 'She' là ngôi thứ 3 số ít, phải dùng 'doesn't'.",
      ],
      feedbackStyleSuggestions: ["✅ Câu đúng: She doesn't like playing football."],
      createdAt: DateTime.now().millisecondsSinceEpoch - 86400000 * 2,
      modelName: 'gpt-4o',
      responseTimeMs: 2150,
    ),
    GrammarCheck(
      id: "3", originalText: "The mobile app are running very smooth.", score: 5,
      feedbackErrors: [
        "❌ Sai động từ to-be: 'app are' → 'The mobile app' là danh từ số ít, phải dùng 'is' thay vì 'are'.",
        "❌ Sai loại từ: 'smooth' là tính từ, bổ nghĩa cho động từ 'running' phải dùng trạng từ 'smoothly'.",
      ],
      feedbackStyleSuggestions: ["✅ Câu đúng: The mobile app is running very smoothly."],
      createdAt: DateTime.now().millisecondsSinceEpoch - 86400000,
      modelName: 'gemma2',
      responseTimeMs: 980,
    ),
    GrammarCheck(
      id: "4", originalText: "If I was you, I will buy that laptop.", score: 4,
      feedbackErrors: [
        "❌ Sai câu điều kiện loại 2: 'If I was' → Giả định trái thực tế ở hiện tại phải dùng 'were' cho mọi ngôi.",
        "❌ Sai mệnh đề chính: 'I will buy' → Câu điều kiện loại 2 dùng 'would + V' thay vì 'will + V'.",
      ],
      feedbackStyleSuggestions: ["✅ Câu đúng: If I were you, I would buy that laptop."],
      createdAt: DateTime.now().millisecondsSinceEpoch - 10000,
      modelName: 'mistral',
      responseTimeMs: 1540,
    ),
  ];
  
  static final StreamController<List<GrammarCheck>> _controller = StreamController<List<GrammarCheck>>.broadcast()..add(_history);

  Stream<List<GrammarCheck>> getGrammarHistory(String userId) {
    Future.microtask(() => _controller.add(_history));
    return _controller.stream;
  }

  void clearAllGrammarChecks() {
    _history.clear();
    _controller.add(_history);
  }

  void deleteGrammarCheck(String id) {
    _history.removeWhere((item) => item.id == id);
    _controller.add(_history);
  }

  Future<GrammarCheck> checkGrammar(String userId, String paragraph, {String modelName = 'llama3'}) async {
    final stopwatch = Stopwatch()..start();
    await Future.delayed(const Duration(milliseconds: 1500)); 
    
    int score = 10;
    List<String> errors = [];
    List<String> suggestions = [];

    final text = paragraph.trim();
    final lower = text.toLowerCase();

    // === BỘ LUẬT PHÂN TÍCH NGỮ PHÁP GIẢ LẬP ===

    // 1. Kiểm tra độ dài tối thiểu
    if (text.length < 5) {
      score -= 5;
      errors.add("❌ Câu quá ngắn: Câu văn cần có ít nhất một cụm chủ-vị hoàn chỉnh.");
    }

    // 2. Kiểm tra viết hoa đầu câu
    if (text.isNotEmpty && text[0] != text[0].toUpperCase()) {
      score -= 1;
      errors.add("❌ Thiếu viết hoa: Chữ cái đầu câu phải viết hoa theo quy tắc tiếng Anh.");
    }

    // 3. Kiểm tra dấu kết thúc câu
    if (!text.endsWith('.') && !text.endsWith('!') && !text.endsWith('?')) {
      score -= 1;
      errors.add("❌ Thiếu dấu câu: Cuối câu phải có dấu chấm (.), chấm hỏi (?), hoặc chấm than (!).");
    }

    // 4. Kiểm tra lỗi ngữ pháp phổ biến
    if (lower.contains("i goes")) {
      score -= 2;
      errors.add("❌ Sai chia động từ: 'I goes' → Chủ ngữ 'I' dùng 'go' (không thêm 's/es').");
      suggestions.add("✅ Sửa thành: I go...");
    }
    if (lower.contains("i has ")) {
      score -= 2;
      errors.add("❌ Sai chia động từ: 'I has' → Chủ ngữ 'I' dùng 'have' thay vì 'has'.");
      suggestions.add("✅ Sửa thành: I have...");
    }
    if (lower.contains("she don") || lower.contains("he don't") || lower.contains("it don't")) {
      score -= 2;
      errors.add("❌ Sai trợ động từ: Ngôi thứ 3 số ít (He/She/It) phải dùng 'doesn't' thay vì 'don't'.");
      suggestions.add("✅ Sửa: doesn't + V (nguyên thể).");
    }
    if (lower.contains("he have ") || lower.contains("she have ") || lower.contains("it have ")) {
      score -= 2;
      errors.add("❌ Sai chia động từ: Ngôi thứ 3 số ít phải dùng 'has' thay vì 'have'.");
    }
    if (lower.contains("if i was")) {
      score -= 2;
      errors.add("❌ Sai câu điều kiện loại 2: 'If I was' → Giả định trái thực tế phải dùng 'were'.");
      suggestions.add("✅ Sửa: If I were...");
    }
    if (lower.contains("more better") || lower.contains("more faster")) {
      score -= 2;
      errors.add("❌ Sai so sánh kép: Không dùng 'more' + tính từ đã có đuôi '-er'. Chọn một trong hai.");
    }
    if (lower.contains("they is") || lower.contains("we is")) {
      score -= 2;
      errors.add("❌ Sai động từ to-be: Chủ ngữ số nhiều (They/We) phải dùng 'are' thay vì 'is'.");
    }
    if (lower.contains("everydays")) {
      score -= 1;
      errors.add("❌ Sai chính tả: 'everydays' → Từ đúng là 'every day' (tách rời, không thêm 's').");
    }
    if (lower.contains("alot")) {
      score -= 1;
      errors.add("❌ Sai chính tả: 'alot' → Từ đúng là 'a lot' (tách rời).");
    }
    if (lower.contains("their is") || lower.contains("their are")) {
      score -= 2;
      errors.add("❌ Nhầm lẫn đại từ: 'their' là tính từ sở hữu. Bạn có thể muốn dùng 'there is/are'.");
    }
    if (lower.contains("your welcome")) {
      score -= 1;
      errors.add("❌ Nhầm lẫn: 'your welcome' → Phải là 'you're welcome' (you are welcome).");
    }
    if (lower.contains(" are ") && (lower.startsWith("the app") || lower.startsWith("the mobile") || lower.startsWith("the system"))) {
      score -= 2;
      errors.add("❌ Sai số ít/nhiều: Chủ ngữ là danh từ số ít, phải dùng 'is' thay vì 'are'.");
    }

    // Giới hạn điểm từ 0-10
    if (score < 0) score = 0;

    // Nếu không có lỗi nào → Câu hoàn hảo
    if (errors.isEmpty) {
      errors.add("✅ Tuyệt vời! AI không phát hiện lỗi ngữ pháp hay chính tả nào.");
      suggestions.add("💡 Mẹo: Hãy thử viết thêm các câu phức (complex sentences) để nâng trình độ lên CEFR B2+.");
    } else {
      suggestions.add("💡 Gợi ý: Luyện đọc sách tiếng Anh hàng ngày sẽ giúp cấu trúc câu tự nhiên hơn.");
    }

    stopwatch.stop();

    final newCheck = GrammarCheck(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      originalText: paragraph,
      score: score,
      feedbackErrors: errors,
      feedbackStyleSuggestions: suggestions,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      modelName: modelName,
      responseTimeMs: stopwatch.elapsedMilliseconds,
    );

    _history.insert(0, newCheck);
    _controller.add(_history); 
    return newCheck;
  }
}
