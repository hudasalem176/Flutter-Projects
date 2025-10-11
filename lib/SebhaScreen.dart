import 'package:flutter/material.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
//عشان عند اضافه نص جديد يتم بناء ويدجت بدون تكرار الكود
  final List<String> tasbeehList = [
    "الحمد لله",
    "سبحان الله",
    "الله أكبر"
  ];

  late List<int> counters;

  @override
  void initState() {
    super.initState();
    counters = List.filled(tasbeehList.length, 0);
  }
//داله ليناء ويدجت كل تسبيحه
  Widget buildTasbeehItem(String text, int index) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              text,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '${counters[index]}',
              style: const TextStyle(fontSize: 30, color: Colors.purple),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counters[index]++;
                });
              },
              child: const Text('سَبِّح'),
            ),
          ],
        ),
      ),
    );
  }

  void resetAll() {
    setState(() {
      counters = List.filled(tasbeehList.length, 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('السبحة الإلكترونية'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: tasbeehList.length,
              itemBuilder: (context, index) {
                return buildTasbeehItem(tasbeehList[index], index);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: resetAll,
              child: const Text(
                'تصفير الكل',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
