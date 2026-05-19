// Cloud Function for push notifications
// Triggers when a new message is created in Firestore
// and sends an FCM notification to the recipient.
//
// NOTE: Deployment requires Firebase Blaze (pay-as-you-go) plan.
// FCM token saving is fully implemented on the Flutter side.
// This function is ready to deploy once Blaze plan is enabled.

const functions = require('firebase-functions');
const admin = require('firebase-admin');
admin.initializeApp();

exports.sendMessageNotification = functions.firestore
  .document('chats/{chatId}/messages/{messageId}')
  .onCreate(async (snapshot, context) => {

    const messageData = snapshot.data();
    const senderEmail = messageData.sender;
    const messageText = messageData.text;
    const chatId = context.params.chatId;

    const uids = chatId.split('_');

    const usersSnapshot = await admin.firestore()
      .collection('users')
      .where('uid', 'in', uids)
      .get();

    let recipientToken = null;
    let recipientEmail = null;

    usersSnapshot.forEach(doc => {
      const user = doc.data();
      if (user.email !== senderEmail) {
        recipientToken = user.fcmToken;
        recipientEmail = user.email;
      }
    });

    if (!recipientToken) {
      console.log('No FCM token found for recipient');
      return null;
    }

    const payload = {
      notification: {
        title: senderEmail,
        body: messageText,
      },
      data: {
        chatId: chatId,
        chatName: senderEmail,
      },
    };

    try {
      await admin.messaging().sendToDevice(recipientToken, payload);
      console.log('Notification sent to:', recipientEmail);
    } catch (error) {
      console.error('Error sending notification:', error);
    }

    return null;
  });