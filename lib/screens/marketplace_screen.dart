import 'package:flutter/material.dart';
import 'package:project/screens/app_drawer.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              Color.fromRGBO(0, 49, 120, 1),
              Color.fromRGBO(13, 71, 161, 1),
            ],
          ),
        ),
        child: Text(
          '+ Sell Item',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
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
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none)),
        ],
      ),
      drawer: AppDrawer(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CAMPUS ECONOMY',
                style: TextStyle(
                  fontSize: 12,
                  color: Color.fromRGBO(0, 49, 120, 1),
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Marketplace",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Chip(
                    label: Text("428 Items"),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    backgroundColor: Color.fromRGBO(
                      209,
                      225,
                      244,
                      1,
                    ), // optional
                  ),
                ],
              ),

              SizedBox(height: 12),

              /// Tabs
              Row(
                children: [
                  CategoryChip(title: "All Items", isSelected: true),
                  CategoryChip(title: "Textbooks"),
                  CategoryChip(title: "Laptops"),
                ],
              ),

              SizedBox(height: 16),

              /// Grid Items
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                  children: [
                    ProductCard(
                      image: 'assets/images/book.png',
                      price: "\$45.00",
                      tag: "LIKE NEW",
                      title: "Fundamentals of Algorithms",
                      subtitle: "Computer Science Dept.",
                    ),
                    ProductCard(
                      image: 'assets/images/laptop.png',
                      price: "\$850.00",
                      tag: "2023 MODEL",
                      title: "MacBook Pro 14” M1",
                      subtitle: "Tech & Gadgets",
                    ),
                    ProductCard(
                      image: 'assets/images/books.png',
                      price: "\$25.00",
                      tag: "ANNOTATED",
                      title: "Modern Sociology Vol. 1",
                      subtitle: "Social Sciences",
                    ),
                    ProductCard(
                      image: 'assets/images/keyboard.png',
                      price: "\$65.00",
                      tag: "WIRELESS",
                      title: "Mechanical Keyboard",
                      subtitle: "Accessories",
                    ),
                    ProductCard(
                      image: 'assets/images/watch.png',
                      price: "\$120.00",
                      tag: "UNBOXED",
                      title: "Smartwatch Series 6",
                      subtitle: "Wearables",
                    ),
                    ProductCard(
                      image: 'assets/images/calculator.png',
                      price: "\$15.00",
                      tag: "Essential",
                      title: "Graphing Calculator",
                      subtitle: "Mathematics",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String image;
  final String price;
  final String tag;
  final String title;
  final String subtitle;

  const ProductCard({
    super.key,
    required this.image,
    required this.price,
    required this.tag,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Image Section
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                /// Price Tag
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(13, 71, 161, 0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      price,
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),

                /// Bottom Tag
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(255, 255, 255, 0.8),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      tag,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        color: Color.fromRGBO(0, 49, 120, 1),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// Text Section
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String title;
  final bool isSelected;

  const CategoryChip({super.key, required this.title, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(title),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        backgroundColor: isSelected
            ? Color.fromRGBO(13, 71, 161, 1)
            : Colors.grey[300],
        labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
      ),
    );
  }
}
