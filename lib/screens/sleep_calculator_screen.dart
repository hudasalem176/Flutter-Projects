import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../models/sleep_data.dart';

class SleepCalculatorScreen extends StatefulWidget {
  final String username;
  final String initialMode; // 'wake' or 'sleep'
  final bool showToggle; // للتحكم في إظهار زر التبديل

  const SleepCalculatorScreen({
    super.key,
    required this.username,
    this.initialMode = 'wake',
    this.showToggle = true,
  });

  @override
  State<SleepCalculatorScreen> createState() => _SleepCalculatorScreenState();
}

class _SleepCalculatorScreenState extends State<SleepCalculatorScreen> with SingleTickerProviderStateMixin {
  late String _mode;
  TimeOfDay _inputTime = const TimeOfDay(hour: 7, minute: 0);
  List<SleepTime> _results = [];
  bool _showResults = false;

  late final AnimationController _animationController = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  )..repeat(reverse: true);

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
    // إذا كنا في وضع "النوم الآن"، نحدث الوقت فوراً
    if (_mode == 'sleep' && !widget.showToggle) {
      _inputTime = TimeOfDay.now();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // --- Core Calculation Function ---
  List<SleepTime> _calculateSleepCycles(TimeOfDay inputTime, String type) {
    const int cycleMinutes = 90;
    const int fallAsleepMinutes = 14;
    final cycles = [3, 4, 5, 6];
    final now = DateTime.now();

    DateTime baseDate = DateTime(now.year, now.month, now.day, inputTime.hour, inputTime.minute);

    if (type == 'wake' && baseDate.isBefore(now.subtract(const Duration(minutes: 5)))) {
      baseDate = baseDate.add(const Duration(days: 1));
    }

    List<SleepTime> calculatedTimes = [];

    for (var cycleCount in cycles) {
      final totalMinutes = (cycleCount * cycleMinutes);
      final totalDuration = totalMinutes + fallAsleepMinutes;

      DateTime targetDate;

      // Logic tweak:
      // wake -> I want to wake at X, when to sleep? (Subtract)
      // sleep -> I sleep at X, when to wake? (Add)
      if (type == 'sleep') { // Calculate Wake Time
        targetDate = baseDate.add(Duration(minutes: totalMinutes + fallAsleepMinutes));
      } else { // Calculate Bedtime ('wake' mode inputs wake time)
        targetDate = baseDate.subtract(Duration(minutes: totalMinutes + fallAsleepMinutes));
      }

      final resultTime = TimeOfDay.fromDateTime(targetDate);
      final hours = totalMinutes / 60;

      String label;
      if (cycleCount >= 5 && cycleCount <= 6) {
        label = 'Recommended';
      } else if (cycleCount < 5) {
        label = 'Short';
      } else {
        label = 'Long';
      }

      calculatedTimes.add(SleepTime(
        time: resultTime,
        cycles: cycleCount,
        hours: hours,
        label: label,
      ));
    }

    calculatedTimes.sort((a, b) {
      final aMinutes = a.time.hour * 60 + a.time.minute;
      final bMinutes = b.time.hour * 60 + b.time.minute;
      return aMinutes.compareTo(bMinutes);
    });

    return calculatedTimes;
  }

  void _handleCalculate() {
    setState(() {
      _results = _calculateSleepCycles(_inputTime, _mode);
      _showResults = true;
    });
  }

  void _handleSleepNow() {
    setState(() {
      _mode = 'sleep';
      _inputTime = TimeOfDay.now();
      _results = _calculateSleepCycles(_inputTime, _mode);
      _showResults = true;
    });
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? newTime = await showTimePicker(
      context: context,
      initialTime: _inputTime,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
    if (newTime != null) {
      setState(() {
        _inputTime = newTime;
        _showResults = false;
      });
    }
  }

  // --- UI WIDGETS ---
  Widget _buildPulsingBackground() {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final double scale = 1.0 + _animationController.value * 0.1;
        final double opacity = 0.4 + _animationController.value * 0.4;

        return Stack(
          children: [
            Positioned(
              top: -50,
              left: -50,
              child: Transform.scale(
                scale: scale * 1.5,
                child: Opacity(
                  opacity: opacity * 0.4,
                  child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.indigo.shade600.withOpacity(0.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.indigo.shade600.withOpacity(0.4),
                          blurRadius: 100,
                          spreadRadius: 50,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -80,
              right: -80,
              child: Transform.rotate(
                angle: _animationController.value * 2 * math.pi,
                child: Opacity(
                  opacity: opacity * 0.5,
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.purple.shade600.withOpacity(0.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.shade600.withOpacity(0.4),
                          blurRadius: 120,
                          spreadRadius: 60,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildToggleSwitch() {
    if (!widget.showToggle) return const SizedBox.shrink(); // Hide if disabled

    final Color primaryPurple = Theme.of(context).colorScheme.primary;
    final Color darkSurface = Theme.of(context).colorScheme.surface;

    Widget buildButton(String buttonMode, IconData icon, String text) {
      final bool isSelected = _mode == buttonMode;
      return Expanded(
        child: InkWell(
          onTap: () {
            setState(() {
              _mode = buttonMode;
              _showResults = false;
            });
          },
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: isSelected ? primaryPurple : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              boxShadow: isSelected
                  ? [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 18, color: isSelected ? Colors.white : Colors.white70),
                const SizedBox(width: 8),
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: darkSurface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          buildButton('wake', Icons.wb_sunny_rounded, 'Wake Up At'),
          buildButton('sleep', Icons.bed_rounded, 'Sleep At'),
        ],
      ),
    );
  }

  Widget _buildTimeInputCard() {
    final Color darkSurface = Theme.of(context).colorScheme.surface;
    final Color primaryPurple = Theme.of(context).colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: darkSurface.withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white12),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            _mode == 'wake' ? 'I want to wake up at' : 'I plan to sleep at',
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => _selectTime(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: primaryPurple, width: 2)),
              ),
              child: Text(
                _inputTime.format(context),
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: -2,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _handleCalculate,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              backgroundColor: Colors.transparent,
              shadowColor: primaryPurple.withOpacity(0.5),
              elevation: 10,
            ).copyWith(
              overlayColor: MaterialStateProperty.all(primaryPurple.withOpacity(0.1)),
            ),
            child: Ink(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo.shade500, primaryPurple],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                constraints: const BoxConstraints(minWidth: 88.0, minHeight: 50.0),
                alignment: Alignment.center,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Calculate',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_right_alt, color: Colors.white, size: 24),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (_mode == 'sleep' && widget.showToggle)
            TextButton.icon(
              onPressed: _handleSleepNow,
              icon: Icon(Icons.star_border, size: 16, color: primaryPurple.withOpacity(0.8)),
              label: Text(
                'Going to sleep right now?',
                style: TextStyle(color: primaryPurple.withOpacity(0.8), fontSize: 13),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResultsList() {
    if (!_showResults) return Container();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Center(
            child: Text(
              'Suggested Times',
              style: TextStyle(color: Colors.white54, fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ),

        ..._results.map((res) {
          final isRecommended = res.label == 'Recommended';
          final primaryPurple = Theme.of(context).colorScheme.primary;

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isRecommended ? primaryPurple.withOpacity(0.2) : Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isRecommended ? primaryPurple.withOpacity(0.5) : Colors.white10,
                  width: 1.5,
                ),
                boxShadow: isRecommended
                    ? [
                  BoxShadow(
                    color: primaryPurple.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ]
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        res.time.format(context),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${res.cycles} cycles • ${res.hours.toStringAsFixed(1)} hours sleep',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  if (isRecommended)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.shade500.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.green.shade500.withOpacity(0.4)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.star, size: 14, color: Colors.green.shade300),
                          const SizedBox(width: 4),
                          Text(
                            'BEST',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade300,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (res.label == 'Short')
                    const Text('Possible', style: TextStyle(color: Colors.orangeAccent))
                  else if (res.label == 'Long')
                      const Text('Luxurious', style: TextStyle(color: Colors.blueAccent)),
                ],
              ),
            ),
          );
        }).toList(),
        const SizedBox(height: 40),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Note: Removed AppBar because HomeScreen will likely handle the title or we keep it clean
    return Stack(
      children: [
        _buildPulsingBackground(),
        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                if (widget.showToggle) ...[
                  const SizedBox(height: 10),
                  _buildToggleSwitch(),
                  const SizedBox(height: 30),
                ] else ...[
                  // Header for specific mode pages
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24.0),
                    child: Text(
                      _mode == 'wake' ? 'Calculate Bedtime' : 'Calculate Wake Time',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 24),
                    ),
                  )
                ],
                _buildTimeInputCard(),
                const SizedBox(height: 30),
                _buildResultsList(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}