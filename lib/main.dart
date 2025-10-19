import 'package:flutter/material.dart';
import 'login/welcome.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const welcome(),
    ),
  );
}