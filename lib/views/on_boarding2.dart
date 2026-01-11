import 'package:flutter/material.dart';

import 'on_boarding3.dart';

class OnBoarding2View extends StatelessWidget {
  const OnBoarding2View({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        //appBar: AppBar(title: Image.asset('assets/images/on_boarding1.jpg')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'assets/images/onboarding2.png',
                width: 430,
                height: 600,
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  '   Ask For Anything',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
              ),

              SizedBox(height: 24),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  '   I`m your friendly neighborhood \n  chatbot ready to assist you with\n   any questions or concerns.',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    fontSize: 20,
                  ),
                ),
              ),

              Row(
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OnBoarding3View(),
                        ),
                      );
                    },
                    child: Text('Skip', style: TextStyle(color: Colors.black)),
                  ),
                  //Spacer(),
                  SizedBox(width: 307),

                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xff284243),
                      borderRadius: BorderRadius.circular(50),
                    ),

                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OnBoarding3View(),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
