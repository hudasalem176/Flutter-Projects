import 'package:flutter/material.dart';
import 'SebhaScreen.dart';

void main() {
  runApp(const MySebhaApp());
}

class MySebhaApp extends StatelessWidget {
  const MySebhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SebhaScreen(),
    );
  }
}
