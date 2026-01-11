import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';

class QuotesView extends StatefulWidget {
  const QuotesView({super.key});

  @override
  State<QuotesView> createState() => _QuotesViewState();
}

class _QuotesViewState extends State<QuotesView> {
  bool status = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Quotes',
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
                  SvgPicture.asset('assets/icons/iconamoon_profile-thin.svg'),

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

        // body: Column(
        //   children: [
        //     Stack(
        //       children: [
        //         Image.network(
        //           'https://iso.500px.com/wp-content/uploads/2016/11/stock-photo-159533631-1500x1000.jpg',
        //           width: double.infinity,
        //           height: double.infinity,
        //           fit: BoxFit.fill,
        //         ),

        //         Center(
        //           child: Container(
        //             width: 403,
        //             height: 358,
        //             decoration: BoxDecoration(
        //               borderRadius: BorderRadius.circular(20),
        //               color: Color(0xffFFFFFFCF),
        //             ),
        //             child: Column(
        //               children: [
        //                 SvgPicture.asset(
        //                   'assets/icons/iconamoon_profile-thin.svg',
        //                   width: 50,
        //                   height: 50,
        //                   color: Color(0xff000000),
        //                 ),
        //                 SizedBox(height: 16),

        //                 Text(
        //                   '“ The only way to do \n great work is to love \n    what you do “',
        //                   style: TextStyle(
        //                     fontSize: 34,
        //                     color: Color(0xff000000),

        //                     fontWeight: FontWeight.w400,
        //                   ),
        //                 ),

        //                 Padding(
        //                   padding: const EdgeInsets.all(8.0),
        //                   child: Align(
        //                     alignment: AlignmentGeometry.centerRight,
        //                     child: Text(
        //                       '       Steve Jobs',
        //                       style: TextStyle(
        //                         fontSize: 30,

        //                         fontWeight: FontWeight.w400,
        //                       ),
        //                     ),
        //                   ),
        //                 ),

        //                 Row(
        //                   mainAxisAlignment: MainAxisAlignment.center,
        //                   children: [
        //                     Text('Copy'),
        //                     SizedBox(width: 3),
        //                     SvgPicture.asset('assets/icons/copy.svg'),
        //                   ],
        //                 ),

        //                 SizedBox(height: 140),

        //                 Align(
        //                   alignment: AlignmentGeometry.bottomRight,
        //                   child: FloatingActionButton(
        //                     backgroundColor: Color(0xff284243),
        //                     onPressed: () {},
        //                     child: Image.asset('assets/images/Vector (2).png'),
        //                   ),
        //                 ),

        //                 Spacer(),

        //                 BottomNavigationBar(
        //                   backgroundColor: Color(0xff284243),
        //                   items: [
        //                     BottomNavigationBarItem(
        //                       icon: GestureDetector(
        //                         onTap: () {
        //                           Navigator.push(
        //                             context,
        //                             MaterialPageRoute(
        //                               builder: (context) => ChatView(),
        //                             ),
        //                           );
        //                         },
        //                         child: SvgPicture.asset(
        //                           'assets/icons/ph_chats-circle-thin.svg',
        //                         ),
        //                       ),
        //                       label: 'chat',
        //                     ),

        //                     BottomNavigationBarItem(
        //                       icon: GestureDetector(
        //                         onTap: () {
        //                           Navigator.push(
        //                             context,
        //                             MaterialPageRoute(
        //                               builder: (context) => QuotesView(),
        //                             ),
        //                           );
        //                         },
        //                         child: SvgPicture.asset(
        //                           'assets/icons/iconamoon_profile-thin.svg',
        //                         ),
        //                       ),
        //                       label: 'Quotes',
        //                     ),

        //                     BottomNavigationBarItem(
        //                       icon: SvgPicture.asset(
        //                         'assets/icons/profile.svg',
        //                       ),
        //                       label: 'profile',
        //                     ),
        //                   ],
        //                 ),
        //               ],
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ],
        body: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      'https://iso.500px.com/wp-content/uploads/2016/11/stock-photo-159533631-1500x1000.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  Center(
                    child: Container(
                      width: 350,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(0xffFFFFFFF),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/iconamoon_profile-thin.svg',
                            width: 50,
                            height: 50,
                            color: Color(0xff000000),
                          ),
                          const SizedBox(height: 16),

                          const Text(
                            '“ The only way to do\n great work is to love\n what you do “',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 26),
                          ),

                          const SizedBox(height: 12),

                          const Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'Steve Jobs',
                              style: TextStyle(fontSize: 22),
                            ),
                          ),

                          const SizedBox(height: 16),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Copy'),
                              const SizedBox(width: 4),
                              SvgPicture.asset('assets/icons/copy.svg'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: FloatingActionButton(
                      backgroundColor: Color(0xff284243),
                      onPressed: () {},
                      child: Image.asset('assets/images/Vector (2).png'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xff284243),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/ph_chats-circle-thin.svg',
                color: Colors.white,
              ),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/iconamoon_profile-thin.svg',
                color: Colors.white,
              ),
              label: 'Quotes',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/profile.svg',
                color: Colors.white,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
