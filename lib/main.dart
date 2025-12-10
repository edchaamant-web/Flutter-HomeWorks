import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //ازالة الشريطة من فوق
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ); //تحويل العرض من اليمين لليسار
      },
      home: Scaffold(
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Center(
                  child: Text(
                    "Side Menu",
                    style: TextStyle(fontSize: 30, color: Colors.yellow),
                  ),
                ),
              ),
              ListTile(
                onTap: () {
                  print("Home Page");
                },
                trailing: Icon(Icons.home),
                title: Text(
                  "Home Page",
                  style: TextStyle(fontSize: 30, color: Colors.yellow),
                ),
              ),
              ListTile(
                onTap: () {
                  print("shearch Page");
                },
                trailing: Icon(Icons.search),
                title: Text(
                  "Search Page",
                  style: TextStyle(fontSize: 30, color: Colors.yellow),
                ),
              ),
              ListTile(
                onTap: () {
                  print("Logout");
                },
                trailing: Icon(Icons.logout),
                title: Text(
                  "Logout",
                  style: TextStyle(fontSize: 30, color: Colors.yellow),
                ),
              ),
            ],
          ),
        ),
        appBar: AppBar(
          title: Text("Welcome! (o_o)"),
          backgroundColor: Colors.blue,
          centerTitle: true,
          actions: [
            PopupMenuButton(
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: Text(
                    "Comunication",
                    style: TextStyle(fontSize: 30, color: Colors.yellow),
                  ),
                  onTap: () {
                    print("Comunication");
                  },
                ),
                PopupMenuItem(
                  child: Text(
                    "Help",
                    style: TextStyle(fontSize: 30, color: Colors.yellow),
                  ),
                  onTap: () {
                    print("Help");
                  },
                ),
                PopupMenuItem(
                  child: Text(
                    "Settings",
                    style: TextStyle(fontSize: 30, color: Colors.yellow),
                  ),
                  onTap: () {
                    print("Settings");
                  },
                ),
              ],
            ),
          ],
        ),
        body: Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    print("I am Amat Al-rhman Bajubeer");
                  },
                  child: Text("Press Here"),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Column(
                        children: [
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "(-_-) !I hope you are vrey fine",
                            style: TextStyle(fontSize: 30),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                          Text(
                            "?  Hello World! How are you today (-_-)",
                            style: TextStyle(fontSize: 30),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
