import '../models/subject_model.dart';

class DashboardController {
  final List<SubjectModel> subjects = const [
    SubjectModel(
      name: 'Mobile App Development',
      description:
          'This course covers the fundamentals of mobile application development using the '
          'Flutter framework. Students will learn to build cross-platform apps for iOS and '
          'Android, covering UI design, state management, navigation patterns, and integration '
          'with backend services and RESTful APIs.',
      schedule: 'Monday & Wednesday',
      classTime: '10:00 AM – 11:30 AM',
    ),
    SubjectModel(
      name: 'Software Re-engineering',
      description:
          'Software Re-engineering focuses on transforming existing software systems to improve '
          'their quality, maintainability, and performance. Topics include reverse engineering, '
          'code refactoring, architectural migration strategies, and modernisation techniques '
          'for legacy systems.',
      schedule: 'Tuesday & Thursday',
      classTime: '1:00 PM – 2:30 PM',
    ),
    SubjectModel(
      name: 'Management Information Systems (MIS)',
      description:
          'MIS explores the role of information systems in business management and '
          'decision-making. Topics include database management, ERP systems, business '
          'intelligence, cybersecurity principles, and the strategic use of technology in '
          'modern organisations.',
      schedule: 'Friday',
      classTime: '9:00 AM – 12:00 PM',
    ),
  ];
}
