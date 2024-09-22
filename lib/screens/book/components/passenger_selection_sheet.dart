// passenger_selection_sheet.dart
import 'package:flutter/material.dart';

class PassengerSelectionSheet extends StatefulWidget {
  const PassengerSelectionSheet({super.key});

  @override
  _PassengerSelectionSheetState createState() => _PassengerSelectionSheetState();
}

class _PassengerSelectionSheetState extends State<PassengerSelectionSheet> {
  int adults = 1;
  int children = 0;
  int infants = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Passengers',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Select the number of passengers',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          _buildPassengerSelector('Adult', '12+ years', adults, 1, 4),
          _buildPassengerSelector('Child', "2 - 11 years", children, 0, 3),
          _buildPassengerSelector('Infant', 'Under 2 years', infants, 0, 1),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: () {
              Navigator.pop(context, {
                'adults': adults,
                'children': children,
                'infants': infants,
              });
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  Widget _buildPassengerSelector(String title, String subtitle, int value, int min, int max) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              ],
            ),
            if (title != 'Adult') 
              const Icon(Icons.info_outline, size: 16, color: Colors.blue),
            const Spacer(),
            for (int i = min; i <= max; i++)
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (title == 'Adult') adults = i;
                    if (title == 'Child') children = i;
                    if (title == 'Infant') infants = i;
                  });
                },
                child: Container(
                  width: 40,
                  height: 40,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: value == i ? Colors.blue : Colors.transparent,
                    border: Border.all(color: Colors.blue),
                  ),
                  child: Center(
                    child: Text(
                      i.toString(),
                      style: TextStyle(
                        color: value == i ? Colors.white : Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        const Divider(),
        const SizedBox(height: 16),
      ],
    );
  }
}