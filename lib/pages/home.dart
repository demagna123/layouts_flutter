import 'package:flutter/material.dart';
import 'package:layouts/pages/contact.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 13, 41, 63),
        title: Text(
          "Home",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notification_add, color: Colors.white),
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.photo_camera, color: Colors.white),
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 30,
          children: [
            Text(
              "Hi nestor",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
            ),
            SizedBox(
              width: 50,
              height: 50,

              child: ClipRRect(
                borderRadius: BorderRadius.circular(50), // ajuste le rayon
                clipBehavior: Clip.antiAlias,
                
                child: Image.asset('images/persoEcole.jpg', fit: BoxFit.cover),
              ),
            ),


            Row(
              spacing: 30,
              children: [
                Expanded(
                  child: Text(
                    "Nous sommes contents de vous revoir M. Nestor, Cliquez sur"
                    "le bouton << profil >> pour modifier votre profil",
                    style: TextStyle(),
                    // textAlign: TextAlign.center,
                    textDirection: TextDirection.ltr,
                    softWrap: true,
                  ),
                ),
                ElevatedButton(onPressed: () {}, child: Text("Profil")),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 13, 41, 63),
        foregroundColor: Colors.white,
        onPressed: () {},
        child: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ContactPage()),
            );
          },
          icon: Icon(Icons.chat),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        // backgroundColor: const Color.fromARGB(255, 228, 233, 238),
        selectedItemColor: Color.fromARGB(255, 13, 41, 63),
        unselectedItemColor: Colors.black,
        selectedLabelStyle: TextStyle(color: Color.fromARGB(255, 13, 41, 63)),
        unselectedLabelStyle: TextStyle(color: Color.fromARGB(255, 13, 41, 63)),
        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.message),

              // color: Colors.white,
            ),
            label: "Discussion",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.phone),

              // color: Colors.white,
            ),
            label: "Appels",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.group),

              // color: Colors.white,
            ),
            label: "Groupe",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.filter_tilt_shift),

              // color: Colors.white,
            ),
            label: "Statut",
          ),
        ],
      ),
    );
  }
}
