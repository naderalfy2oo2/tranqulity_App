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
                      Text('Delete Chat'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
