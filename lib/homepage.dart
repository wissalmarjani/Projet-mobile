import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'widgets/global_header.dart';
import 'ChatbotCoherePage.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      // --- HEADER MISE À JOUR ---
      // Utilisation du GlobalHeader comme AppBar, sans couleur de fond.
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70.0), // La même taille que GlobalHeader
        child: GlobalHeader(), // Utilise votre header dynamique et blanc
      ),
      // Le contenu du corps reste centré, mais le message est mis à jour
      // pour correspondre à l'absence de menu en bas (selon l'image).
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "Bienvenue !",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              "Explorez votre application via le menu latéral.", // Changement de texte
              style: TextStyle(fontSize: 18),
            )
          ],
        ),
      ),
      // --- DRAWER (MENU LATÉRAL) CONSERVÉ ---
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundImage: user?.photoURL != null
                    ? NetworkImage(user!.photoURL!)
                    : const AssetImage("images/woman.png") as ImageProvider,
              ),
              accountName: Text(user?.displayName ?? "Utilisateur"),
              accountEmail: Text(user?.email ?? "Email inconnu"),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Page Settings à créer")),
                );
              },
            ),
            // DANS LE FICHIER homepage.dart

            ListTile(
              leading: const Icon(Icons.smart_toy),
              title: const Text("Chatbot IA"),
              onTap: () {
                Navigator.pop(context); // 1. Ferme le menu latéral

                // 2. 🌟 Maintenant, nous naviguons réellement vers la page :
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ChatbotCoherePage(), // On va sur la page ChatbotCoherePage
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacementNamed(context, "/login");
              },
            ),
          ],
        ),
      ),
      // --- BOTTOM NAVIGATION BAR (Menu du bas) RETIRÉ
      // Le composant BottomNavigationBar ou son équivalent a été retiré ici.
    );
  }
}
