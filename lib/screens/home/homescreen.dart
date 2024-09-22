import 'package:flutter/material.dart';

import 'components/menu_option.dart';

class HomeScreen extends StatelessWidget {
  static const String id = "home";
  HomeScreen({super.key});

  final List<Map<String, dynamic>> verticalCards = List.generate(5, (index) => {
    "title": "Category ${index + 1}",
    "cards": List.generate(4, (subIndex) => {
      "title": "Card ${subIndex + 1}",
      "subtitle": "Subtitle ${subIndex + 1}",
      "image": "https://picsum.photos/500/300?random=${index * 4 + subIndex}"
    })
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Making a difference\nOne experience at a time",
            style: TextStyle(fontSize: 16)),
        centerTitle: false,
        actions: [
          IconButton(icon: const Icon(Icons.menu), onPressed: () {
             Navigator.of(context).push(MaterialPageRoute(
                builder: (context) =>  MenuScreen(),
             ));
            }
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: verticalCards.length,
        itemBuilder: (context, index) => _buildVerticalCard(verticalCards[index]),
      ),
    );
  }

  Widget _buildVerticalCard(Map<String, dynamic> categoryData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            categoryData["title"],
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: PageController(viewportFraction: 0.85),
            itemCount: categoryData["cards"].length,
            itemBuilder: (context, index) => _buildHorizontalCard(categoryData["cards"][index]),
          ),
        ),
      ],
    );
  }

  Widget _buildHorizontalCard(Map<String, String> cardData) {
    return Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: NetworkImage(cardData["image"]!),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 16,
              left: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cardData["title"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    cardData["subtitle"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}