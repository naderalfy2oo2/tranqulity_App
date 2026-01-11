import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:tranqulity_app/views/quotes.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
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
          children: [
            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(4),
                  padding: EdgeInsets.all(2),
                  //width: double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 165, 206, 207),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Color(0xff000000)),
                  ),

                  child: Row(
                    children: [
                      Row(
                        children: [
                          Text('About Work'),
                          SizedBox(width: 210),
                          Text('10/12/2021'),
                        ],
                      ),
                      SizedBox(width: 11),
                    ],
                  ),
                ),
                Image.asset('assets/images/uiw_delete.png'),
              ],
            ),

            SizedBox(height: 16),

            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(4),
                  padding: EdgeInsets.all(2),
                  //width: double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 165, 206, 207),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Color(0xff000000)),
                  ),

                  child: Row(
                    children: [
                      Row(
                        children: [
                          Text('About My Family'),
                          SizedBox(width: 190),
                          Text('10/12/2021'),
                        ],
                      ),
                      SizedBox(width: 11),
                    ],
                  ),
                ),
                Image.asset('assets/images/uiw_delete.png'),
              ],
            ),

            SizedBox(height: 16),

            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(4),
                  padding: EdgeInsets.all(2),
                  //width: double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 165, 206, 207),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Color(0xff000000)),
                  ),

                  child: Row(
                    children: [
                      Row(
                        children: [
                          Text('My self'),
                          SizedBox(width: 250),
                          Text('10/12/2021'),
                        ],
                      ),
                      SizedBox(width: 11),
                    ],
                  ),
                ),
                Image.asset('assets/images/uiw_delete.png'),
              ],
            ),

            SizedBox(height: 310),

            Align(
              alignment: AlignmentGeometry.bottomRight,
              child: FloatingActionButton(
                backgroundColor: Color(0xff284243),
                onPressed: () {},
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
                  icon: SvgPicture.asset('assets/icons/profile.svg'),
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
