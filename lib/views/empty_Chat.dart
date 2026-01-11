import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:tranqulity_app/views/assistant.dart';
import 'package:tranqulity_app/views/chat.dart';
import 'package:tranqulity_app/views/profile.dart';
import 'package:tranqulity_app/views/quotes.dart';

class EmptyChatView extends StatefulWidget {
  const EmptyChatView({super.key});

  @override
  State<EmptyChatView> createState() => _EmptyChatViewState();
}

class _EmptyChatViewState extends State<EmptyChatView> {
  bool status = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Chats',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
        ),
        drawer: Drawer(
          //backgroundColor: Colors.amber,
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 286,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xff284243),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/img.png'),
                      SizedBox(height: 17),
                      Text(
                        'Sara',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        '01027545631',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 43),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 43),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset('assets/icons/ic_outline-info.svg'),

                  SizedBox(width: 4),

                  Text('About Us', style: TextStyle(color: Colors.black)),
                ],
              ),

              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    'assets/icons/material-symbols-light_star-rate-outline.svg',
                  ),

                  SizedBox(width: 4),

                  Text('Rate Our App', style: TextStyle(color: Colors.black)),
                ],
              ),

              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset('assets/icons/iconoir_suggestion.svg'),

                  SizedBox(width: 4),

                  Text('Suggestions', style: TextStyle(color: Colors.black)),
                ],
              ),

              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset('assets/icons/Subtract.svg'),

                  SizedBox(width: 4),

                  Text(
                    'Enable Easy Login',
                    style: TextStyle(color: Colors.black),
                  ),

                  Spacer(),

                  Container(
                    child: FlutterSwitch(
                      width: 70,
                      height: 40,
                      valueFontSize: 100,
                      toggleSize: 20,
                      value: status,
                      borderRadius: 30.0,
                      padding: 10,
                      showOnOff: false,
                      onToggle: (val) {
                        setState(() {
                          status = val;
                        });
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset('assets/icons/logout.svg'),

                  SizedBox(width: 4),

                  Text('Logout', style: TextStyle(color: Color(0xffF60000))),
                ],
              ),

              SizedBox(height: 16),
            ],
          ),
        ),
        body: Column(
          // crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            SizedBox(height: 190),
            Center(
              child: Image.asset('assets/images/ph_chats-circle-light.png'),
            ),

            SizedBox(height: 8),

            Text(
              'You don’t have any Chats yet.',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 150),

            Align(
              alignment: AlignmentGeometry.bottomRight,
              child: FloatingActionButton(
                backgroundColor: Color(0xff284243),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AssistantView()),
                  );
                },
                child: Image.asset('assets/images/Vector (2).png'),
              ),
            ),

            Spacer(),

            BottomNavigationBar(
              backgroundColor: Color(0xff284243),
              items: [
                BottomNavigationBarItem(
                  icon: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ChatView()),
                      );
                    },
                    child: SvgPicture.asset(
                      'assets/icons/ph_chats-circle-thin.svg',
                    ),
                  ),
                  label: 'chat',
                ),

                BottomNavigationBarItem(
                  icon: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QuotesView()),
                      );
                    },
                    child: SvgPicture.asset(
                      'assets/icons/iconamoon_profile-thin.svg',
                    ),
                  ),
                  label: 'Quotes',
                ),

                BottomNavigationBarItem(
                  icon: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProfileView()),
                      );
                    },
                    child: SvgPicture.asset('assets/icons/profile.svg'),
                  ),
                  label: 'profile',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
