import 'package:flutter/material.dart';

class Chat extends StatelessWidget {
  final String title;
  final String numero;
  const Chat({super.key, required this.title, required this.numero});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: const Color.fromARGB(255, 13, 41, 63),
        title: Row(
          children: [
            Icon(Icons.person, color: Colors.black),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: TextStyle(color: Colors.black, fontSize: 18),
                overflow:
                    TextOverflow.ellipsis, // Pour éviter que le texte déborde
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.video_call, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.phone, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.black),
          ),
          
        ],

      ),
    );
  }
}
