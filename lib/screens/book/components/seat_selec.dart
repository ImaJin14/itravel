import 'package:flutter/material.dart';

class SeatSelectionScreen extends StatelessWidget {
  final int numberOfPersons;

  const SeatSelectionScreen({super.key, required this.numberOfPersons});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Seats'),
      ),
      body: BusLayout(numberOfPersons: numberOfPersons),
    );
  }
}

class BusLayout extends StatefulWidget {
  final int numberOfPersons;

  const BusLayout({super.key, required this.numberOfPersons});

  @override
  State<BusLayout> createState() => _BusLayoutState();
}

class _BusLayoutState extends State<BusLayout> {
  Set<SeatNumber> selectedSeats = {};
  Map<int, int> seatMap = {};
  double _scale = 1.0;

  final List<List<SeatState>> seatStates = List.generate(
    16,
    (row) => List.generate(6, (col) {
      if (row == 0 && col < 3) return SeatState.driver;
      if (col == 3 && row != 15) return SeatState.empty;
      if ((row == 3 || row == 13) && (col == 4 || col == 5)) return SeatState.empty;
      return SeatState.unselected;
    }),
  );

  @override
  void initState() {
    super.initState();
    _generateSeatMap();
  }

  void _generateSeatMap() {
    int seatNumber = 2; // Start numbering from 2
    for (int row = 0; row < 16; row++) {
      for (int col = 0; col < 6; col++) {
        if (seatStates[row][col] == SeatState.unselected) {
          seatMap[row * 6 + col] = seatNumber++;
        }
      }
    }
  }

  int _getSeatNumber(int row, int col) {
    return seatMap[row * 6 + col] ?? -1;
  }

  bool _canSelectMoreSeats() {
    return selectedSeats.length < widget.numberOfPersons;
  }

  void _showSeatDetails(SeatNumber seat) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Seat ${seat.seatNumber}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Row: ${seat.rowI + 1}'),
              Text('Column: ${seat.colI + 1}'),
              Text('Type: ${_getSeatType(seat.colI)}'),
              Text('Price: \$${_getSeatPrice(seat)}'),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  String _getSeatType(int col) {
    if (col == 0 || col == 5) return 'Window';
    if (col == 2 || col == 4) return 'Aisle';
    return 'Middle';
  }

  double _getSeatPrice(SeatNumber seat) {
    // Implement your pricing logic here
    return 20.0;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onScaleUpdate: (ScaleUpdateDetails details) {
                setState(() {
                  _scale = (_scale * details.scale).clamp(0.8, 2.0);
                });
              },
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blueGrey, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Transform.scale(
                      scale: _scale,
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          childAspectRatio: 1,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 4,
                        ),
                        itemCount: 16 * 6,
                        itemBuilder: (context, index) {
                          final row = index ~/ 6;
                          final col = index % 6;
                          final seatState = seatStates[row][col];
                          final seatNumber = _getSeatNumber(row, col);

                          if (row == 0 && col < 3) {
                            if (col == 0) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[700],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Center(
                                  child: Text(
                                    'Driver',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              );
                            } else {
                              return const SizedBox.shrink();
                            }
                          }

                          return GestureDetector(
                            onTap: () {
                              if (seatState == SeatState.unselected || seatState == SeatState.selected) {
                                setState(() {
                                  if (seatState == SeatState.unselected) {
                                    if (_canSelectMoreSeats()) {
                                      seatStates[row][col] = SeatState.selected;
                                      selectedSeats.add(SeatNumber(rowI: row, colI: col, seatNumber: seatNumber));
                                      _showSeatDetails(SeatNumber(rowI: row, colI: col, seatNumber: seatNumber));
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('You can select only ${widget.numberOfPersons} seats')),
                                      );
                                    }
                                  } else {
                                    seatStates[row][col] = SeatState.unselected;
                                    selectedSeats.removeWhere((seat) => seat.rowI == row && seat.colI == col);
                                  }
                                });
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: _getSeatColor(seatState),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  seatNumber != -1 ? '$seatNumber' : '',
                                  style: TextStyle(
                                    color: seatState == SeatState.selected ? Colors.white : Colors.black,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text('Selected Seats: ${selectedSeats.map((seat) => seat.seatNumber).join(", ")}'),
                Text('Total Price: \$${selectedSeats.fold(0.0, (sum, seat) => sum + _getSeatPrice(seat))}'),
                ElevatedButton(
                  onPressed: selectedSeats.length == widget.numberOfPersons
                      ? () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ConfirmationScreen(selectedSeats: selectedSeats)));
                        }
                      : null,
                  child: const Text('Proceed to Booking'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getSeatColor(SeatState state) {
    switch (state) {
      case SeatState.unselected:
        return Colors.grey[300]!;
      case SeatState.selected:
        return Colors.green;
      case SeatState.driver:
        return Colors.grey[700]!;
      case SeatState.empty:
        return Colors.transparent;
    }
  }
}

enum SeatState { unselected, selected, driver, empty }

class SeatNumber {
  final int rowI;
  final int colI;
  final int seatNumber;

  const SeatNumber({required this.rowI, required this.colI, required this.seatNumber});

  @override
  bool operator ==(Object other) {
    return other is SeatNumber && rowI == other.rowI && colI == other.colI;
  }

  @override
  int get hashCode => rowI.hashCode ^ colI.hashCode;

  @override
  String toString() {
    return '[$rowI][$colI]';
  }
}

class ConfirmationScreen extends StatelessWidget {
  final Set<SeatNumber> selectedSeats;

  const ConfirmationScreen({
    super.key,
    required this.selectedSeats,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Booking')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have selected the following seats:'),
            Text(selectedSeats.map((seat) => seat.seatNumber).join(", ")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _showTravelTimeSelection(context),
              child: const Text('Select Travel Time'),
            ),
          ],
        ),
      ),
    );
  }

  void _showTravelTimeSelection(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Travel Time'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () => _selectTime(context, 'Day'),
                child: const Text('Day Travel'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => _selectTime(context, 'Night'),
                child: const Text('Night Travel'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _selectTime(BuildContext context, String period) {
    List<String> times = period == 'Day' ? ['9:00 AM', '11:00 AM'] : ['4:00 PM', '6:00 PM'];
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Select $period Travel Time'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: times.map((time) =>
                ElevatedButton(
                  onPressed: () => _showSummary(context, period, time),
                  child: Text(time),
                )
            ).toList(),
          ),
        );
      },
    );
  }

  void _showSummary(BuildContext context, String period, String time) {
    Navigator.of(context).pop(); // Close the time selection dialog
    Navigator.of(context).pop(); // Close the day/night selection dialog
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Booking Summary', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              Text('Selected Seats: ${selectedSeats.map((seat) => seat.seatNumber).join(", ")}'),
              Text('Travel: $period'),
              Text('Time: $time'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Implement final booking logic
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Confirm Booking'),
              ),
            ],
          ),
        );
      },
    );
  }
}