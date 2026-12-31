import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

/// Offline repository of practical telephone conversation examples and drills.
class PhoneScenarioService {
  const PhoneScenarioService();

  static const List<PhoneScenario> scenarios = [
    PhoneScenario(
      id: 'phone-appointment',
      title: 'Booking an Appointment',
      subtitle: 'Politely schedule a time, confirm details, and close the call.',
      difficulty: 'Beginner',
      durationLabel: '5 min',
      icon: Icons.event_available_outlined,
      exampleDialogue: [
        DialogueLine(
          speaker: 'Receptionist',
          text: 'Good morning, City Dental Clinic. How may I help you?',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Good morning. I would like to book an appointment for a routine check-up this week.',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Receptionist',
          text: 'Certainly. We have slots on Thursday at 10:30 AM or Friday at 3:00 PM.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Thursday at 10:30 AM works well for me. My name is Priya Nair.',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Receptionist',
          text: 'Great, you are booked for Thursday at 10:30 AM. Please arrive ten minutes early.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Thank you very much. I will be there on time. Have a nice day!',
          isCaller: true,
        ),
      ],
      keyTips: [
        'State your reason for calling right after greeting.',
        'Repeat the agreed date and time to confirm.',
        'Thank the listener before ending the call.',
      ],
      practiceSteps: [
        PhonePracticeStep(
          promptSpeaker: 'Receptionist',
          promptLine: 'Good afternoon, Sunrise Clinic. How can I assist you today?',
          options: [
            'I need doctor now.',
            'Good afternoon. I would like to schedule a check-up for tomorrow.',
            'Who is speaking?',
          ],
          correctIndex: 1,
          feedback: 'Greeting back and stating your purpose clearly sets a polite, helpful tone.',
        ),
        PhonePracticeStep(
          promptSpeaker: 'Receptionist',
          promptLine: 'We have an opening tomorrow at 4:00 PM. Does that work for you?',
          options: [
            'Yes, 4:00 PM tomorrow works for me. Thank you for confirming.',
            'Maybe, I don’t know.',
            'Okay bye.',
          ],
          correctIndex: 0,
          feedback: 'Repeating the exact time confirms both sides share the same appointment detail.',
        ),
      ],
    ),
    PhoneScenario(
      id: 'phone-inquiry',
      title: 'Asking for Information',
      subtitle: 'Call an office or institute to ask clear follow-up questions.',
      difficulty: 'Beginner',
      durationLabel: '5 min',
      icon: Icons.support_agent_outlined,
      exampleDialogue: [
        DialogueLine(
          speaker: 'Staff',
          text: 'Hello, Admissions Desk speaking.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Hello, my name is Karthik. I am calling to ask about the application deadline for the weekend English workshop.',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Staff',
          text: 'Applications close this Friday at 5:00 PM.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Thank you. Could you also tell me if I need to bring any documents on the first day?',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Staff',
          text: 'Just a valid photo ID and a notebook.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'That is very clear. Thank you for the information!',
          isCaller: true,
        ),
      ],
      keyTips: [
        'Keep one question per sentence so it is easy to answer.',
        'Ask a quick clarifying question if you miss a detail.',
        'Write down dates, names, or reference numbers during the call.',
      ],
      practiceSteps: [
        PhonePracticeStep(
          promptSpeaker: 'Staff',
          promptLine: 'Hello, Front Desk. How may I help you?',
          options: [
            'Hello, could you please share the office timings for Saturday?',
            'Tell me when you open.',
            'I am calling.',
          ],
          correctIndex: 0,
          feedback: 'Using "could you please" with a specific question makes your request polite and clear.',
        ),
        PhonePracticeStep(
          promptSpeaker: 'Staff',
          promptLine: 'Our office is open from 9:30 AM to 1:00 PM on Saturdays.',
          options: [
            'What?',
            'Sorry, could you repeat the closing time please?',
            'Fine, whatever.',
          ],
          correctIndex: 1,
          feedback: 'Asking politely to repeat a specific detail keeps the call professional.',
        ),
      ],
    ),
    PhoneScenario(
      id: 'phone-callback',
      title: 'Leaving a Clear Message',
      subtitle: 'Leave your name, number, and reason when someone is unavailable.',
      difficulty: 'Intermediate',
      durationLabel: '6 min',
      icon: Icons.phone_callback_outlined,
      exampleDialogue: [
        DialogueLine(
          speaker: 'Assistant',
          text: 'Good afternoon, Ms. Meera is in a meeting right now. May I take a message?',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Yes, please. This is Rohan Verma calling about Friday’s project review.',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Assistant',
          text: 'Sure, what would you like me to pass along?',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Please let her know the slides are ready, and ask if she prefers meeting at 11:00 AM. She can reach me at 98765-43210.',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Assistant',
          text: 'I will share that with her right after the meeting.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Thank you so much for your help!',
          isCaller: true,
        ),
      ],
      keyTips: [
        'Share your full name and reason for calling.',
        'Keep the message under two short sentences.',
        'Speak callback digits slowly in small groups.',
      ],
      practiceSteps: [
        PhonePracticeStep(
          promptSpeaker: 'Assistant',
          promptLine: 'Mr. Das is unavailable right now. Would you like to leave a message?',
          options: [
            'No, just tell him to call me.',
            'Yes, please. This is Ananya regarding the interview schedule. Could he call back after 3 PM?',
            'Tell him something important.',
          ],
          correctIndex: 1,
          feedback: 'A complete message includes your name, topic, and best callback time.',
        ),
      ],
    ),
    PhoneScenario(
      id: 'phone-followup',
      title: 'Workplace Follow-Up Call',
      subtitle: 'Check on an order, request, or update while staying courteous.',
      difficulty: 'Intermediate',
      durationLabel: '6 min',
      icon: Icons.call_made_rounded,
      exampleDialogue: [
        DialogueLine(
          speaker: 'Representative',
          text: 'Hello, Customer Support. May I have your reference number?',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Certainly. My reference number is A-4028. I am following up on the delivery scheduled for today.',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Representative',
          text: 'Thank you. I see it is out for delivery and should arrive by 6:00 PM.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'I appreciate the update. Will I receive a message when the courier is nearby?',
          isCaller: true,
        ),
        DialogueLine(
          speaker: 'Representative',
          text: 'Yes, you will get an SMS alert 15 minutes before arrival.',
          isCaller: false,
        ),
        DialogueLine(
          speaker: 'You',
          text: 'Perfect. Thank you for checking that for me!',
          isCaller: true,
        ),
      ],
      keyTips: [
        'Keep reference numbers ready before dialing.',
        'Stay calm and concise when checking delays.',
        'Confirm what happens next before wrapping up.',
      ],
      practiceSteps: [
        PhonePracticeStep(
          promptSpeaker: 'Representative',
          promptLine: 'I see your request is still being processed. Is there anything else I can check?',
          options: [
            'That’s annoying, hurry up.',
            'Thank you for checking. Could you share an estimated date for the update?',
            'Never mind.',
          ],
          correctIndex: 1,
          feedback: 'Staying calm and asking for a timeline keeps follow-up calls constructive.',
        ),
      ],
    ),
  ];

  List<PhoneScenario> getAll() => scenarios;
}
