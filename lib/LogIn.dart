import 'package:flutter/material.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'secondpage.dart';
import 'SingUp.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userController = TextEditingController();
  final passController = TextEditingController();

  Future<void> loginUser() async {
    Directory appSupport = await getApplicationSupportDirectory();
    File loginFile = File('${appSupport.path}/Login.txt');

    if (!await loginFile.exists()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login file not found!")));
      return;
    }

    List<String> lines = await loginFile.readAsLines();

    bool found = false;
    for (var line in lines) {
      List<String> parts = line.split(',');
      if (parts.length == 2) {
        if (parts[0] == userController.text &&
            parts[1] == passController.text) {
          found = true;
          break;
        }
      }
    }

    if (found) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => SecondPage(name: userController.text),
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Incorrect username or password")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: userController,
              decoration: InputDecoration(labelText: "Username"),
            ),
            SizedBox(height: 20),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: loginUser, child: Text("Login Now")),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Create new account"),
              onPressed: () {
                setState(() {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpPage()),
                  );
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
