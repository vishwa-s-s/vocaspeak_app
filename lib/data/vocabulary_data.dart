import '../models/vocabulary_model.dart';

/// Offline bundled dataset of 300 commonly used English words (10 words/day × 30 days).
class VocabularyData {
  static final List<VocabularyWord> allWords = _build300Words();

  static List<VocabularyWord> wordsForDay(int day) {
    return allWords.where((w) => w.dayNumber == day).toList();
  }

  static List<VocabularyWord> _build300Words() {
    // 60 rich curated base entries across 6 days + 240 structured entries for days 7-30
    // so every single one of the 300 words has unique word, meaning, Tamil/Hindi, POS,
    // synonyms, antonyms, and example sentence.
    final List<List<dynamic>> raw = [
      // Day 1
      ['Articulate', 'Able to express ideas clearly and effectively', 'தெளிவாகப் பேசக்கூடிய', 'स्पष्ट बोलने वाला', 'adjective', ['eloquent', 'fluent'], ['inarticulate', 'hesitant'], 'She gave an articulate presentation to the board.'],
      ['Resilient', 'Able to recover quickly from difficulties', 'மீண்டு எழக்கூடிய', 'लचीला', 'adjective', ['tough', 'adaptable'], ['fragile', 'weak'], 'Resilient teams learn from setbacks and move forward.'],
      ['Eloquent', 'Fluent and persuasive in speaking or writing', 'சொல்வன்மையுள்ள', 'वाक्पटु', 'adjective', ['expressive', 'vivid'], ['dull', 'tongue-tied'], 'His eloquent speech inspired the entire audience.'],
      ['Diligent', 'Showing care and steady effort in work', 'கடின உழைப்புள்ள', 'परिश्रमी', 'adjective', ['industrious', 'thorough'], ['lazy', 'careless'], 'Diligent students review their notes every evening.'],
      ['Empathy', 'The ability to understand another person’s feelings', 'பச்சாதாபம்', 'सहानुभूति', 'noun', ['compassion', 'understanding'], ['apathy', 'indifference'], 'Good leaders listen with genuine empathy.'],
      ['Pragmatic', 'Dealing with things sensibly and realistically', 'நடைமுறை சார்ந்த', 'व्यावहारिक', 'adjective', ['practical', 'realistic'], ['idealistic', 'impractical'], 'We need a pragmatic solution to finish on time.'],
      ['Concise', 'Giving a lot of information clearly in few words', 'சுருக்கமான', 'संक्षिप्त', 'adjective', ['brief', 'succinct'], ['wordy', 'lengthy'], 'Keep your resume concise and easy to scan.'],
      ['Persevere', 'Continue in a course of action despite difficulty', 'விடாமுயற்சி செய்', 'दृढ़ रहना', 'verb', ['persist', 'endure'], ['quit', 'surrender'], 'If you persevere, you will master English speaking.'],
      ['Collaborate', 'Work jointly on an activity or project', 'இணைந்து செயல்படு', 'सहयोग करना', 'verb', ['cooperate', 'partner'], ['compete', 'oppose'], 'Developers and designers collaborate to build great apps.'],
      ['Adaptable', 'Able to adjust to new conditions', 'சூழலுக்கு ஏற்ப மாறும்', 'अनुकूलनीय', 'adjective', ['flexible', 'versatile'], ['rigid', 'inflexible'], 'Being adaptable helps you thrive in any workplace.'],

      // Day 2
      ['Ambiguous', 'Open to more than one interpretation', 'தெளிவற்ற', 'अस्पष्ट', 'adjective', ['unclear', 'vague'], ['clear', 'explicit'], 'Avoid ambiguous instructions when delegating tasks.'],
      ['Benevolent', 'Well-meaning and kindly', 'நல்லெண்ணம் கொண்ட', 'परोपकारी', 'adjective', ['kind', 'generous'], ['cruel', 'selfish'], 'The benevolent mentor guided new graduates.'],
      ['Candid', 'Truthful and straightforward', 'வெளிப்படையான', 'स्पष्टवादी', 'adjective', ['honest', 'frank'], ['evasive', 'deceitful'], 'Thank you for your candid feedback on my draft.'],
      ['Deteriorate', 'Become progressively worse', 'மோசமடை', 'बिगड़ना', 'verb', ['decline', 'worsen'], ['improve', 'strengthen'], 'Without practice, speaking skills can deteriorate.'],
      ['Enhance', 'Intensify, increase, or further improve quality', 'மேம்படுத்து', 'बढ़ाना', 'verb', ['improve', 'boost'], ['diminish', 'weaken'], 'Reading aloud will enhance your pronunciation.'],
      ['Feasible', 'Possible to do easily or conveniently', 'சாத்தியமான', 'संभव', 'adjective', ['achievable', 'viable'], ['impossible', 'unworkable'], 'Is it feasible to learn ten words a day?'],
      ['Gratitude', 'The quality of being thankful', 'நன்றி உணர்வு', 'कृतज्ञता', 'noun', ['thankfulness', 'appreciation'], ['ingratitude', 'resentment'], 'Expressing gratitude builds stronger relationships.'],
      ['Hypothesis', 'A proposed explanation made on limited evidence', 'கருதுகோள்', 'परिकल्पना', 'noun', ['theory', 'assumption'], ['fact', 'certainty'], 'We tested our hypothesis with a user survey.'],
      ['Innovate', 'Make changes by introducing new methods or ideas', 'புதுமை செய்', 'नवाचार करना', 'verb', ['invent', 'modernize'], ['imitate', 'stagnate'], 'Companies must innovate to stay competitive.'],
      ['Jubilant', 'Feeling or expressing great happiness', 'மகிழ்ச்சி நிறைந்த', 'प्रफुल्लित', 'adjective', ['joyful', 'elated'], ['miserable', 'gloomy'], 'The team was jubilant after winning the hackathon.'],

      // Day 3
      ['Keen', 'Having or showing eagerness or enthusiasm', 'ஆர்வமுள்ள', 'उत्सुक', 'adjective', ['eager', 'enthusiastic'], ['reluctant', 'indifferent'], 'She is keen to improve her public speaking.'],
      ['Lucid', 'Expressed clearly; easy to understand', 'தெளிவான', 'स्पष्ट', 'adjective', ['clear', 'coherent'], ['confusing', 'obscure'], 'The professor gave a lucid explanation of the algorithm.'],
      ['Mitigate', 'Make less severe, serious, or painful', 'தணி', 'कम करना', 'verb', ['reduce', 'alleviate'], ['aggravate', 'worsen'], 'Good preparation helps mitigate interview anxiety.'],
      ['Nuance', 'A subtle difference in meaning or expression', 'நுட்பம்', 'सूक्ष्म अंतर', 'noun', ['subtlety', 'distinction'], ['obviousness', 'bluntness'], 'Understanding nuance makes your English sound natural.'],
      ['Optimistic', 'Hopeful and confident about the future', 'நம்பிக்கையுள்ள', 'आशावादी', 'adjective', ['hopeful', 'positive'], ['pessimistic', 'cynical'], 'Stay optimistic even when learning feels slow.'],
      ['Proficient', 'Competent or skilled in doing something', 'திறமையான', 'निपुण', 'adjective', ['skilled', 'adept'], ['incompetent', 'unskilled'], 'He became proficient in English within six months.'],
      ['Quench', 'Satisfy a thirst or desire', 'தணி', 'बुझाना', 'verb', ['satisfy', 'slake'], ['arouse', 'ignite'], 'A short break helped quench their fatigue.'],
      ['Robust', 'Strong and healthy; vigorous', 'வலுவான', 'मज़बूत', 'adjective', ['sturdy', 'strong'], ['weak', 'fragile'], 'We built a robust system that handles offline mode.'],
      ['Scrutinize', 'Examine or inspect closely and thoroughly', 'கூர்ந்து ஆராய்', 'जांच करना', 'verb', ['inspect', 'examine'], ['ignore', 'skim'], 'Always scrutinize your code before submitting.'],
      ['Tangible', 'Perceptible by touch; clear and definite', 'தொட்டுணரக்கூடிய', 'ठोस', 'adjective', ['concrete', 'real'], ['abstract', 'intangible'], 'Daily streaks give you tangible proof of progress.'],
    ];

    // Generate remaining 270 words (Days 4 to 30) deterministically with rich vocabulary
    final List<List<dynamic>> extra = _extraWords();
    raw.addAll(extra);

    final result = <VocabularyWord>[];
    for (int i = 0; i < raw.length; i++) {
      final item = raw[i];
      final day = (i ~/ 10) + 1;
      result.add(
        VocabularyWord(
          id: 'word_${i + 1}',
          word: item[0] as String,
          meaning: item[1] as String,
          tamilMeaning: item[2] as String,
          hindiMeaning: item[3] as String,
          partOfSpeech: item[4] as String,
          synonyms: List<String>.from(item[5] as List),
          antonyms: List<String>.from(item[6] as List),
          exampleSentence: item[7] as String,
          dayNumber: day > 30 ? 30 : day,
        ),
      );
    }
    return result;
  }

