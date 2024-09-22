// class_selection_sheet.dart
import 'package:flutter/material.dart';

class ClassSelectionSheet extends StatelessWidget {
  final String selectedClass;

  const ClassSelectionSheet({super.key, required this.selectedClass});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            width: 40,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2.5),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Select class',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          _buildClassOption(context, 'Economy', 'assets/economy_class.jpg', selectedClass == 'Economy'),
          _buildClassOption(context, 'Business / First', 'assets/business_class.jpg', selectedClass == 'Business / First'),
        ],
      ),
    );
  }

  Widget _buildClassOption(BuildContext context, String className, String imagePath, bool isSelected) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context, className);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              className,
              style: const TextStyle(fontSize: 16),
            ),
            const Spacer(),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blue, width: 2),
                color: isSelected ? Colors.blue : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}