import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المسبحة',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 22, 161, 69),
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'المسبحة'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter0 = 0;
  int _counter1 = 0;
  int _counter2 = 0;
  void restart() {
    setState(() {
      _counter0 = 0;
      _counter1 = 0;
      _counter2 = 0;
    });
  }

  void _incrementCounter0() {
    setState(() {
      _counter0++;
    });
  }

  void _incrementCounter1() {
    setState(() {
      _counter1++;
    });
  }

  void _incrementCounter2() {
    setState(() {
      _counter2++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 164, 245, 164),
      appBar: AppBar(
        toolbarHeight: 70,
        title: const Text(
          'المسبحة',

          style: TextStyle(
            color: Colors.white,
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.green.shade900,
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "سبحان الله",
              style: TextStyle(
                color: Color.fromARGB(255, 29, 105, 32),
                fontSize: 45,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),

            ElevatedButton(
              onPressed: _incrementCounter0,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(
                  255,
                  23,
                  151,
                  72,
                ), // لون الخلفية
                foregroundColor: Colors.white, // لون النص
                minimumSize: const Size(300, 70),
              ),
              child: Text(
                "$_counter0",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              "الحمد لله",
              style: TextStyle(
                color: Color.fromARGB(255, 29, 105, 32),
                fontSize: 45,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 2),

            ElevatedButton(
              onPressed: _incrementCounter1,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(
                  255,
                  23,
                  151,
                  72,
                ), // لون الخلفية
                foregroundColor: Colors.white, // لون النص
                minimumSize: const Size(300, 70),
              ),
              child: Text(
                "$_counter1",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              "الله أكبر",
              style: TextStyle(
                color: Color.fromARGB(255, 29, 105, 32),
                fontSize: 45,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 2),

            ElevatedButton(
              onPressed: _incrementCounter2,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(
                  255,
                  23,
                  151,
                  72,
                ), // لون الخلفية
                foregroundColor: Colors.white, // لون النص
                minimumSize: const Size(300, 70),
              ),
              child: Text(
                "$_counter2",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: restart,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(
                  255,
                  32,
                  155,
                  79,
                ), // لون الخلفية
                foregroundColor: Colors.white, // لون النص
                minimumSize: const Size(120, 50),
              ),
              child: Text(
                "إعادة",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Times New Roman',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
