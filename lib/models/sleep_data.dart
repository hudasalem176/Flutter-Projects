import 'package:flutter/material.dart';

class SleepTime {
  final TimeOfDay time;
  final int cycles;
  final double hours;
  final String label;

  SleepTime({
    required this.time,
    required this.cycles,
    required this.hours,
    required this.label,
  });
}