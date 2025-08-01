import 'package:flutter/material.dart';

class AssistedService extends StatelessWidget {
  const AssistedService({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              color: Color.fromRGBO(255, 251, 231, 0.4),
              height:
                  MediaQuery.of(context).size.height * 0.35, // Responsive height
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(
                            MediaQuery.of(context).size.width *
                                0.02), // Responsive padding
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Assisted Service',
                            style: TextStyle(
                              fontSize: MediaQuery.of(context).size.width *
                                  0.045, // Responsive font size
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            'Personalised matchmaking service',
                            style: TextStyle(
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.028,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.all(MediaQuery.of(context).size.width *
                        0.02), // Responsive padding
                    child: Image.asset(
                      'assets/images/image_enhanced.png',
                      width: MediaQuery.of(context).size.width *
                          1, // Responsive width
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(
            height: MediaQuery.of(context).size.height *
                0.02), // Responsive spacing
        Text(
          'Personalised matchmaking service ',
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width *
                0.032, // Responsive font size
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.005),
        Text(
          'that helps you find your partner 3x faster',
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width * 0.032,
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.015),
        GestureDetector(
          onTap: () {

          },
          child: Container(
            height:
                MediaQuery.of(context).size.height * 0.04, // Responsive height
            width: MediaQuery.of(context).size.width * 0.55, // Responsive width
            decoration: BoxDecoration(
              color: Color.fromRGBO(0, 106, 129, 1),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Center(
              child: Text(
                'Explore Assisted Service',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: MediaQuery.of(context).size.width *
                      0.035, // Responsive font size
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.03),
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width *
                  0.05), // Responsive padding
        ),
      ],
    );
  }
}
