import 'package:flutter/material.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      child: MediaQuery.removePadding(
        context: context,
        child: ListView(
          padding: EdgeInsets.all(6),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green[300],
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black38,
                      blurRadius: 2,
                      offset: Offset(0, 4))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                    ),
                    child: const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Saad Sinan",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "saad@example.com",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: Icon(
                Icons.map,
                color: Colors.blueGrey,
              ),
              title: Text("My Orders"),
              onTap: () {
                Navigator.pushNamed(context, '/orders');
              },
            ),
            ListTile(
              leading: Icon(
                Icons.wallet,
                color: Colors.blueGrey,
              ),
              title: Text(" Wallet"),
              onTap: () {
                Navigator.pushNamed(context, '/wallet');
              },
            ),
            ListTile(
              leading: Icon(
                Icons.settings_outlined,
                color: Colors.blueGrey,
              ),
              title: Text(" Settings"),
              onTap: () {
                Navigator.pushNamed(context, '/settings');
              },
            ),
            SizedBox(
              height: 350,
            ),
            ListTile(
              leading: Icon(
                Icons.info_outline,
                color: Colors.blueGrey,
              ),
              title: Text(" About"),
              onTap: () {
                Navigator.pushNamed(context, '/about');
              },
            ),
          ],
        ),
      ),
    );
  }
}
