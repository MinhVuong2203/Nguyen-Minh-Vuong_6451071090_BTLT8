class Dictionary {
  final int? id;
  final String word;
  final String meaning;

  Dictionary({
    this.id,
    required this.word,
    required this.meaning,
  });

  factory Dictionary.fromMap(Map<String, dynamic> map) {
    return Dictionary(
      id: map['id'],
      word: map['word'],
      meaning: map['meaning'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'meaning': meaning,
    };
  }

  factory Dictionary.fromJson(Map<String, dynamic> json) {
    return Dictionary(
      word: json['word'],
      meaning: json['meaning'],
    );
  }
}