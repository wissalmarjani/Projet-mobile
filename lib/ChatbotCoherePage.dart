import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ChatbotCoherePage extends StatefulWidget {
  @override
  _ChatbotCoherePageState createState() => _ChatbotCoherePageState();
}

class _ChatbotCoherePageState extends State<ChatbotCoherePage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];

  // Conservez votre clé ici
  final String cohereApiKey = "";

  Future<void> sendMessage(String message) async {
    setState(() {
      _messages.add({'role': 'user', 'text': message});
    });
    _controller.clear();

    try {
      final response = await http.post(
        Uri.parse("https://api.cohere.ai/v1/chat"),
        headers: {
          'Authorization': 'Bearer $cohereApiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          // 🚀 CORRECTION : Utilisation du modèle 'command-a-03-2025', le plus récent pour le chat
          "model": "command-a-03-2025",
          "message": message,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Accès correct au texte de la réponse (champ 'text' pour /v1/chat)
        final String botText = data['text'] ?? 'Erreur: Réponse Bot vide.';

        setState(() {
          _messages.add({'role': 'bot', 'text': botText});
        });
      } else {
        // Code de débogage pour afficher le problème exact en cas d'erreur API
        print('Cohere Status Code: ${response.statusCode}');
        print('Cohere Response Body: ${response.body}');

        String errorDetail = 'Erreur serveur (code: ${response.statusCode}).';
        try {
          final errorData = jsonDecode(response.body);
          if (errorData.containsKey('message')) {
            errorDetail = errorData['message'];
          }
        } catch (e) {
          // Le corps n'est pas en JSON
        }

        setState(() {
          _messages.add({
            'role': 'bot',
            'text': '🚫 Erreur API (${response.statusCode}): $errorDetail'
          });
        });
      }
    } catch (e) {
      // Pour les erreurs de connexion réseau
      setState(() {
        _messages.add({
          'role': 'bot',
          'text':
              '❌ Impossible de joindre le serveur. Vérifiez votre connexion.'
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chatbot Cohere")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment: message['role'] == 'user'
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      color: message['role'] == 'user'
                          ? Colors.blue[200]
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(message['text']!),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Écrire un message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    if (_controller.text.trim().isNotEmpty) {
                      sendMessage(_controller.text.trim());
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
