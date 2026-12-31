import '../models/models.dart';

/// Offline question banks for Askora's four interactive activity types.
class LearningActivityService {
  const LearningActivityService();

  static const List<FillBlankItem> fillBlanks = [
    FillBlankItem(
      sentence: 'She ___ to the office by metro every day.',
      answer: 'goes',
      hint: 'Third-person singular present simple form of "go".',
      explanation: 'With "she/he/it" in present simple, add -es to "go" → "goes".',
    ),
    FillBlankItem(
      sentence: 'Please send me the updated document ___ Friday.',
      answer: 'by',
      hint: 'Preposition meaning "not later than".',
      explanation: 'Use "by" to express a deadline.',
    ),
    FillBlankItem(
      sentence: 'We have been practicing English ___ two months.',
      answer: 'for',
      hint: 'Used before a duration of time.',
      explanation: 'Use "for" with durations (two months) and "since" with starting points.',
    ),
    FillBlankItem(
      sentence: 'Could you please ___ that sentence once more?',
      answer: 'repeat',
      hint: 'Verb meaning "say again".',
      explanation: 'After "Could you please", use the base verb "repeat".',
    ),
  ];

  static const List<MultipleChoiceItem> multipleChoice = [
    MultipleChoiceItem(
      question: 'Which sentence is the most polite way to make a request?',
      options: [
        'Give me the report now.',
        'Could you please share the report when you have a moment?',
        'Send report.',
      ],
      correctIndex: 1,
      explanation: '"Could you please..." sounds respectful and professional.',
    ),
    MultipleChoiceItem(
      question: 'What is the synonym of "concise"?',
      options: ['Confusing', 'Brief and clear', 'Very long'],
      correctIndex: 1,
      explanation: '"Concise" means expressing ideas clearly in few words.',
    ),
    MultipleChoiceItem(
      question: 'Choose the correct phrase: "We are looking forward ___ you."',
      options: ['to meet', 'to meeting', 'for meet'],
      correctIndex: 1,
      explanation: 'The preposition "to" in "look forward to" is followed by a gerund (-ing).',
    ),
    MultipleChoiceItem(
      question: 'Which word best completes: "Thank you for your ___ response."',
      options: ['prompt', 'late', 'loud'],
      correctIndex: 0,
      explanation: '"Prompt" means quick and timely.',
    ),
  ];

  static const List<MatchPair> matchPairs = [
    MatchPair(id: 'm1', left: 'On the same page', right: 'In agreement'),
    MatchPair(id: 'm2', left: 'Follow up', right: 'Check on progress later'),
    MatchPair(id: 'm3', left: 'Clarify', right: 'Make something clearer'),
    MatchPair(id: 'm4', left: 'Brief', right: 'Short and to the point'),
  ];

  static const List<SentenceCorrectionItem> sentenceCorrections = [
    SentenceCorrectionItem(
      incorrectSentence: 'He do not like public speaking.',
      correctedSentence: 'He does not like public speaking.',
      explanation: 'Use "does not" with singular third-person subjects like "he".',
    ),
    SentenceCorrectionItem(
      incorrectSentence: 'I am agree with your suggestion.',
      correctedSentence: 'I agree with your suggestion.',
      explanation: '"Agree" is already a verb, so do not add "am" before it.',
    ),
    SentenceCorrectionItem(
      incorrectSentence: 'She returned back home early.',
      correctedSentence: 'She returned home early.',
      explanation: '"Return" already means "go back", so "back" is unnecessary.',
    ),
    SentenceCorrectionItem(
      incorrectSentence: 'Let us discuss about the schedule.',
      correctedSentence: 'Let us discuss the schedule.',
      explanation: 'Do not use "about" directly after the verb "discuss".',
    ),
  ];

  static String normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[.!?]+$'), '')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  static bool matchesAnswer(String input, String expected) {
    return normalize(input) == normalize(expected);
  }
}
