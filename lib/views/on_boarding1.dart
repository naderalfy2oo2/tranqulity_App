import 'package:flutter/material.dart';
import 'package:tranqulity_app/views/on_boarding2.dart';

class OnBoarding1View extends StatelessWidget {
  const OnBoarding1View({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        //appBar: AppBar(title: Image.asset('assets/images/on_boarding1.jpg')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'assets/images/onbooarding1.png',
                width: 430,
                height: 600,
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  '   Feel Free',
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
                  '   because I`m the friendly chatbot\n   here to assist you with anything you\n   need.',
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
                          builder: (context) => OnBoarding2View(),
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
                            builder: (context) => OnBoarding2View(),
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
