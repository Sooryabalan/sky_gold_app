import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: "Logout"),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // 🔻 Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.diamond, color: Colors.orangeAccent),
                        SizedBox(width: 5),
                        Text(
                          "SKY Gold & Diamonds",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: const Text("🇮🇳 India"),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.search),
                      ],
                    )
                  ],
                ),
              ),

              // 🔻 Categories
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    categoryItem(Icons.add_circle, "Add Collection"),
                    categoryItem(Icons.assessment, "Collection report"),
                  ],
                ),
              ),

              // 🔻 Carousel Banner
              // 🔻 Carousel Banner
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0), // 👈 spacing here
                child: CarouselSlider(
                  items: [
                    buildImageCard(
                      "https://images.unsplash.com/photo-1611652022419-a9419f74343d",
                      "Discover timeless artistry",
                    ),
                    buildGoldCard(),
                  ],
                  options: CarouselOptions(
                    height: 250,
                    autoPlay: false,
                    autoPlayInterval: const Duration(seconds: 9),
                    enlargeCenterPage: false,
                    viewportFraction: 1,
                    onPageChanged: (index, reason) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                  ),
                ),
              ),

              // 🔻 Dots Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [0, 1].map((i) {
                  return Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == i ? Colors.black : Colors.grey,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔻 Category Item
  Widget categoryItem(IconData icon, String title) {
    return Container(
      width: 95,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.orange.shade100,
            child: Icon(icon, color: Colors.orange),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          )
        ],
      ),
    );
  }
}

// 🔻 Image Banner Card
Widget buildImageCard(String imageUrl, String title) {
  return Container(
    width: double.infinity,
    clipBehavior: Clip.hardEdge,
    margin: EdgeInsets.zero,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      image: DecorationImage(
        image: NetworkImage(imageUrl),
        fit: BoxFit.cover,
      ),
    ),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            Colors.black.withOpacity(0.6),
            Colors.transparent
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {},
            child: const Text("SHOP NOW"),
          ),
        ],
      ),
    ),
  );
}

// 🔻 Gold Rate Card
Widget buildGoldCard() {
  String today = DateFormat('dd MMM yyyy').format(DateTime.now());

  return Container(
    width: double.infinity,
    clipBehavior: Clip.hardEdge,
    margin: EdgeInsets.zero,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      gradient: const LinearGradient(
        colors: [Colors.black, Colors.orange],
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 5,left: 20,),
            child: const Text(
              "Today's Gold Rate",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
          const SizedBox(height: 10),
          // const SizedBox(width: 30),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              today,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(top: 5,left: 20,),
            child: const Text(
              "₹6,850 / gram",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}