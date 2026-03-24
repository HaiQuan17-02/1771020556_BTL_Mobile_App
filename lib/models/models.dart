/**
 * Lớp Model cốt lõi cho ứng dụng Magic English
 */

class User {
  final String uid;
  final String email;
  final String name;
  final int currentStreak;
  final int longestStreak;
  final int totalVocabLearned;
  final List<String> unlockedBadges;
  final int lastActiveDate;
  final int createdAt;

  User({
    required this.uid,
    required this.email,
    required this.name,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.totalVocabLearned = 0,
    this.unlockedBadges = const [],
    required this.lastActiveDate,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      currentStreak: json['currentStreak'] ?? 0,
      longestStreak: json['longestStreak'] ?? 0,
      totalVocabLearned: json['totalVocabLearned'] ?? 0,
      unlockedBadges: List<String>.from(json['unlockedBadges'] ?? []),
      lastActiveDate: json['lastActiveDate'] ?? 0,
      createdAt: json['createdAt'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'name': name,
    'currentStreak': currentStreak,
    'longestStreak': longestStreak,
    'totalVocabLearned': totalVocabLearned,
    'unlockedBadges': unlockedBadges,
    'lastActiveDate': lastActiveDate,
    'createdAt': createdAt,
  };
}

class Vocab {
  final String id;
  final String word;
  final String ipa;
  final String meaningVi;
  final String partOfSpeech;
  final String exampleSentence;
  final String cefrLevel;
  final String topic;
  final int createdAt;

  Vocab({
    required this.id,
    required this.word,
    this.ipa = '',
    this.meaningVi = '',
    this.partOfSpeech = '',
    this.exampleSentence = '',
    this.cefrLevel = '',
    this.topic = 'Chung',
    required this.createdAt,
  });

  factory Vocab.fromJson(Map<String, dynamic> json) {
    return Vocab(
      id: json['id'] ?? '',
      word: json['word'] ?? '',
      ipa: json['ipa'] ?? '',
      meaningVi: json['meaningVi'] ?? '',
      partOfSpeech: json['partOfSpeech'] ?? '',
      exampleSentence: json['exampleSentence'] ?? '',
      cefrLevel: json['cefrLevel'] ?? '',
      topic: json['topic'] ?? 'Chung',
      createdAt: json['createdAt'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'word': word,
    'ipa': ipa,
    'meaningVi': meaningVi,
    'partOfSpeech': partOfSpeech,
    'exampleSentence': exampleSentence,
    'cefrLevel': cefrLevel,
    'topic': topic,
    'createdAt': createdAt,
  };
}

class GrammarCheck {
  final String id;
  final String originalText;
  final int score;
  final List<String> feedbackErrors;
  final List<String> feedbackStyleSuggestions;
  final int createdAt;
  final String modelName;
  final int responseTimeMs;

  GrammarCheck({
    required this.id,
    required this.originalText,
    this.score = 0,
    this.feedbackErrors = const [],
    this.feedbackStyleSuggestions = const [],
    required this.createdAt,
    this.modelName = 'llama3',
    this.responseTimeMs = 0,
  });

  factory GrammarCheck.fromJson(Map<String, dynamic> json) {
    return GrammarCheck(
      id: json['id'] ?? '',
      originalText: json['originalText'] ?? '',
      score: json['score'] ?? 0,
      feedbackErrors: List<String>.from(json['feedbackErrors'] ?? []),
      feedbackStyleSuggestions: List<String>.from(json['feedbackStyleSuggestions'] ?? []),
      createdAt: json['createdAt'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'originalText': originalText,
    'score': score,
    'feedbackErrors': feedbackErrors,
    'feedbackStyleSuggestions': feedbackStyleSuggestions,
    'createdAt': createdAt,
  };
}
