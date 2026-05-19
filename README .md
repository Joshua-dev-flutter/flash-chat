# ⚡ Flash Chat

A real-time one-on-one messaging app built with Flutter and Firebase.

---

## Screenshots

| Welcome | Login | Register |
|---|---|---|
| ![Welcome](screenshots/welcome.png) | ![Login](screenshots/login.png) | ![Register](screenshots/register.png) |

| Users List | Chat Screen |
|---|---|
| ![Users](screenshots/users.png) | ![Chat](screenshots/chat.png) |

## Features

- 🔐 Email and password authentication
- 👤 Username support for each user
- 👥 Browse and chat with any registered user
- 💬 Real-time one-on-one messaging via Firestore streams
- 🔒 Private conversations with unique chat IDs per user pair
- 💙 Message bubbles aligned by sender
- 📱 FCM token saving implemented for push notifications

---

## Push Notifications

FCM (Firebase Cloud Messaging) is partially implemented:

- ✅ Notification permissions requested on login
- ✅ FCM device token saved to Firestore per user
- ✅ Foreground notification listener active in app
- ✅ Background notification handler registered
- ✅ Cloud Function written and ready to deploy
- ⏳ Deployment requires Firebase Blaze (pay-as-you-go) plan

---

## Tech Stack

| Technology | Usage |
|---|---|
| Flutter | UI and app logic |
| Firebase Authentication | Email and password login |
| Cloud Firestore | Real-time message storage |
| Firebase Cloud Messaging | Push notification infrastructure |

---

## Project Structure

```
lib/
  components/
    roundedButton.dart       # Reusable button widget
  screens/
    welcome_screen.dart      # Landing screen with animation
    login_screen.dart        # Login screen
    registration_screen.dart # Registration with username
    users_screen.dart        # List of all users
    chat_screen.dart         # Real-time DM chat screen
  services/
    fcm_service.dart         # FCM token saving logic
  constants.dart             # App-wide theme and styles
```

---

## How to Run

1. Clone the repo
   ```
   git clone https://github.com/YOURUSERNAME/flash-chat.git
   ```

2. Create a Firebase project at [firebase.google.com](https://firebase.google.com)

3. Add an Android app to your Firebase project

4. Download your `google-services.json` and place it in `android/app/`

5. Enable **Email/Password** authentication in Firebase Console

6. Create a Firestore database in Firebase Console

7. Set Firestore rules:
   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{userId} {
         allow read: if request.auth != null;
         allow write: if request.auth != null && request.auth.uid == userId;
       }
       match /chats/{chatId}/messages/{messageId} {
         allow read, write: if request.auth != null;
       }
     }
   }
   ```

8. Install dependencies
   ```
   flutter pub get
   ```

9. Run the app
   ```
   flutter run
   ```

---

## Planned Features

- 🔔 Push notifications via FCM Cloud Functions (requires Blaze plan)
- 🖼️ Profile pictures via Firebase Storage
- 🟢 Online/offline status indicator
- 🔴 Unread message count badge
- 🗑️ Delete messages

---

## Built By

**Olowookere** — Flutter developer 
Nigeria 🇳🇬

---

> This project was built as part of a Flutter learning journey,
> covering Firebase Auth, Firestore real-time streams,
> FCM push notification infrastructure, and clean app architecture.
