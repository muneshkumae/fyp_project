/// Model representing an immediate emergency action step (Screen 31).
class EmergencyStepModel {
  const EmergencyStepModel({
    required this.stepNumber,
    required this.title,
    required this.description,
  });

  final String stepNumber;
  final String title;
  final String description;

  static const List<EmergencyStepModel> immediateSteps = [
    EmergencyStepModel(
      stepNumber: '1',
      title: 'Disconnect internet',
      description: 'Stop using Wi-Fi and mobile data',
    ),
    EmergencyStepModel(
      stepNumber: '2',
      title: 'Change passwords',
      description: 'For affected accounts',
    ),
    EmergencyStepModel(
      stepNumber: '3',
      title: 'Contact bank',
      description: 'Freeze cards and accounts',
    ),
    EmergencyStepModel(
      stepNumber: '4',
      title: 'Report Now',
      description: 'Use ScamShield to report the scam',
    ),
  ];
}
