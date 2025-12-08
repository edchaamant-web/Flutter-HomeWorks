import 'package:flutter/material.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'SingUp.dart';
import 'LogIn.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Directory appSupport = await getApplicationSupportDirectory();
  File loginFile = File('${appSupport.path}/Login.txt');

  bool exists = await loginFile.exists();

  runApp(MyApp(startWithLogin: exists));
}

class MyApp extends StatelessWidget {
  final bool startWithLogin;
  const MyApp({super.key, required this.startWithLogin});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🎨 --- الثيم الأخضر ---
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,

        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 25),
            textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green.shade300),
          ),
          labelStyle: TextStyle(color: Colors.green),
        ),
      ),

      home: startWithLogin ? LoginPage() : SignUpPage(),
    );
  }
}