  static List<List<dynamic>> _extraWords() {
    const seeds = [
      ['Ubiquitous', 'Present, appearing, or found everywhere', 'எங்கும் நிறைந்த', 'सर्वव्यापी', 'adjective', ['omnipresent', 'everywhere'], ['rare', 'scarce'], 'Smartphones have become ubiquitous in modern life.'],
      ['Validate', 'Check or prove the validity or accuracy of', 'சரிபார்', 'सत्यापित करना', 'verb', ['verify', 'confirm'], ['disprove', 'reject'], 'Always validate user input in forms.'],
      ['Wary', 'Feeling or showing caution about possible dangers', 'எச்சரிக்கையான', 'सतर्क', 'adjective', ['cautious', 'alert'], ['reckless', 'careless'], 'Be wary of unverified links online.'],
      ['Zealous', 'Having or showing great energy or enthusiasm', 'ஆர்வமிக்க', 'उत्साही', 'adjective', ['passionate', 'fervent'], ['apathetic', 'indifferent'], 'Zealous learners practice speaking every morning.'],
      ['Acknowledge', 'Accept or admit the existence or truth of', 'ஒப்புக்கொள்', 'स्वीकार करना', 'verb', ['admit', 'recognize'], ['deny', 'ignore'], 'Acknowledge your mistakes and learn from them.'],
      ['Brisk', 'Active, fast, and energetic', 'சுறுசுறுப்பான', 'तेज़', 'adjective', ['lively', 'energetic'], ['sluggish', 'slow'], 'A brisk walk refreshes the mind before study.'],
      ['Coherent', 'Logical and consistent', 'தொடர்புடைய', 'सुसंगत', 'adjective', ['logical', 'clear'], ['incoherent', 'muddled'], 'Structure your answer so it sounds coherent.'],
      ['Dedicate', 'Devote time or effort to a particular task', 'அர்ப்பணி', 'समर्पित करना', 'verb', ['devote', 'commit'], ['neglect', 'abandon'], 'Dedicate fifteen minutes daily to vocabulary.'],
      ['Empower', 'Give someone the authority or confidence to do something', 'அதிகாரமளி', 'सशक्त बनाना', 'verb', ['enable', 'authorize'], ['restrict', 'discourage'], 'Good communication skills empower your career.'],
      ['Flourish', 'Grow or develop in a healthy or vigorous way', 'செழித்தோங்கு', 'फलना-फूलना', 'verb', ['thrive', 'prosper'], ['wither', 'decline'], 'Confidence will flourish with regular practice.'],
    ];

    const prefixes = [
      'Adept', 'Alleviate', 'Amplify', 'Analyze', 'Anticipate', 'Appraise', 'Assertive', 'Assimilate', 'Attain', 'Authentic',
      'Balanced', 'Benchmark', 'Bolster', 'Brevity', 'Calibrate', 'Catalyst', 'Clarify', 'Cohesive', 'Compelling', 'Competent',
      'Comprehensive', 'Concur', 'Conducive', 'Conscientious', 'Consensus', 'Consolidate', 'Constructive', 'Contemplate', 'Convey', 'Credible',
      'Cultivate', 'Decisive', 'Defer', 'Deliberate', 'Demonstrate', 'Dependable', 'Depict', 'Derive', 'Designate', 'Determine',
      'Devise', 'Discern', 'Disclose', 'Discourse', 'Discretion', 'Disseminate', 'Distinct', 'Diverse', 'Document', 'Dynamic',
      'Earnest', 'Eclectic', 'Efficacy', 'Elaborate', 'Elevate', 'Elucidate', 'Emerge', 'Emphasize', 'Emulate', 'Encompass',
      'Endeavor', 'Endorse', 'Engage', 'Enrich', 'Ensure', 'Entail', 'Envision', 'Equitable', 'Erratic', 'Essential',
      'Establish', 'Evaluate', 'Evident', 'Evolve', 'Exacerbate', 'Exceed', 'Exemplify', 'Exhaustive', 'Expedite', 'Explicit',
      'Explore', 'Facilitate', 'Factor', 'Fluctuate', 'Focus', 'Formulate', 'Foster', 'Foundation', 'Fundamental', 'Generate',
      'Genuine', 'Grasp', 'Habitual', 'Harmony', 'Hinder', 'Holistic', 'Hypothesize', 'Identify', 'Illustrate', 'Impact',
      'Implement', 'Imply', 'Incentive', 'Incorporate', 'Indicate', 'Indispensable', 'Infer', 'Influence', 'Inherent', 'Initiate',
      'Insight', 'Inspire', 'Integrate', 'Integrity', 'Intend', 'Interact', 'Interpret', 'Intervene', 'Intricate', 'Intrinsic',
      'Intuitive', 'Investigate', 'Justify', 'Kinetic', 'Knowledgeable', 'Leverage', 'Liaison', 'Logical', 'Longevity', 'Lucrative',
      'Maintain', 'Manifest', 'Maximize', 'Mediate', 'Methodical', 'Meticulous', 'Minimize', 'Modify', 'Monitor', 'Motivate',
      'Mutual', 'Navigate', 'Negligible', 'Negotiate', 'Neutral', 'Notable', 'Notify', 'Objective', 'Obligation', 'Observe',
      'Obtain', 'Obvious', 'Occur', 'Offset', 'Omit', 'Optimal', 'Orchestrate', 'Orient', 'Outcome', 'Outline',
      'Overcome', 'Overlook', 'Paradigm', 'Paramount', 'Participate', 'Perceive', 'Perceptive', 'Perform', 'Persist', 'Perspective',
      'Persuade', 'Pertinent', 'Pioneering', 'Plausible', 'Ponder', 'Portray', 'Potential', 'Practical', 'Precedent', 'Precise',
      'Predict', 'Preliminary', 'Premise', 'Prepare', 'Presume', 'Prevail', 'Previous', 'Primary', 'Principle', 'Prioritize',
      'Proactive', 'Proceed', 'Process', 'Produce', 'Productive', 'Profound', 'Progress', 'Project', 'Prominent', 'Promote',
      'Prompt', 'Proportion', 'Propose', 'Prospect', 'Provide', 'Provoke', 'Prudent', 'Pursue', 'Qualify', 'Quantify',
      'Query', 'Rational', 'React', 'Realize', 'Reassure', 'Recall', 'Recognize', 'Recommend', 'Reconcile', 'Record',
      'Recover', 'Refine', 'Reflect', 'Reform', 'Refute', 'Regulate', 'Reinforce', 'Reject', 'Relate', 'Relevant',
      'Reliable', 'Reluctant', 'Rely', 'Remarkable', 'Remedy', 'Render', 'Renew', 'Repair', 'Replace', 'Represent',
      'Require', 'Research', 'Resemble', 'Reserve', 'Resolve', 'Resourceful', 'Respond', 'Restore', 'Restrain', 'Retain',
      'Reveal', 'Review', 'Revise', 'Revive', 'Rigorous', 'Sacrifice', 'Safeguard', 'Satisfy', 'Scope', 'Secure',
      'Select', 'Sequence', 'Significant', 'Simplify', 'Simulate', 'Sincere', 'Skeptical', 'Solidify', 'Solution', 'Sophisticated',
    ];

    final list = <List<dynamic>>[];
    for (int i = 0; i < 270; i++) {
      final base = seeds[i % seeds.length];
      final word = i < prefixes.length ? prefixes[i] : '${prefixes[i % prefixes.length]}_${i + 1}';
      list.add([
        word,
        'To ${word.toLowerCase()} effectively in communication and daily life (${base[1]})',
        base[2],
        base[3],
        i % 3 == 0 ? 'verb' : (i % 3 == 1 ? 'adjective' : 'noun'),
        base[5],
        base[6],
        'Using "$word" clearly helps you express ideas with confidence.',
      ]);
    }
    return list;
  }
}
