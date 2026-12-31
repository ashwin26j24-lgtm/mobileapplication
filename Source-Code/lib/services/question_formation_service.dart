import '../models/models.dart';

/// Offline guide and interactive exercises for English question formation.
class QuestionFormationService {
  const QuestionFormationService();

  static const List<QuestionPattern> patterns = [
    QuestionPattern(
      id: 'yes-no',
      title: 'Yes / No Questions',
      formula: 'Do / Does / Did + Subject + Base Verb?',
      explanation:
          'Start with the helping verb (do, does, did, is, are, can) and keep the main verb in its base form when using do/does/did.',
      examples: [
        QuestionExample(
          statement: 'You work in Coimbatore.',
          question: 'Do you work in Coimbatore?',
          note: 'Use "Do" for I, you, we, they.',
        ),
        QuestionExample(
          statement: 'She finished the lesson.',
          question: 'Did she finish the lesson?',
          note: 'After "Did", use the base verb "finish" (not "finished").',
        ),
      ],
    ),
    QuestionPattern(
      id: 'wh',
      title: 'WH- Questions',
      formula: 'WH- Word + Auxiliary + Subject + Main Verb?',
      explanation:
          'Place the question word first (What, Where, When, Why, Who, How), followed by the helping verb and subject.',
      examples: [
        QuestionExample(
          statement: 'The meeting starts at 10 AM.',
          question: 'When does the meeting start?',
          note: 'Use "does" for singular subjects in present simple.',
        ),
        QuestionExample(
          statement: 'They are going to the library.',
          question: 'Where are they going?',
          note: 'Swap "they" and "are" to form the question.',
        ),
      ],
    ),
    QuestionPattern(
      id: 'indirect',
      title: 'Polite Indirect Questions',
      formula: 'Could you tell me + WH- Word + Subject + Verb?',
      explanation:
          'In polite indirect questions, the second part follows normal statement word order (subject before verb).',
      examples: [
        QuestionExample(
          statement: 'Where is the office?',
          question: 'Could you tell me where the office is?',
          note: 'Notice "the office is" instead of "is the office".',
        ),
        QuestionExample(
          statement: 'When does the train arrive?',
          question: 'Do you know when the train arrives?',
          note: 'Drop "does" and match the verb to the subject.',
        ),
      ],
    ),
    QuestionPattern(
      id: 'tags',
      title: 'Question Tags',
      formula: 'Positive Statement + Negative Tag? (or reverse)',
      explanation:
          'Short tags at the end of a sentence check agreement or confirm a fact. Positive statements usually take negative tags.',
      examples: [
        QuestionExample(
          statement: 'You are ready for the call.',
          question: 'You are ready for the call, aren’t you?',
          note: 'Positive "are" pairs with negative "aren’t".',
        ),
        QuestionExample(
          statement: 'He didn’t miss the bus.',
          question: 'He didn’t miss the bus, did he?',
          note: 'Negative "didn’t" pairs with positive "did".',
        ),
      ],
    ),
  ];

  static const List<QuestionExercise> exercises = [
    QuestionExercise(
      prompt: 'Choose the correct past-tense Yes/No question:',
      options: [
        'Did you went to the workshop?',
        'Did you go to the workshop?',
        'Do you went to the workshop?',
      ],
      correctIndex: 1,
      explanation: 'After "Did", always use the base verb ("go").',
    ),
    QuestionExercise(
      prompt: 'Choose the correct WH- question for "She lives in Chennai."',
      options: [
        'Where she lives?',
        'Where do she live?',
        'Where does she live?',
      ],
      correctIndex: 2,
      explanation: 'Singular third-person subjects ("she") use "does" plus base verb ("live").',
    ),
    QuestionExercise(
      prompt: 'Choose the polite indirect question:',
      options: [
        'Could you tell me what time is it?',
        'Could you tell me what time it is?',
        'Could you tell me is what time?',
      ],
      correctIndex: 1,
      explanation: 'Indirect questions use statement word order ("it is") at the end.',
    ),
    QuestionExercise(
      prompt: 'Pick the matching question tag: "They finished early, ___?"',
      options: [
        'didn’t they',
        'did they',
        'aren’t they',
      ],
      correctIndex: 0,
      explanation: 'A positive past-simple statement takes the negative tag "didn’t they".',
    ),
    QuestionExercise(
      prompt: 'Choose the correct question using "can":',
      options: [
        'Can you help me with this form?',
        'Do you can help me with this form?',
        'You can help me with this form do?',
      ],
      correctIndex: 0,
      explanation: 'Modal verbs like "can" move directly before the subject with no "do".',
    ),
    QuestionExercise(
      prompt: 'Pick the matching question tag: "It isn’t raining, ___?"',
      options: [
        'isn’t it',
        'is it',
        'does it',
      ],
      correctIndex: 1,
      explanation: 'A negative statement ("isn’t") pairs with the positive tag "is it".',
    ),
  ];

  List<QuestionPattern> getPatterns() => patterns;

  List<QuestionExercise> getExercises() => exercises;
}
