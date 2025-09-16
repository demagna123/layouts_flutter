import 'package:flutter/material.dart';
import 'package:layouts/pages/chat.dart';
import 'package:layouts/pages/groupe.dart';

class ContactPage extends StatelessWidget {
  ContactPage({super.key});

  final List<Contact> contacts = [
    Contact('Nestor', '+228 99148051'),
    Contact('Koffi', '+228 99148051'),
    Contact('Nene', '+228 99148051'),
    Contact('Paul', '+228 99148051'),
    Contact('Bernard', '+228 99148051'),
    Contact('Norber', '+228 99148051'),
    Contact('Rebeka', '+228 99148051'),
    Contact('Agbozo', '+228 99148051'),
    Contact('Agbozo', '+228 99148051'),
    Contact('Agbozo', '+228 99148051'),
    Contact('Agbozo', '+228 99148051'),
    Contact('Agbozo', '+228 99148051'),
    Contact('Agbozo', '+228 99148051'),
    Contact('Agbozo', '+228 99148051'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          children: [
            Text("Selctionner un contact", style: TextStyle()),
            Text("${contacts.length} contacts", style: TextStyle(fontSize: 12)),
          ],
        ),

        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      body: Column(
        children: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GroupePage()),
              );
            },
            child: Row(
              children: [
                SizedBox(width: 10),
                Icon(Icons.group_add),
                SizedBox(width: 10),
                Text("Nouveau groupe"),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Row(
              children: [
                SizedBox(width: 10),
                Icon(Icons.group),
                SizedBox(width: 10),
                Text("Nouveau contact"),
                SizedBox(width: 120),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.qr_code),
                  color: Colors.black,
                  style: ButtonStyle(),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return TextButton(
                  onPressed: () {
                    Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Chat(title: contact.nom, numero: contact.numero,)),
              );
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

class Contact {
  final String nom;
  final String numero;

  Contact(this.nom, this.numero);
}
