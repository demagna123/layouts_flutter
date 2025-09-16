import 'package:flutter/material.dart';

class GroupePage extends StatelessWidget {
  GroupePage({super.key});

  final List<Groupe> contacts = [
    Groupe('Nestor', '+228 99148051'),
    Groupe('Koffi', '+228 99148051'),
    Groupe('Nene', '+228 99148051'),
    Groupe('Paul', '+228 99148051'),
    Groupe('Bernard', '+228 99148051'),
    Groupe('Norber', '+228 99148051'),
    Groupe('Rebeka', '+228 99148051'),
    Groupe('Agbozo', '+228 99148051'),
    Groupe('Agbozo', '+228 99148051'),
    Groupe('Agbozo', '+228 99148051'),
    Groupe('Agbozo', '+228 99148051'),
    Groupe('Agbozo', '+228 99148051'),
    Groupe('Agbozo', '+228 99148051'),
    Groupe('Agbozo', '+228 99148051'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          children: [
            Text("Groupe", style: TextStyle()),
            Text("${contacts.length} contacts", style: TextStyle(fontSize: 12)),
          ],
        ),

        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return TextButton(
                  onPressed: () {
                    // Action si on clique sur le contact
                    // print("Contact sélectionné : ${contact.nom}");
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    alignment: Alignment.centerLeft,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.person, color: Colors.blue),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(contact.nom, style: TextStyle(fontSize: 16)),
                          Text(
                            contact.numero,
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Groupe {
  final String nom;
  final String numero;

  Groupe(this.nom, this.numero);
}
