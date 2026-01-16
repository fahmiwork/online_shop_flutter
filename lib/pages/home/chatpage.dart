// lib/main.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ChatPage(),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, String>> messages = [];

  Future<void> kirimPertanyaan(String pertanyaan) async {
    final url = Uri.parse(
        'https://c5124e8c4b6d.ngrok-free.app/api/chat'); // Ganti dengan IP servermu

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'pertanyaan': pertanyaan}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final jawaban = data['jawaban'];

      setState(() {
        messages.add({"role": "user", "text": pertanyaan});
        messages.add({"role": "bot", "text": jawaban});
      });
      _controller.clear();
    } else {
      // ignore: avoid_print
      print("Error: ${response.body}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Chat Toko',
          style: TextStyle(color: Colors.white),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Colors.greenAccent,
            Color.fromARGB(255, 4, 31, 90)
          ])),
        ),
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.white), // warna icon putih
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                final isUser = msg['role'] == 'user';
                return Container(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: isUser
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isUser ? Colors.blue[100] : Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(msg['text']!),
                      ),
                      if (msg['role'] == 'bot' &&
                          msg['text'] ==
                              "Maaf, saya belum memiliki jawaban untuk pertanyaan itu.")
                        TextButton.icon(
                          onPressed: () {
                            final Uri waUrl = Uri.parse(
                                "https://wa.me/6285878375707?text=Halo%20Admin,%20saya%20ingin%20bertanya:%20${Uri.encodeComponent(_controller.text)}");
                            launchUrl(waUrl,
                                mode: LaunchMode.externalApplication);
                          },
                          icon: const Icon(Icons.chat, color: Colors.green),
                          label: const Text(
                            "Hubungi Admin via WhatsApp",
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(30)),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Tanyakan sesuatu...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      if (_controller.text.isNotEmpty) {
                        kirimPertanyaan(_controller.text);
                      }
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
