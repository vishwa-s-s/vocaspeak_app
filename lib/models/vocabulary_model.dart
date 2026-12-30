class VocabularyWord {
  final String id;
  final String word;
  final String meaning;
  final String tamilMeaning;
  final String hindiMeaning;
  final String partOfSpeech;
  final List<String> synonyms;
  final List<String> antonyms;
  final String exampleSentence;
  final int dayNumber;

  const VocabularyWord({
    required this.id,
    required this.word,
    required this.meaning,
    required this.tamilMeaning,
    required this.hindiMeaning,
    required this.partOfSpeech,
    required this.synonyms,
    required this.antonyms,
    required this.exampleSentence,
    required this.dayNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'meaning': meaning,
      'tamilMeaning': tamilMeaning,
      'hindiMeaning': hindiMeaning,
      'partOfSpeech': partOfSpeech,
      'synonyms': synonyms,
      'antonyms': antonyms,
      'exampleSentence': exampleSentence,
      'dayNumber': dayNumber,
    };
  }

  factory VocabularyWord.fromMap(Map<String, dynamic> map) {
    return VocabularyWord(
      id: map['id'] as String,
      word: map['word'] as String,
      meaning: map['meaning'] as String,
      tamilMeaning: map['tamilMeaning'] as String? ?? '',
      hindiMeaning: map['hindiMeaning'] as String? ?? '',
      partOfSpeech: map['partOfSpeech'] as String? ?? 'noun',
      synonyms: List<String>.from(map['synonyms'] ?? const []),
      antonyms: List<String>.from(map['antonyms'] ?? const []),
      exampleSentence: map['exampleSentence'] as String? ?? '',
      dayNumber: (map['dayNumber'] as num?)?.toInt() ?? 1,
    );
  }
}
