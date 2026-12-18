/// Represents an expandable ScamShield safety tip.
class SafetyTipModel {
  const SafetyTipModel({
    required this.id,
    required this.title,
    required this.description,
  });

  final String id;
  final String title;
  final String description;

  // TODO: Firebase Firestore - Can be fetched dynamically from `safety_tips`
  // collection in Firestore so tips update without an app release.
}
