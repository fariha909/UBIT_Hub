import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: EdgeInsets.all(16.0), // ✅ adds padding everywhere
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            SizedBox(height: 50),

            Text(
              "UBIT Hub",
              style: TextStyle(
                color: Color.fromRGBO(30, 58, 138, 1),
                fontWeight: FontWeight.w800,
                fontSize: 28,
              ),
            ),
            SizedBox(height: 20),

            // Settings
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: () {},
            ),

            // About
            ListTile(
              leading: Icon(Icons.info),
              title: Text("About"),
              onTap: () {},
            ),

            Spacer(),

            // Log Out
            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Log Out"),
              onTap: () {
                Navigator.pop(context); // close drawer first
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("Sign out?"),
                    content: Text(
                      "Are you sure you want to end your session? "
                      "You'll need to sign back in to access your account.",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context), // close dialog
                        child: Text("No, stay"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context); // close dialog
                          Navigator.pushReplacementNamed(context, '/login');
                        },
                        child: Text("Yes, sign out"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
