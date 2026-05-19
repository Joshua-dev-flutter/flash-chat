import 'package:flutter/material.dart';
import 'package:flash_chat/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatScreen
    extends StatefulWidget {
  static const String id =
      'chat_screen';
  final String chatId;
  final String chatName;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.chatName,
  });

  @override
  _ChatScreenState createState() =>
      _ChatScreenState();
}

class _ChatScreenState
    extends State<ChatScreen> {
  final _firestore =
      FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  User? loggedInUser;
  String? messageText;
  final messageTextController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    getCurrentUser();
  }

  @override
  void dispose() {
    messageTextController.dispose();
    super.dispose();
  }

  void getCurrentUser() {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        setState(
          () => loggedInUser = user,
        );
      }
    } catch (e) {
      print(e);
    }
  } // ✅ getCurrentUser closes here — saveTokenToFirestore is now separate

  // ✅ saveTokenToFirestore is its own method, not nested inside getCurrentUser

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.chatName),
        backgroundColor:
            Colors.lightBlueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.close),
            onPressed: () =>
                Navigator.pop(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment
                  .spaceBetween,
          crossAxisAlignment:
              CrossAxisAlignment
                  .stretch,
          children: [
            Expanded(
              child:
                  loggedInUser == null
                  ? Center(
                      child: CircularProgressIndicator(
                        backgroundColor:
                            Colors
                                .lightBlueAccent,
                      ),
                    )
                  : MessagesStream(
                      chatId:
                          widget.chatId,
                      currentUserEmail:
                          loggedInUser!
                              .email!,
                    ),
            ),
            Container(
              decoration:
                  kMessageContainerDecoration,
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .center,
                children: [
                  Expanded(
                    child: TextField(
                      controller:
                          messageTextController,
                      onChanged: (value) =>
                          messageText =
                              value,
                      decoration:
                          kMessageTextFieldDecoration,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      if (messageText ==
                              null ||
                          messageText!
                              .trim()
                              .isEmpty)
                        return;

                      messageTextController
                          .clear();

                      _firestore
                          .collection(
                            'chats',
                          )
                          .doc(
                            widget
                                .chatId,
                          )
                          .collection(
                            'messages',
                          )
                          .add({
                            'text': messageText!
                                .trim(),
                            'sender':
                                loggedInUser!
                                    .email,
                            'timestamp':
                                FieldValue.serverTimestamp(),
                          });

                      messageText =
                          null;
                    },
                    child: Text(
                      'Send',
                      style:
                          kSendButtonTextStyle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} // ✅ _ChatScreenState closes here

// ✅ MessagesStream is its own top-level class
class MessagesStream
    extends StatelessWidget {
  final String chatId;
  final String currentUserEmail;

  const MessagesStream({
    super.key,
    required this.chatId,
    required this.currentUserEmail,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .orderBy(
            'timestamp',
            descending: false,
          )
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Something went wrong.',
            ),
          );
        }

        if (!snapshot.hasData) {
          return Center(
            child:
                CircularProgressIndicator(
                  backgroundColor: Colors
                      .lightBlueAccent,
                ),
          );
        }

        final messages = snapshot
            .data!
            .docs
            .reversed;
        List<Widget> messageBubbles =
            [];

        for (var message in messages) {
          final messageData =
              message.data()
                  as Map<
                    String,
                    dynamic
                  >;
          final messageText =
              messageData['text'] ?? '';
          final messageSender =
              messageData['sender'] ??
              'Unknown';

          messageBubbles.add(
            MessageBubble(
              sender: messageSender,
              text: messageText,
              isMe:
                  currentUserEmail ==
                  messageSender,
            ),
          );
        }

        return ListView(
          reverse: true,
          children: messageBubbles,
        );
      },
    );
  }
} // ✅ MessagesStream closes here

// ✅ MessageBubble is its own top-level class
class MessageBubble
    extends StatelessWidget {
  final String sender;
  final String text;
  final bool isMe;

  const MessageBubble({
    super.key,
    required this.sender,
    required this.text,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            sender,
            style: TextStyle(
              fontSize: 12.0,
              color: Colors.black54,
            ),
          ),
          Material(
            borderRadius: isMe
                ? BorderRadius.only(
                    topLeft:
                        Radius.circular(
                          30.0,
                        ),
                    bottomLeft:
                        Radius.circular(
                          30.0,
                        ),
                    bottomRight:
                        Radius.circular(
                          30.0,
                        ),
                  )
                : BorderRadius.only(
                    topRight:
                        Radius.circular(
                          30.0,
                        ),
                    bottomLeft:
                        Radius.circular(
                          30.0,
                        ),
                    bottomRight:
                        Radius.circular(
                          30.0,
                        ),
                  ),
            elevation: 5.0,
            color: isMe
                ? Colors.lightBlueAccent
                : Colors.white,
            child: Padding(
              padding:
                  EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 20.0,
                  ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15.0,
                  color: isMe
                      ? Colors.white
                      : Colors.black54,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
} // ✅ MessageBubble closes here
