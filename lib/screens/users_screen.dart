import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flash_chat/constants.dart';
import 'package:flash_chat/screens/chat_screen.dart';

class UsersScreen
    extends StatefulWidget {
  static const String id =
      'users_screen';
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() =>
      _UsersScreenState();
}

class _UsersScreenState
    extends State<UsersScreen> {
  final currentUser =
      FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();

    FirebaseMessaging.onMessage.listen((
      RemoteMessage message,
    ) {
      if (!mounted) return;
      if (message.notification !=
          null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          SnackBar(
            content: Text(
              '${message.notification!.title}: ${message.notification!.body}',
            ),
            backgroundColor:
                kPrimaryColor,
          ),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp
        .listen((
          RemoteMessage message,
        ) {
          if (!mounted) return;
          final chatId =
              message.data['chatId'];
          final chatName =
              message
                  .data['chatName'] ??
              'Chat';
          if (chatId != null) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    ChatScreen(
                      chatId: chatId,
                      chatName:
                          chatName,
                    ),
              ),
            );
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          '💬 Flash Chat',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: kPrimaryColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              FirebaseAuth.instance
                  .signOut();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore
            .instance
            .collection('users')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child:
                  CircularProgressIndicator(
                    color:
                        kPrimaryColor,
                  ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Something went wrong.',
              ),
            );
          }

          final users = snapshot
              .data!
              .docs
              .where(
                (doc) =>
                    doc['uid'] !=
                    currentUser!.uid,
              )
              .toList();

          if (users.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment
                        .center,
                children: [
                  Icon(
                    Icons
                        .people_outline,
                    size: 80.0,
                    color:
                        kPrimaryColor,
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  Text(
                    'No other users yet',
                    style: TextStyle(
                      fontSize: 18.0,
                      color: Colors
                          .black54,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding:
                EdgeInsets.symmetric(
                  vertical: 8.0,
                ),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              // ✅ use username if available, fall back to email
              final username =
                  user['username'] ??
                  user['email']
                      as String;
              final email =
                  user['email']
                      as String;

              return Card(
                margin:
                    EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4.0,
                    ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                        16.0,
                      ),
                ),
                elevation: 2.0,
                child: ListTile(
                  contentPadding:
                      EdgeInsets.symmetric(
                        horizontal:
                            16.0,
                        vertical: 8.0,
                      ),
                  leading: CircleAvatar(
                    backgroundColor:
                        kPrimaryColor,
                    radius: 28.0,
                    child: Text(
                      username[0]
                          .toUpperCase(),
                      style: TextStyle(
                        color: Colors
                            .white,
                        fontSize: 20.0,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),
                  title: Text(
                    username, // ✅ shows username
                    style: TextStyle(
                      fontWeight:
                          FontWeight
                              .bold,
                      fontSize: 16.0,
                    ),
                  ),
                  subtitle: Text(
                    email, // ✅ shows email underneath
                    style: TextStyle(
                      color: Colors
                          .black45,
                      fontSize: 12.0,
                    ),
                  ),
                  trailing: Icon(
                    Icons
                        .chat_bubble_outline,
                    color:
                        kPrimaryColor,
                  ),
                  onTap: () {
                    final chatId =
                        getChatId(
                          currentUser!
                              .uid,
                          user['uid']
                              as String,
                        );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ChatScreen(
                              chatId:
                                  chatId,
                              chatName:
                                  username, // ✅ pass username to AppBar
                            ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  String getChatId(
    String uid1,
    String uid2,
  ) {
    final sorted = [uid1, uid2]..sort();
    return '${sorted[0]}_${sorted[1]}';
  }
}
