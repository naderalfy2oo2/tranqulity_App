import 'package:flutter/material.dart';

class AssistantView extends StatelessWidget {
  const AssistantView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Image.asset(
                  'assets/images/teenyicons_chatbot-outline.png',
                ),
              ),

              SizedBox(height: 14),

              Image.asset('assets/images/Hey!.png'),
              SizedBox(height: 9),

              Text(
                'I’am your Personal Assistent',
                style: TextStyle(color: Color(0xff284243), fontSize: 20),
              ),
              SizedBox(height: 71),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  '          Make New Chat',
                  style: TextStyle(color: Color(0xff284243), fontSize: 22),
                ),
              ),

              SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Enter The Tile Of Chat',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 29),

              SizedBox(
                width: 382,
                height: 54,
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xff284243),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'Start Chat',
                        style: TextStyle(color: Colors.white, fontSize: 18),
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
