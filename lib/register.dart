import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Nouveau contrôleur pour le nom d'utilisateur
  final username = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();

  Future<void> register() async {
    final String enteredUsername = username.text.trim();

    if (enteredUsername.isEmpty) {
      Fluttertoast.showToast(msg: "Veuillez entrer un nom d'utilisateur");
      return;
    }

    if (password.text != confirm.text) {
      Fluttertoast.showToast(msg: "Les mots de passe ne correspondent pas");
      return;
    }

    try {
      // 1. Créer l'utilisateur avec email et mot de passe
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      // 2. Mettre à jour le profil de l'utilisateur avec le nom d'utilisateur
      User? newUser = userCredential.user;
      if (newUser != null) {
        await newUser.updateDisplayName(enteredUsername);
        // Recharger l'utilisateur pour que displayName soit immédiatement disponible
        await newUser.reload();
      }

      Fluttertoast.showToast(
          msg: "Compte créé et nom d'utilisateur enregistré !");
      Navigator.pop(context); // Retour à la page de connexion
    } on FirebaseAuthException catch (e) {
      String message;
      if (e.code == 'weak-password') {
        message = 'Le mot de passe est trop faible.';
      } else if (e.code == 'email-already-in-use') {
        message = 'Cet email est déjà utilisé pour un autre compte.';
      } else {
        message = 'Erreur : ${e.message}';
      }
      Fluttertoast.showToast(msg: message);
    } catch (e) {
      Fluttertoast.showToast(msg: "Erreur inattendue : $e");
    }
  }

  // N'oubliez pas de disposer des contrôleurs quand l'état est retiré
  @override
  void dispose() {
    username.dispose();
    email.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // J'ai aussi légèrement amélioré le style de l'AppBar pour correspondre
    // au style transparent de LoginPage (puisque c'est une page d'authentification).
    return Scaffold(
      appBar: AppBar(
        title: Text("Inscription"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // --- NOUVEAU CHAMP : Nom d'utilisateur ---
            TextField(
                controller: username,
                decoration: InputDecoration(
                  labelText: "Nom d'utilisateur",
                  border: OutlineInputBorder(),
                )),
            SizedBox(height: 15),

            // --- CHAMPS EXISTANTS ---
            TextField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                )),
            SizedBox(height: 15),
            TextField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Mot de passe",
                  border: OutlineInputBorder(),
                )),
            SizedBox(height: 15),
            TextField(
                controller: confirm,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Confirmer mot de passe",
                  border: OutlineInputBorder(),
                )),
            SizedBox(height: 30),

            ElevatedButton(onPressed: register, child: Text("S'inscrire"))
          ],
        ),
      ),
    );
  }
}
