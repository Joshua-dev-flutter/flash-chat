import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // ← ADD THIS IMPORT
import 'package:flash_chat/screens/welcome_screen.dart';
import 'package:flash_chat/screens/login_screen.dart';
import 'package:flash_chat/screens/registration_screen.dart';
import 'package:flash_chat/screens/chat_screen.dart';
import 'screens/users_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void>
_firebaseMessagingBackgroundHandler(
  RemoteMessage message,
) async {
  print(
    'Background message received: ${message.notification?.title}',
  );
}

void main() async {
  // ← FIXED: was "=> async{"
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(
    _firebaseMessagingBackgroundHandler,
  );
  runApp(FlashChat());
} // ← ADDED missing closing brace for main()

class FlashChat
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: WelcomeScreen.id,
      routes: {
        WelcomeScreen.id: (context) =>
            WelcomeScreen(),
        LoginScreen.id: (context) =>
            LoginScreen(),
        RegistrationScreen.id:
            (context) =>
                RegistrationScreen(),
        UsersScreen.id: (context) =>
            UsersScreen(),
        ChatScreen.id: (context) =>
            ChatScreen(
              chatId: '',
              chatName: '',
            ),
      },
    );
  }
}
