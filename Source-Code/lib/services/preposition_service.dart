import '../models/models.dart';

/// Offline repository of preposition explanations, examples, and exercises.
class PrepositionService {
  const PrepositionService();

  static const List<PrepositionGroup> groups = [
    PrepositionGroup(
      id: 'time',
      title: 'Prepositions of Time',
      summary: 'Match IN, ON, and AT to the size of the time period.',
      rules: [
        PrepositionRule(
          word: 'in',
          usage: 'Months, years, seasons, and parts of the day.',
          example: 'The new course starts in August.',
        ),
        PrepositionRule(
          word: 'on',
          usage: 'Specific days and dates.',
          example: 'Our practice session is on Monday.',
        ),
        PrepositionRule(
          word: 'at',
          usage: 'Exact clock times and moments.',
          example: 'The meeting begins at 9:30 AM.',
        ),
      ],
    ),
    PrepositionGroup(
      id: 'place',
      title: 'Prepositions of Place',
      summary: 'Describe clearly where objects, people, and locations are.',
      rules: [
        PrepositionRule(
          word: 'in',
          usage: 'Enclosed spaces, rooms, cities, and countries.',
          example: 'The notes are in my backpack.',
        ),
        PrepositionRule(
          word: 'on',
          usage: 'Flat surfaces, floors, and pages.',
          example: 'Your phone is on the desk.',
        ),
        PrepositionRule(
          word: 'at',
          usage: 'Specific points or addresses.',
          example: 'Let us meet at the main entrance.',
        ),
      ],
    ),
    PrepositionGroup(
      id: 'direction',
      title: 'Direction & Movement',
      summary: 'Show motion from one place or state to another.',
      rules: [
        PrepositionRule(
          word: 'to',
          usage: 'Movement toward a destination.',
          example: 'She walked to the bus stop.',
        ),
        PrepositionRule(
          word: 'into',
          usage: 'Movement from outside to inside.',
          example: 'He stepped into the classroom.',
        ),
        PrepositionRule(
          word: 'across',
          usage: 'From one side to the other.',
          example: 'They walked across the bridge.',
        ),
      ],
    ),
    PrepositionGroup(
      id: 'collocations',
      title: 'Common Fixed Pairs',
      summary: 'Frequently used adjective/verb + preposition combinations.',
      rules: [
        PrepositionRule(
          word: 'good at',
          usage: 'Expressing skill or ability.',
          example: 'She is very good at explaining ideas.',
        ),
        PrepositionRule(
          word: 'interested in',
          usage: 'Expressing curiosity or passion.',
          example: 'I am interested in public speaking.',
        ),
        PrepositionRule(
          word: 'depends on',
          usage: 'Expressing reliance or condition.',
          example: 'Progress depends on daily practice.',
        ),
      ],
    ),
  ];

  static const List<PrepositionExercise> exercises = [
    PrepositionExercise(
      sentence: 'The interview is scheduled ___ Friday morning.',
      options: ['in', 'on', 'at'],
      correctIndex: 1,
      explanation: 'Use "on" before specific days such as Friday.',
    ),
    PrepositionExercise(
      sentence: 'Please arrive ___ 10:00 AM sharp.',
      options: ['in', 'on', 'at'],
      correctIndex: 2,
      explanation: 'Use "at" for exact clock times.',
    ),
    PrepositionExercise(
      sentence: 'I keep all my vocabulary cards ___ this folder.',
      options: ['in', 'on', 'at'],
      correctIndex: 0,
      explanation: 'Use "in" for enclosed spaces or containers.',
    ),
    PrepositionExercise(
      sentence: 'The book is lying ___ the study table.',
      options: ['in', 'on', 'into'],
      correctIndex: 1,
      explanation: 'Use "on" when something rests on a flat surface.',
    ),
    PrepositionExercise(
      sentence: 'She walked ___ the conference room and greeted everyone.',
      options: ['at', 'into', 'on'],
      correctIndex: 1,
      explanation: 'Use "into" to describe movement from outside to inside.',
    ),
    PrepositionExercise(
      sentence: 'He is really good ___ writing concise emails.',
      options: ['in', 'on', 'at'],
      correctIndex: 2,
      explanation: 'The fixed phrase is "good at" something.',
    ),
    PrepositionExercise(
      sentence: 'They are interested ___ learning conversational English.',
      options: ['in', 'for', 'to'],
      correctIndex: 0,
      explanation: 'Always pair "interested" with "in".',
    ),
    PrepositionExercise(
      sentence: 'Your fluency depends ___ consistent practice.',
      options: ['at', 'on', 'in'],
      correctIndex: 1,
      explanation: 'The verb "depend" pairs with "on".',
    ),
  ];

  List<PrepositionGroup> getGroups() => groups;

  List<PrepositionExercise> getExercises() => exercises;
}
