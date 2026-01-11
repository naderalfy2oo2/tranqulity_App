import 'package:flutter/material.dart';

import 'package:tranqulity_app/views/reply_chat.dart';

void main() {
  runApp(TranqulityApp());
}

class TranqulityApp extends StatelessWidget {
  const TranqulityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ReplyChatView(),
    );
  }
}
