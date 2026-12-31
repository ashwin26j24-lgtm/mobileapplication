import '../models/models.dart';

/// Offline repository of Askora communication lessons with explanations and phrases.
class CommunicationLessonService {
  const CommunicationLessonService();

  static const List<CommunicationLesson> lessons = [
    CommunicationLesson(
      id: 'lesson-grammar',
      categoryId: 'grammar',
      title: 'Clear Sentences & Verb Tenses',
      summary: 'Keep everyday explanations easy to follow using the right tense.',
      durationLabel: '5 min read',
      explanation:
          'Matching your verb tense to the moment you are describing removes confusion instantly. Use simple present for habits, simple past for finished events, and present continuous for actions happening right now.',
      examples: [
        LessonExample(
          contextLabel: 'Talking about a routine',
          beforeText: 'I am going to the library every evening.',
          afterText: 'I go to the library every evening.',
          explanation: 'Simple present fits repeated habits better than continuous tense.',
        ),
        LessonExample(
          contextLabel: 'Sharing finished work',
          beforeText: 'Yesterday I finish the report early.',
          afterText: 'Yesterday I finished the report early.',
          explanation: 'Because the time ("yesterday") is finished, use the past tense verb.',
        ),
      ],
      usefulPhrases: [
        'I usually start my day by...',
        'Earlier today, I completed...',
        'Right now, I am working on...',
        'Next, I plan to...',
      ],
    ),
    CommunicationLesson(
      id: 'lesson-vocabulary',
      categoryId: 'vocabulary',
      title: 'Replacing Vague Words With Precision',
      summary: 'Swap overused words like "good" or "thing" for clearer choices.',
      durationLabel: '4 min read',
      explanation:
          'Choosing specific verbs and adjectives makes your ideas sound confident and easier to picture. Pause briefly to pick a word that describes exactly what you mean.',
      examples: [
        LessonExample(
          contextLabel: 'Giving positive feedback',
          beforeText: 'Your presentation was very good.',
          afterText: 'Your presentation was clear and engaging.',
          explanation: 'Specific adjectives explain what worked well.',
        ),
        LessonExample(
          contextLabel: 'Describing a problem',
          beforeText: 'There is a bad thing with the schedule.',
          afterText: 'There is a scheduling conflict on Tuesday.',
          explanation: 'Naming the exact issue helps others solve it faster.',
        ),
      ],
      usefulPhrases: [
        'A helpful approach would be...',
        'The main challenge is...',
        'That explanation was really insightful.',
        'Could we clarify this detail?',
      ],
    ),
    CommunicationLesson(
      id: 'lesson-speaking',
      categoryId: 'speaking',
      title: 'Pacing, Stress & Natural Pauses',
      summary: 'Sound calmer and easier to understand in conversations.',
      durationLabel: '5 min read',
      explanation:
          'Fluency is not about speaking fast. Stressing key words and taking short pauses between ideas helps listeners follow you and gives you time to think.',
      examples: [
        LessonExample(
          contextLabel: 'Explaining an opinion',
          beforeText: 'I think we should change it because maybe it will be better for everyone.',
          afterText: 'I think we should update it. (pause) It will make the process simpler for everyone.',
          explanation: 'Breaking a long sentence into two shorter points improves clarity.',
        ),
      ],
      usefulPhrases: [
        'Let me put it simply...',
        'There are two key points here.',
        'First... and second...',
        'In other words,...',
      ],
    ),
    CommunicationLesson(
      id: 'lesson-listening',
      categoryId: 'listening',
      title: 'Active Listening & Clarifying Questions',
      summary: 'Confirm you understood accurately before replying.',
      durationLabel: '4 min read',
      explanation:
          'Strong communicators summarize what they heard before jumping to an answer. This prevents misunderstandings and builds trust in both study and workplace talks.',
      examples: [
        LessonExample(
          contextLabel: 'Confirming instructions',
          beforeText: 'Okay, got it.',
          afterText: 'Just to confirm, you would like the summary sent before 5 PM, correct?',
          explanation: 'Paraphrasing confirms the deadline and deliverable clearly.',
        ),
      ],
      usefulPhrases: [
        'If I understand correctly,...',
        'Could you repeat that last part?',
        'What do you mean by...?',
        'Thank you for clarifying.',
      ],
    ),
    CommunicationLesson(
      id: 'lesson-reading',
      categoryId: 'reading',
      title: 'Summarizing Ideas Concisely',
      summary: 'Turn long paragraphs into sharp 1-2 sentence takeaways.',
      durationLabel: '5 min read',
      explanation:
          'When reading articles or notes, identify the core claim and the single strongest supporting reason. Summarizing in your own words locks in understanding.',
      examples: [
        LessonExample(
          contextLabel: 'Sharing an article takeaway',
          beforeText: 'The article talked about many things about habits and time.',
          afterText: 'The article explains that small daily habits are easier to maintain than big sudden changes.',
          explanation: 'A focused sentence communicates the core message immediately.',
        ),
      ],
      usefulPhrases: [
        'The main takeaway is...',
        'To summarize briefly,...',
        'According to the passage,...',
        'The key point to remember is...',
      ],
    ),
    CommunicationLesson(
      id: 'lesson-writing',
      categoryId: 'writing',
      title: 'Polite & Clear Professional Emails',
      summary: 'Structure messages with a clear purpose, detail, and next step.',
      durationLabel: '6 min read',
      explanation:
          'A great email answers three questions quickly: why you are writing, what the reader needs to know, and what action (if any) you are requesting.',
      examples: [
        LessonExample(
          contextLabel: 'Requesting an update',
          beforeText: 'Send me the file fast please.',
          afterText: 'Could you please share the updated file by tomorrow afternoon? Thank you for your help.',
          explanation: 'Polite framing and a clear timeframe encourage a quick, positive response.',
        ),
      ],
      usefulPhrases: [
        'I am writing to follow up on...',
        'Could you please share... by...?',
        'Please let me know if you have any questions.',
        'Thank you for your time and support.',
      ],
    ),
    CommunicationLesson(
      id: 'lesson-idioms',
      categoryId: 'idioms',
      title: 'Natural Expressions Without Overdoing It',
      summary: 'Use common idioms accurately in casual and team conversations.',
      durationLabel: '4 min read',
      explanation:
          'Common idioms add warmth and natural flow, especially in spoken English. Stick to widely understood expressions and match them to the formality of the situation.',
      examples: [
        LessonExample(
          contextLabel: 'Agreeing with a teammate',
          beforeText: 'We have the exact same thinking brain.',
          afterText: 'We are on the same page.',
          explanation: '"On the same page" is a natural, widely recognized expression for shared understanding.',
        ),
      ],
      usefulPhrases: [
        'We are on the same page.',
        'Let us take a closer look.',
        'That makes complete sense.',
        'Let us keep the momentum going.',
      ],
    ),
    CommunicationLesson(
      id: 'lesson-workplace',
      categoryId: 'workplace',
      title: 'Confident Self-Introductions',
      summary: 'Introduce your background, strength, and goal in 30 seconds.',
      durationLabel: '5 min read',
      explanation:
          'A memorable introduction follows Present → Past → Future: state who you are today, highlight one relevant experience, and explain what you aim to contribute next.',
      examples: [
        LessonExample(
          contextLabel: 'Interview opening',
          beforeText: 'My name is Arun. I am a student. I want a job.',
          afterText: 'Hi, I am Arun, a final-year student focused on mobile apps. I recently built an offline Flutter project, and I am eager to contribute to a collaborative engineering team.',
          explanation: 'Adding a concrete skill and clear goal makes the introduction stand out.',
        ),
      ],
      usefulPhrases: [
        'Hi, my name is... and I specialize in...',
        'Recently, I worked on...',
        'I am especially interested in...',
        'Thank you for the opportunity to speak with you.',
      ],
    ),
  ];

  List<CommunicationLesson> getAll() => lessons;

  CommunicationLesson? getByCategory(String categoryId) {
    for (final lesson in lessons) {
      if (lesson.categoryId == categoryId) return lesson;
    }
    return null;
  }

  CommunicationLesson? getById(String id) {
    for (final lesson in lessons) {
      if (lesson.id == id) return lesson;
    }
    return null;
  }
}
