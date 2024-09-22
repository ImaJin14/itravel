import 'package:flutter/material.dart';
import 'package:itravel/screens/profile/settings/profilescreen.dart';


import 'activity/activity.dart';
import 'benefits/benefits.dart';

class ProfileScreen extends StatelessWidget {
  static const String id = "profile";
  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileSettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileCard(),
              SizedBox(height: 20),
              PointsSection(),
              SizedBox(height: 20),
              StudentTravelAwards(),
              SizedBox(height: 20),
              ActivityBenefitsRow(),
              SizedBox(height: 20),
              SizedBox(
                height: 200,
                child: PageViewCards(key: ValueKey('pageViewCards'),
                    cardData : [
                      {"title": "Card 1", "image": "https://th.bing.com/th/id/R.1d0a320e484ce5d3de92265b679e965c?rik=bfEMsnUO5zdU9A&pid=ImgRaw&r=0"},
                      {"title": "Card 2", "image": "https://th.bing.com/th/id/R.1d0a320e484ce5d3de92265b679e965c?rik=bfEMsnUO5zdU9A&pid=ImgRaw&r=0"},
                      {"title": "Card 3", "image": "https://th.bing.com/th/id/R.1d0a320e484ce5d3de92265b679e965c?rik=bfEMsnUO5zdU9A&pid=ImgRaw&r=0"},
                      {"title": "Card 4", "image": "https://th.bing.com/th/id/R.1d0a320e484ce5d3de92265b679e965c?rik=bfEMsnUO5zdU9A&pid=ImgRaw&r=0"},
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

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey.shade500, Colors.grey.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Muluh Penn Junior Patrick',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            Text(
              'Bamenda',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '0 Qpoints',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                    Text(
                      '+150 Qpoints to Silver',
                      style: TextStyle(fontSize: 14, color: Colors.white70),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Previlege CLUB',
                      style: TextStyle(fontSize: 14, color: Colors.white70),
                    ),
                    Text(
                      '#658061907',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PointsSection extends StatelessWidget {
  const PointsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Points',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.circle_outlined, size: 20),
                  SizedBox(width: 10),
                  Icon(Icons.change_history, size: 40, color: Colors.blueGrey),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[300],
                ),
                child: const Icon(Icons.shopping_bag_outlined, size: 24),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StudentTravelAwards extends StatelessWidget {
  const StudentTravelAwards({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey.shade500, Colors.grey.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'iTravel',
                  style: TextStyle(fontSize: 18, color: Colors.white70),
                ),
                Text(
                  'Awards',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(
                  'Discover my awards',
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.2),
              ),
              child: const Icon(Icons.card_giftcard, color: Colors.white, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}

class ActivityBenefitsRow extends StatelessWidget {
  const ActivityBenefitsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => const ActivityBottomSheet(),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueGrey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.swap_horiz, color: Colors.blueGrey[800]),
                  const SizedBox(height: 8),
                  Text('Activity', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey[800])),
                  Text('No recent activity', style: TextStyle(fontSize: 12, color: Colors.blueGrey[600])),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => const BenefitsBottomSheet(),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueGrey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.diamond_outlined, color: Colors.blueGrey[800]),
                  const SizedBox(height: 8),
                  Text('Benefits', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey[800])),
                  Text('Check your benefits', style: TextStyle(fontSize: 12, color: Colors.blueGrey[600])),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PageViewCards extends StatelessWidget {
  final List<Map<String, String>> cardData;

  const PageViewCards({Key? key, required this.cardData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: PageController(viewportFraction: 0.8),
      itemCount: cardData.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(cardData[index]["image"]!),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  bottom: 16,
                  left: 16,
                  child: Text(
                    cardData[index]["title"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}