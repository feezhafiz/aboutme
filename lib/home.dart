// home.dart

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // HEADER
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // PROFILE IMAGE
                    Image.asset(
                      'assets/images/profile.png',
                      width: 120,
                    ),

                    const SizedBox(width: 18),

                    // NAME & TITLE
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AMINUDDIN AL-HAFIZ BIN ISMAHISHAM',
                            style: TextStyle(
                              fontFamily: 'Designer',
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            'Malaysia National Esports Athlete',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFFFF9800),
                            ),
                          ),

                          const SizedBox(height: 6),

                          Container(
                            width: 230,
                            height: 2,
                            color: const Color(0xFFFF9800),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                // PERSONAL INFORMATION CARD
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 28,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Personal Information',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceAround,
                        children: [
                          infoItem(
                            'Date Of Birth:',
                            '15/05/2002',
                          ),

                          divider(),

                          infoItem(
                            'State:',
                            'Kelantan',
                          ),

                          divider(),

                          infoItem(
                            'University:',
                            'UPSI',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                // CONTACT CARD
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 28,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Contact Me',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceAround,
                        children: [
                          contactItem(
                            'assets/icons/email.png',
                            'Email',
                            'hafiz@gmail.com',
                          ),

                          divider(),

                          contactItem(
                            'assets/icons/phone.png',
                            'Phone',
                            '017-9310422',
                          ),

                          divider(),

                          contactItem(
                            'assets/icons/instagram.png',
                            'Instagram',
                            'feezstagrams',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 120),

                // QUOTE
                Column(
                  children: [
                    const Text(
                      '“Stay focused. Keep building\nThe best is yet to come”',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Designer',
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      width: 320,
                      height: 3,
                      color: const Color(0xFFFF9800),
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // INFO ITEM
  Widget infoItem(String title, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // CONTACT ITEM
  Widget contactItem(
    String image,
    String title,
    String value,
  ) {
    return Expanded(
      child: Column(
        children: [
          Image.asset(
            image,
            width: 30,
            color: const Color(0xFFFF9800),
          ),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // ORANGE DIVIDER
  Widget divider() {
    return Container(
      width: 2,
      height: 80,
      color: const Color(0xFFFF9800),
    );
  }
}