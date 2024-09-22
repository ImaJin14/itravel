import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class BenefitsBottomSheet extends StatefulWidget {
  const BenefitsBottomSheet({super.key});

  @override
  _BenefitsBottomSheetState createState() => _BenefitsBottomSheetState();
}

class _BenefitsBottomSheetState extends State<BenefitsBottomSheet> {
  bool isCurrentBenefitsExpanded = true;
  bool isUsedExpiredBenefitsExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.blueGrey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const Text(
              'My Benefits | iTravel',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'My Benefits',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey[800]),
            ),
            const SizedBox(height: 10),
            Text(
              'Keep track of your current benefits and receive all the information you need to take full advantage of your membership including benefits usage and validity.',
              style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
            ),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
                children: [
                  const TextSpan(text: 'To know more about your membership tier benefits, '),
                  TextSpan(
                    text: 'visit our member benefits page',
                    style: const TextStyle(color: Colors.black54, decoration: TextDecoration.underline),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        // Implement link action
                        print('Navigate to member benefits page');
                      },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildExpandableSection(
              'Current Benefits',
              'View your current benefits',
              isCurrentBenefitsExpanded,
                  () => setState(() => isCurrentBenefitsExpanded = !isCurrentBenefitsExpanded),
            ),
            const SizedBox(height: 10),
            _buildExpandableSection(
              'Used/Expired Benefits',
              'Your benefits usage and validity',
              isUsedExpiredBenefitsExpanded,
                  () => setState(() => isUsedExpiredBenefitsExpanded = !isUsedExpiredBenefitsExpanded),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandableSection(String title, String subtitle, bool isExpanded, VoidCallback onTap) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey[800]),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
                    ),
                  ],
                ),
                Icon(
                  isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: Colors.blueGrey[800],
                ),
              ],
            ),
          ),
        ),
        if (isExpanded)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: const Text('Benefits details will be displayed here.'),
          ),
      ],
    );
  }
}