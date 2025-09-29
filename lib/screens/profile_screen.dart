import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
          icon: Icon(Icons.ac_unit),
        ),
        title: Text("ProfileScreen"),
      ),
      drawer: Drawer(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 100, bottom: 20),
                child: CircleAvatar(maxRadius: 100),
              ),
              Text("Abdelrhaman"),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("logout"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
