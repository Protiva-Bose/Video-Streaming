import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_streaming/video_screen.dart';

import 'animation.dart';
import 'audio_streaming/screen.dart';
import 'hard_ui_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoadingScreen(),
    );
  }
}
