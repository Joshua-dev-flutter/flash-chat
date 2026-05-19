import 'package:flash_chat/constants.dart';
import 'package:flash_chat/screens/users_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:flash_chat/services/fcm_service.dart';

class RegistrationScreen
    extends StatefulWidget {
  static const String id =
      'registration_screen';
  @override
  _RegistrationScreenState
  createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState
    extends State<RegistrationScreen> {
  final _auth = FirebaseAuth.instance;
  String email = '';
  String password = '';
  String username = ''; // ✅ new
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
                // ✅ header
                Hero(
                  tag: 'logo',
                  child: Image.asset(
                    'images/logo.png',
                    height: 80.0,
                  ),
                ),
                SizedBox(height: 16.0),
                Text(
                  'Create Account',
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

                // ✅ username field
                TextField(
                  textAlign:
                      TextAlign.center,
                  onChanged: (value) =>
                      username = value,
                  decoration: kTextFieldDecoration
                      .copyWith(
                        hintText:
                            'Choose a username',
                        prefixIcon: Icon(
                          Icons.person,
                          color:
                              kPrimaryColor,
                        ),
                      ),
                ),
                SizedBox(height: 12.0),

                // ✅ email field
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

                // ✅ password field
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
                      final newUser = await _auth
                          .createUserWithEmailAndPassword(
                            email:
                                email,
                            password:
                                password,
                          );

                      if (newUser
                              .user !=
                          null) {
                        await FirebaseFirestore
                            .instance
                            .collection(
                              'users',
                            )
                            .doc(
                              newUser
                                  .user!
                                  .uid,
                            )
                            .set(
                              {
                                'email': newUser
                                    .user!
                                    .email,
                                'uid': newUser
                                    .user!
                                    .uid,
                                'username':
                                    username.trim(), // ✅ save username
                              },
                              SetOptions(
                                merge:
                                    true,
                              ),
                            );

                        await saveTokenToFirestore(
                          newUser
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
                    'Register',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),
                ),

                SizedBox(height: 16.0),
                // ✅ back to login
                TextButton(
                  onPressed: () =>
                      Navigator.pop(
                        context,
                      ),
                  child: Text(
                    'Already have an account? Log In',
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
