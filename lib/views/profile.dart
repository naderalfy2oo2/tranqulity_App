import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:tranqulity_app/views/change_Password.dart';
import 'package:tranqulity_app/views/chat.dart';
import 'package:tranqulity_app/views/quotes.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool status = false;
  String? gender;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Ptofile',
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
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                alignment: AlignmentGeometry.topCenter,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Align(
                      alignment: AlignmentGeometry.topCenter,
                      child: Image.asset('assets/images/img.png'),
                    ),
                  ),

                  Positioned(
                    top: 100,
                    // bottom: 80,
                    right: 130,
                    child: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xff284243),
                      ),
                      child: Image.asset('assets/images/edit.png'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 34),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Sara',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: '01234567890',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),

              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 185,
                      height: 60,
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: '22',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 12),

                  SizedBox(
                    width: 185,
                    height: 60,
                    child: DropdownButtonFormField<String>(
                      value: gender,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      hint: Text('Gender'),
                      icon: Icon(Icons.keyboard_arrow_down),
                      items: const [
                        DropdownMenuItem(value: 'male', child: Text('male')),
                        DropdownMenuItem(
                          value: 'female',
                          child: Text('female'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          gender = value;
                        });
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(
                width: 382,
                height: 60,

                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Color(0xff284243)),
                    shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  onPressed: () {},
                  child: Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 21),

              Row(
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangePasswordView(),
                        ),
                      );
                    },
                    child: Text(
                      'change Password',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),

                  SizedBox(width: 221),
                  Image.asset('assets/images/edit.png', color: Colors.black),
                ],
              ),

              SizedBox(height: 150),

              Align(
                alignment: AlignmentGeometry.bottomRight,
                child: FloatingActionButton(
                  backgroundColor: Color(0xff284243),
                  onPressed: () {},
                  child: Image.asset('assets/images/Vector (2).png'),
                ),
              ),

              SizedBox(height: 100),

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
      ),
    );
  }
}
