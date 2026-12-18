enum NotificationCategory { alert, safetyTip, reportApproved }

/// Represents a ScamShield in-app or push notification item.
class NotificationItemModel {
  const NotificationItemModel({
    required this.id,
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.category,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final String timeAgo;
  final NotificationCategory category;
  final bool isRead;

  NotificationItemModel copyWith({bool? isRead}) {
    return NotificationItemModel(
      id: id,
      title: title,
      body: body,
      timeAgo: timeAgo,
      category: category,
      isRead: isRead ?? this.isRead,
    );
  }

  // TODO: Firebase Messaging & Firestore - Map from FCM RemoteMessage or
  // `users/{uid}/notifications` Firestore collection.
}
