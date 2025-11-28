import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProfilePage());
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile',
          style: TextStyle(
            color: Colors.green[900],
            fontWeight: FontWeight.w900,
          ),
        ),
      backgroundColor: Colors.green[300],
      ),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(25),
                  ),
                ),
              ),
              Positioned(
                top:30 ,
                left: 50,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.green[300],
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: Colors.green[900],
                  ),
                ),
              ),
              Positioned(
                top: 50,
                left: 150,
                child:CircleAvatar(
                  backgroundColor: Colors.green[100],
                   child: Icon(
                     Icons.edit,
                     size: 20,
                     color: Colors.green[900],
                   ),
                )
              ),
              Positioned(
                bottom: 20,
                left: 140,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "AM_AN(>_<)",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "aMaNt_edu@lectur1.com",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 30),

          ListTile(
            leading: Icon(Icons.person),
            title: Text('Account'),
            onTap: () {},
          ),
          Divider(
            color: Colors.green[900],
            height: 20,
            indent: 30,
            endIndent: 10,
            thickness: 2,
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () {},
          ),
          Divider(
            color: Colors.green[900],
            height: 20,
            indent: 30,
            endIndent: 10,
            thickness: 2,
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Notifications'),
            onTap: () {},
          ),
          Divider(
            color: Colors.green[900],
            height: 20,
            indent: 30,
            endIndent: 10,
            thickness: 2,
          ),
          ListTile(
            leading: Icon(Icons.help),
            title: Text('Help & Support'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
