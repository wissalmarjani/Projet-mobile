import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GlobalHeader extends StatelessWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize;

  GlobalHeader({Key? key})
      : preferredSize = const Size.fromHeight(70.0),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white, // 🤍 Header blanc
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // 1. ----- BOUTON MENU (Maintenant à gauche) -----
            IconButton(
              icon: Icon(Icons.menu, color: Colors.black),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),

            SizedBox(width: 12),

            // 2. ----- PHOTO (À côté du bouton) -----
            CircleAvatar(
              radius: 22,
              backgroundImage: user?.photoURL != null
                  ? NetworkImage(user!.photoURL!)
                  : const AssetImage("images/woman.png") as ImageProvider,
            ),

            SizedBox(width: 12),

            // 3. ----- NOM + EMAIL (À côté de la photo) -----
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  user?.displayName ?? "Utilisateur",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  user?.email ?? "Email inconnu",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),

            // 4. ----- SPACER (Pousse les éléments à gauche) -----
            Spacer(),

            // Note: Si vous aviez d'autres icônes à droite, elles seraient placées ici.
          ],
        ),
      ),
    );
  }
}
