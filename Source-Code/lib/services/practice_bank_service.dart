import '../models/models.dart';

/// Builds filtered offline practice sessions by topic and difficulty level.
class PracticeBankService {
  const PracticeBankService();

  static const List<PracticeTopicOption> topics = [
    PracticeTopicOption(id: 'all', label: 'All Topics'),
    PracticeTopicOption(id: 'telephone', label: 'Telephone'),
    PracticeTopicOption(id: 'questions', label: 'Questions'),
    PracticeTopicOption(id: 'prepositions', label: 'Prepositions'),
    PracticeTopicOption(id: 'grammar', label: 'Grammar & Style'),
  ];

  static const List<int> sessionSizes = [4, 6, 8];

  static const List<PracticeQuestion> questions = [
    // Telephone
    PracticeQuestion(
      id: 't1',
      topicId: 'telephone',
      topicLabel: 'Telephone',
      difficulty: DifficultyLevel.beginner,
      prompt: 'Which opening sounds most polite on a clinic call?',
      options: [
        'Good morning, I would like to book an appointment.',
        'Give me a slot fast.',
        'Hello doctor now.',
      ],
      correctIndex: 0,
      explanation: 'Greeting first and stating the purpose clearly sets a polite tone.',
    ),
    PracticeQuestion(
      id: 't2',
      topicId: 'telephone',
      topicLabel: 'Telephone',
      difficulty: DifficultyLevel.intermediate,
      prompt: 'What should you include when leaving a callback message?',
      options: [
        'Only your first name.',
        'Your full name, reason for calling, and callback number.',
        'Just "Call me soon."',
      ],
      correctIndex: 1,
      explanation: 'A complete message helps the recipient return the call prepared.',
    ),
    PracticeQuestion(
      id: 't3',
      topicId: 'telephone',
      topicLabel: 'Telephone',
      difficulty: DifficultyLevel.advanced,
      prompt: 'How do you politely de-escalate a delayed support call?',
      options: [
        'This is terrible service, fix it immediately.',
        'I understand the delay happens. Could you share the expected resolution timeline?',
        'Whatever, hang up.',
      ],
      correctIndex: 1,
      explanation: 'Firm yet calm phrasing keeps the conversation focused on next steps.',
    ),
    // Questions
    PracticeQuestion(
      id: 'q1',
      topicId: 'questions',
      topicLabel: 'Questions',
      difficulty: DifficultyLevel.beginner,
      prompt: 'Choose the correct Yes/No question in the past tense:',
      options: [
        'Did you finish the notes?',
        'Did you finished the notes?',
        'Do you finished the notes?',
      ],
      correctIndex: 0,
      explanation: 'Use the base verb "finish" after "Did".',
    ),
    PracticeQuestion(
      id: 'q2',
      topicId: 'questions',
      topicLabel: 'Questions',
      difficulty: DifficultyLevel.intermediate,
      prompt: 'Which indirect question uses the right word order?',
      options: [
        'Could you tell me where is the seminar hall?',
        'Could you tell me where the seminar hall is?',
        'Could you tell me is where the seminar hall?',
      ],
      correctIndex: 1,
      explanation: 'Indirect questions keep statement order ("the seminar hall is").',
    ),
    PracticeQuestion(
      id: 'q3',
      topicId: 'questions',
      topicLabel: 'Questions',
      difficulty: DifficultyLevel.advanced,
      prompt: 'Select the best negative tag: "She has rarely missed a session, ___?"',
      options: ['hasn’t she', 'has she', 'doesn’t she'],
      correctIndex: 1,
      explanation: '"Rarely" gives the clause a negative meaning, so pair it with "has she".',
    ),
    // Prepositions
    PracticeQuestion(
      id: 'p1',
      topicId: 'prepositions',
      topicLabel: 'Prepositions',
      difficulty: DifficultyLevel.beginner,
      prompt: 'Complete: "The workshop starts ___ 9:00 AM."',
      options: ['in', 'on', 'at'],
      correctIndex: 2,
      explanation: 'Use "at" for exact clock times.',
    ),
    PracticeQuestion(
      id: 'p2',
      topicId: 'prepositions',
      topicLabel: 'Prepositions',
      difficulty: DifficultyLevel.intermediate,
      prompt: 'Complete: "She is responsible ___ coordinating the event."',
      options: ['for', 'at', 'with'],
      correctIndex: 0,
      explanation: 'The fixed collocation is "responsible for".',
    ),
    PracticeQuestion(
      id: 'p3',
      topicId: 'prepositions',
      topicLabel: 'Prepositions',
      difficulty: DifficultyLevel.advanced,
      prompt: 'Complete: "The final decision depends ___ the committee’s review."',
      options: ['from', 'upon', 'into'],
      correctIndex: 1,
      explanation: '"Depends on/upon" is the standard formal collocation.',
    ),
    // Grammar & Style
    PracticeQuestion(
      id: 'g1',
      topicId: 'grammar',
      topicLabel: 'Grammar & Style',
      difficulty: DifficultyLevel.beginner,
      prompt: 'Choose the grammatically correct sentence:',
      options: [
        'He go to class every morning.',
        'He goes to class every morning.',
        'He going to class every morning.',
      ],
      correctIndex: 1,
      explanation: 'Third-person singular subjects take "-es" in present simple.',
    ),
    PracticeQuestion(
      id: 'g2',
      topicId: 'grammar',
      topicLabel: 'Grammar & Style',
      difficulty: DifficultyLevel.intermediate,
      prompt: 'Which phrase removes redundancy?',
      options: [
        'Let us discuss about the project.',
        'Let us discuss the project.',
        'Let us discuss regarding about the project.',
      ],
      correctIndex: 1,
      explanation: '"Discuss" does not need "about" immediately after it.',
    ),
    PracticeQuestion(
      id: 'g3',
      topicId: 'grammar',
      topicLabel: 'Grammar & Style',
      difficulty: DifficultyLevel.advanced,
      prompt: 'Choose the most concise executive summary opener:',
      options: [
        'In order to basically summarize all the main things, we grew.',
        'Overall, our team increased completion rates by 18% this quarter.',
        'There are lots of things we kind of improved.',
      ],
      correctIndex: 1,
      explanation: 'Direct, concrete phrasing communicates impact immediately.',
    ),
  ];

  String topicLabelFor(String topicId) {
    for (final topic in topics) {
      if (topic.id == topicId) return topic.label;
    }
    return 'All Topics';
  }

  List<PracticeQuestion> buildSession(PracticeConfig config) {
    final topicMatches = questions.where((q) {
      return config.topicId == 'all' || q.topicId == config.topicId;
    }).toList();

    final exactMatches = topicMatches
        .where((q) => q.difficulty == config.difficulty)
        .toList();
    final remainingTopic = topicMatches
        .where((q) => q.difficulty != config.difficulty)
        .toList();
    final fallbackPool = questions
        .where((q) => !topicMatches.contains(q))
        .toList();

    final combined = <PracticeQuestion>[
      ...exactMatches,
      ...remainingTopic,
      ...fallbackPool,
    ];

    return combined.take(config.questionCount).toList();
  }
}
