import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> saveTokenToFirestore(
  String uid,
) async {
  await FirebaseMessaging.instance
      .requestPermission();

  final token = await FirebaseMessaging
      .instance
      .getToken();

  if (token != null) {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .update({'fcmToken': token});
    print('FCM Token saved: $token');
  }
}
