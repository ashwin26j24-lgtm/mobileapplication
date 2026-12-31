import 'package:material_ui/material_ui.dart';

/// A single spoken line inside an example telephone dialogue.
class DialogueLine {
  const DialogueLine({
    required this.speaker,
    required this.text,
    required this.isCaller,
  });

  final String speaker;
  final String text;
  final bool isCaller;
}

/// One interactive prompt-and-response step in a phone practice drill.
class PhonePracticeStep {
  const PhonePracticeStep({
    required this.promptSpeaker,
    required this.promptLine,
    required this.options,
    required this.correctIndex,
    required this.feedback,
  });

  final String promptSpeaker;
  final String promptLine;
  final List<String> options;
  final int correctIndex;
  final String feedback;
}

/// Complete practical telephone conversation scenario with example and practice.
class PhoneScenario {
  const PhoneScenario({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.difficulty,
    required this.durationLabel,
    required this.icon,
    required this.exampleDialogue,
    required this.keyTips,
    required this.practiceSteps,
  });

  final String id;
  final String title;
  final String subtitle;
  final String difficulty;
  final String durationLabel;
  final IconData icon;
  final List<DialogueLine> exampleDialogue;
  final List<String> keyTips;
  final List<PhonePracticeStep> practiceSteps;
}
