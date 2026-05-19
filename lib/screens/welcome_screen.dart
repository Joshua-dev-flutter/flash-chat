import 'package:flash_chat/screens/registration_screen.dart';
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flash_chat/constants.dart';

class WelcomeScreen
    extends StatefulWidget {
  static const String id =
      'welcome_screen';
  @override
  _WelcomeScreenState createState() =>
      _WelcomeScreenState();
}

class _WelcomeScreenState
    extends State<WelcomeScreen>
    with
        SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> fadeAnimation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      duration: Duration(
        milliseconds: 1500,
      ),
      vsync: this,
    );
    fadeAnimation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    );
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // ✅ gradient background
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              kPrimaryDark,
              kPrimaryColor,
              kAccentColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding:
                EdgeInsets.symmetric(
                  horizontal: 24.0,
                ),
            child: FadeTransition(
              opacity: fadeAnimation,
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment
                        .center,
                crossAxisAlignment:
                    CrossAxisAlignment
                        .stretch,
                children: [
                  // ✅ logo and title
                  Column(
                    children: [
                      Hero(
                        tag: 'logo',
                        child: Image.asset(
                          'images/logo.png',
                          height: 100.0,
                        ),
                      ),
                      SizedBox(
                        height: 16.0,
                      ),
                      AnimatedTextKit(
                        animatedTexts: [
                          TypewriterAnimatedText(
                            'Flash Chat',
                            textStyle: TextStyle(
                              fontSize:
                                  45.0,
                              fontWeight:
                                  FontWeight
                                      .w900,
                              color: Colors
                                  .white,
                              letterSpacing:
                                  2.0,
                            ),
                            speed: Duration(
                              milliseconds:
                                  100,
                            ),
                          ),
                        ],
                        totalRepeatCount:
                            1,
                      ),
                      SizedBox(
                        height: 8.0,
                      ),
                      Text(
                        'Connect instantly with anyone',
                        style: TextStyle(
                          color: Colors
                              .white70,
                          fontSize:
                              16.0,
                        ),
                        textAlign:
                            TextAlign
                                .center,
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 60.0,
                  ),

                  // ✅ login button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.white,
                      foregroundColor:
                          kPrimaryDark,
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
                      elevation: 4.0,
                    ),
                    onPressed: () =>
                        Navigator.pushNamed(
                          context,
                          LoginScreen
                              .id,
                        ),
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

                  SizedBox(
                    height: 16.0,
                  ),

                  // ✅ register button
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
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
                      side: BorderSide(
                        color: Colors
                            .white,
                        width: 2.0,
                      ),
                    ),
                    onPressed: () =>
                        Navigator.pushNamed(
                          context,
                          RegistrationScreen
                              .id,
                        ),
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
