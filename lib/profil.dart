import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return Center(child: Text("Aucun utilisateur connecté"));
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage("images/woman.png"),
          ),
          SizedBox(height: 20),
          Text(
            user.email ?? "",
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}
