import 'package:flutter/material.dart';
import 'package:project/screens/app_drawer.dart';

class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "UBIT Hub",
              style: TextStyle(
                color: Color.fromRGBO(30, 58, 138, 1),
                fontWeight: FontWeight.w800,
              ),
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          ],
        ),
        actions: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color.fromRGBO(13, 71, 161, 1),
              borderRadius: BorderRadius.circular(100),
            ),
            alignment: Alignment.center,
            child: Text(
              'JD',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      drawer: AppDrawer(),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome text
            Text(
              "Welcome, Jordan",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(0, 49, 120, 1),
              ),
            ),
            SizedBox(height: 2),
            Text(
              "Your academic architect dashboard is ready.",
              style: TextStyle(
                color: Color.fromRGBO(67, 70, 82, 1),
                fontSize: 16,
              ),
            ),
            SizedBox(height: 16),

            // GPA & Next Class Row
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 140,
                    padding: EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("CURRENT GPA", style: TextStyle(fontSize: 12)),
                        SizedBox(height: 30),
                        Text(
                          "3.82",
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 30,
                            color: Color.fromRGBO(0, 49, 120, 1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(25),
                    height: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color.fromRGBO(13, 71, 161, 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "NEXT CLASS",
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                        SizedBox(height: 24),
                        Text(
                          "CS 401",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "10:30 AM • Hall B",
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),

            // Campus News Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Campus News",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "View All",
                    style: TextStyle(color: Color.fromRGBO(0, 49, 120, 1)),
                  ),
                ),
              ],
            ),

            // Featured News
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  child: Image.asset('assets/images/uni.png'),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(13, 71, 161, 1),
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(100),
                        right: Radius.circular(100),
                      ),
                    ),
                    child: Text(
                      'FEATURED',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(209, 225, 244, 1),
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(100),
                        right: Radius.circular(100),
                      ),
                    ),
                    child: Text(
                      'ACADEMIC',
                      style: TextStyle(
                        color: Color.fromRGBO(85, 100, 116, 1),
                        fontWeight: FontWeight.w700,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'New Research Grant Awarded to Engineering Faculty',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'The \$2.4M grant will fund sustainable energy initiatives across the campus for t…',
                    style: TextStyle(color: Color.fromRGBO(67, 70, 82, 1)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // News Tiles
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  NewsTile(
                    image: 'assets/images/first.png',
                    title: 'Registration for Fall …',
                    subtitle: 'Check your enrollment window in the portal.',
                  ),
                  SizedBox(height: 20),
                  NewsTile(
                    image: 'assets/images/third.png',
                    title: 'Annual Career Fair: 5…',
                    subtitle:
                        'Prepare your digital portfolio for next Tuesday.',
                  ),
                  SizedBox(height: 20),
                  NewsTile(
                    image: 'assets/images/second.png',
                    title: 'AI & Ethics Workshop...',
                    subtitle:
                        'Join the philosophy and tech departments this Friday.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              Color.fromRGBO(0, 49, 120, 1),
              Color.fromRGBO(13, 71, 161, 1),
            ],
          ),
        ),
        child: RawMaterialButton(
          onPressed: () {},
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}

class NewsTile extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const NewsTile({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(image, width: 60, height: 60, fit: BoxFit.cover),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        Icon(Icons.arrow_forward_ios, size: 16),
      ],
    );
  }
}
