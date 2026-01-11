import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReplyChatView extends StatelessWidget {
  const ReplyChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
          centerTitle: true,
          title: Text('About Work'),
          actions: [
            PopupMenuButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 1,
                  child: Row(
                    children: [
                      SvgPicture.asset('assets/icons/edit_title.svg'),
                      SizedBox(width: 2),
                      Text('Edit Title'),
                    ],
                  ),
                ),

                PopupMenuItem(
                  value: 2,
                  child: Row(
                    children: [
                      SvgPicture.asset('assets/icons/delete_chat.svg'),
                      SizedBox(width: 2),
                      TextButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    20,
                                  ),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      children: [
                                        Text('Edit Title'),

                                        Spacer(),

                                        GestureDetector(
                                          onTap: () {},
                                          child: SvgPicture.asset(
                                            'assets/icons/close.svg',
                                            width: 24,
                                            height: 24,
                                          ),
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 35),
                                    TextFormField(
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 21),
                                    SizedBox(
                                      width: 382,
                                      height: 60,
                                      child: ElevatedButton(
                                        style: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                Color(0xff284243),
                                              ),
                                          shape:
                                              MaterialStateProperty.all<
                                                RoundedRectangleBorder
                                              >(
                                                RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                              ),
                                        ),

                                        onPressed: () {},
                                        child: Text(
                                          'Save',
                                          style: TextStyle(
                                            fontSize: 18,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },

                        child: Text(
                          'Delete Chat',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 357),

              Align(
                alignment: AlignmentDirectional.topEnd,
                child: SizedBox(
                  width: 198,
                  height: 42,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xff284243),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          '  Hello How are you?',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Row(
                children: [
                  Image.asset('assets/images/robot.png', height: 36, width: 36),

                  SizedBox(
                    width: 365,
                    height: 120,
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color(0xff284243).withAlpha(10),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Hello! I`m just a computer program,  so I don`t have feelings in the same way humans do, but I`m here and ready to assist you. How can I help you today?',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Align(
                alignment: AlignmentDirectional.topEnd,
                child: SizedBox(
                  width: 127,
                  height: 42,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xff284243),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          '  I feel upset',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Row(
                children: [
                  Image.asset('assets/images/robot.png', height: 36, width: 36),

                  SizedBox(
                    width: 365,
                    height: 120,
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color(0xff284243).withAlpha(10),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'I`m sorry to hear that you`re feeling upset. If you`d like, you can share what`s on your mind, and I`m here to listen and offer support or guidance if you need it. Remember, it`s okay to feel upset sometimes, and it`s important to take care of yourself.',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  SizedBox(
                    width: 329,
                    height: 60,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Color(0xff284243)),

                          color: Color(0xff284243).withAlpha(10),
                        ),
                        child: Text(
                          'write your message',
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 14),

                  SizedBox(
                    width: 60,
                    height: 60,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),

                          color: Color(0xff284243),
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/send_message.svg',
                        ),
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
