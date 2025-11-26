import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _outputController = TextEditingController();

  void _printValue() {
    _outputController.text = _inputController.text;
  }

  @override
  void dispose() {
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          TextField(
            controller: _inputController,
            decoration: const InputDecoration(
              labelText: 'أدخل النص هنا',
              border: OutlineInputBorder(),
              hintText: 'اكتب شيئاً للطباعة',
            ),
          ),
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: _printValue,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
            ),
            child: const Text(
              'اطبع في الحقل الثاني',
              style: TextStyle(fontSize: 18),
            ),
          ),
          const SizedBox(height: 30),

          TextField(
            controller: _outputController,
            readOnly: true,
            decoration: const InputDecoration(
              labelText: 'حقل النتيجة المطبوعة',
              border: OutlineInputBorder(),
            ),
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
          ),
        ],
      ),
    );
  }
}
