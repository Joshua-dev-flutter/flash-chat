import 'package:flash_chat/constants.dart';
import 'package:flash_chat/screens/users_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:flash_chat/services/fcm_service.dart';

class LoginScreen
    extends StatefulWidget {
  static const String id =
      'login_screen';
  @override
  _LoginScreenState createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final _auth = FirebaseAuth.instance;
  String email = '';
  String password = '';
  bool showSpinner = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: ModalProgressHUD(
        inAsyncCall: showSpinner,
        child: SafeArea(
          child: Padding(
            padding:
                EdgeInsets.symmetric(
                  horizontal: 24.0,
                ),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment
                      .center,
              crossAxisAlignment:
                  CrossAxisAlignment
                      .stretch,
              children: [
                Hero(
                  tag: 'logo',
                  child: Image.asset(
                    'images/logo.png',
                    height: 80.0,
                  ),
                ),
                SizedBox(height: 16.0),
                Text(
                  'Welcome Back',
                  textAlign:
                      TextAlign.center,
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight:
                        FontWeight.bold,
                    color: kPrimaryDark,
                  ),
                ),
                SizedBox(height: 32.0),

                TextField(
                  keyboardType:
                      TextInputType
                          .emailAddress,
                  textAlign:
                      TextAlign.center,
                  onChanged: (value) =>
                      email = value,
                  decoration: kTextFieldDecoration
                      .copyWith(
                        hintText:
                            'Enter your email',
                        prefixIcon: Icon(
                          Icons.email,
                          color:
                              kPrimaryColor,
                        ),
                      ),
                ),
                SizedBox(height: 12.0),

                TextField(
                  obscureText: true,
                  textAlign:
                      TextAlign.center,
                  onChanged: (value) =>
                      password = value,
                  decoration: kTextFieldDecoration
                      .copyWith(
                        hintText:
                            'Enter your password',
                        prefixIcon: Icon(
                          Icons.lock,
                          color:
                              kPrimaryColor,
                        ),
                      ),
                ),
                SizedBox(height: 24.0),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        kPrimaryColor,
                    foregroundColor:
                        Colors.white,
                    padding:
                        EdgeInsets.symmetric(
                          vertical:
                              16.0,
                        ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                            32.0,
                          ),
                    ),
                  ),
                  onPressed: () async {
                    setState(
                      () =>
                          showSpinner =
                              true,
                    );
                    try {
                      final userCredential =
                          await _auth.signInWithEmailAndPassword(
                            email:
                                email,
                            password:
                                password,
                          );

                      if (userCredential
                              .user !=
                          null) {
                        await FirebaseFirestore
                            .instance
                            .collection(
                              'users',
                            )
                            .doc(
                              userCredential
                                  .user!
                                  .uid,
                            )
                            .set(
                              {
                                'email': userCredential
                                    .user!
                                    .email,
                                'uid': userCredential
                                    .user!
                                    .uid,
                              },
                              SetOptions(
                                merge:
                                    true,
                              ),
                            );

                        await saveTokenToFirestore(
                          userCredential
                              .user!
                              .uid,
                        );
                        Navigator.pushNamed(
                          context,
                          UsersScreen
                              .id,
                        );
                      }
                    } catch (e) {
                      print(e);
                    } finally {
                      setState(
                        () =>
                            showSpinner =
                                false,
                      );
                    }
                  },
                  child: Text(
                    'Log In',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),
                ),

                SizedBox(height: 16.0),
                TextButton(
                  onPressed: () =>
                      Navigator.pop(
                        context,
                      ),
                  child: Text(
                    'No account yet? Register',
                    style: TextStyle(
                      color:
                          kPrimaryDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
