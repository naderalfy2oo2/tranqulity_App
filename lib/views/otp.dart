import 'package:flutter/material.dart';

import 'package:pin_code_fields/pin_code_fields.dart';

class OtpView extends StatefulWidget {
  const OtpView({super.key});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Image.asset(
                  'assets/images/otp.png',
                  width: 282,
                  height: 220,
                ),
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  '  Verification',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                ),
              ),

              SizedBox(height: 8),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  '  Please enter the code sent on your \n  phone.',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff284243),
                  ),
                ),
              ),

              SizedBox(height: 36),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80),
                child: PinCodeTextField(
                  appContext: context,

                  length: 4,
                  obscureText: false,
                  pinTheme: PinTheme(
                    selectedColor: Color(0xff284243),
                    inactiveColor: Color(0xff284243),
                    selectedBorderWidth: 12,
                    borderWidth: 20,
                    fieldWidth: 60,

                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  animationDuration: Duration(milliseconds: 300),
                ),
              ),
              SizedBox(height: 60),

              SizedBox(
                width: 382,
                height: 60,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color(0xff284243),
                      ),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Verify',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
