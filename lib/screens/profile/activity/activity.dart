import 'package:flutter/material.dart';

class ActivityBottomSheet extends StatefulWidget {
  const ActivityBottomSheet({super.key});

  @override
  _ActivityBottomSheetState createState() => _ActivityBottomSheetState();
}

class _ActivityBottomSheetState extends State<ActivityBottomSheet> {
  String startDate = 'DD MMM YYYY';
  String endDate = 'DD MMM YYYY';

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
              'My activities | iTravel',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'My activities',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey[800]),
            ),
            const SizedBox(height: 10),
            Text(
              'View your most recent activities. You can also view your statement for a selected time period as well as download a copy for your records.',
              style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
            ),
            const SizedBox(height: 20),
            Text(
              'View statement for a selected time period',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey[800]),
            ),
            const SizedBox(height: 10),
            _buildDateInput(context, startDate, true),
            const SizedBox(height: 10),
            _buildDateInput(context, endDate, false),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey[800],
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                // Implement view statement functionality
              },
              child: const Text('View statement'),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'You don\'t have any activities',
                style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
              ),
            ),
            const Spacer(),
            Center(
              child: TextButton(
                child: Text(
                  'Show latest 10 activities',
                  style: TextStyle(color: Colors.blueGrey[800]),
                ),
                onPressed: () {
                  // Implement show latest activities functionality
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateInput(BuildContext context, String dateText, bool isStartDate) {
    return GestureDetector(
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2030),
        );
        if (picked != null) {
          setState(() {
            if (isStartDate) {
              startDate = _formatDate(picked);
            } else {
              endDate = _formatDate(picked);
            }
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blueGrey[300]!),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(dateText, style: TextStyle(color: Colors.blueGrey[600])),
            Icon(Icons.calendar_today, color: Colors.blueGrey[800]),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')} ${_getMonthAbbreviation(date.month)} ${date.year}';
  }

  String _getMonthAbbreviation(int month) {
    const monthAbbreviations = [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'
    ];
    return monthAbbreviations[month - 1];
  }
}