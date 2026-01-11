import 'package:flutter/material.dart';
import 'package:tranqulity_app/views/login.dart';

class OnBoarding3View extends StatelessWidget {
  const OnBoarding3View({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        //appBar: AppBar(title: Image.asset('assets/images/on_boarding1.jpg')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'assets/images/on_boarding3.png',
                width: 430,
                height: 600,
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  '   Your Secert is Save',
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
                  '   Our platform prioritizes your privacy\n   and security',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    fontSize: 20,
                  ),
                ),
              ),

              Row(
                children: [
                  //Spacer(),
                  SizedBox(width: 344),

                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xff284243),
                      borderRadius: BorderRadius.circular(50),
                    ),

                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginView()),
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
