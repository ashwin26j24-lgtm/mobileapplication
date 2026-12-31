/// Supported interactive learning activity modes in Askora.
enum ActivityType {
  fillInBlank,
  multipleChoice,
  matching,
  sentenceCorrection,
}

/// Fill-in-the-blank prompt requiring typed completion.
class FillBlankItem {
  const FillBlankItem({
    required this.sentence,
    required this.answer,
    required this.hint,
    required this.explanation,
  });

  final String sentence;
  final String answer;
  final String hint;
  final String explanation;
}

/// Multiple-choice quiz prompt.
class MultipleChoiceItem {
  const MultipleChoiceItem({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// One left-to-right pair inside a matching activity.
class MatchPair {
  const MatchPair({
    required this.id,
    required this.left,
    required this.right,
  });

  final String id;
  final String left;
  final String right;
}

/// Sentence correction prompt asking the learner to rewrite accurately.
class SentenceCorrectionItem {
  const SentenceCorrectionItem({
    required this.incorrectSentence,
    required this.correctedSentence,
    required this.explanation,
  });

  final String incorrectSentence;
  final String correctedSentence;
  final String explanation;
}
