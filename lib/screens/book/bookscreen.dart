import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'components/date_selection.dart';
import 'components/seat_selec.dart';

class BookingScreen extends StatefulWidget {
  static const String id = "book";
  const BookingScreen({super.key});

  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String _tripType = 'Return';
  String _from = 'Bamenda';
  String _to = 'Douala';
  String _fromBusStation = 'iTravel Mile 4';
  String _toBusStation = 'iTravel Bepanda';
  String _departure = '4 JUL 2024';
  String _return = '8 JUL 2024';
  final List<String> _multiCityDates = ['4 JUL 2024', '8 JUL 2024'];
  int _adults = 1;
  int _children = 0;
  int _infants = 0;
  String _travelClass = 'Economy';
  bool _awardTicket = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Let's start your trip",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey[800]),
              ),
              const SizedBox(height: 20),
              _buildTripTypeSelector(),
              const SizedBox(height: 20),
              _buildTripContent(),
              const SizedBox(height: 20),
              _buildPromoCode(),
              const SizedBox(height: 20),
              _buildAwardTicketToggle(),
              const SizedBox(height: 20),
              _buildSeatSelectButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTripTypeSelector() {
    return Row(
      children: ['Return', 'One-way', 'Multi-city'].map((type) {
        return Expanded(
          child: InkWell(
            onTap: () => setState(() => _tripType = type),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: _tripType == type ? Colors.blueGrey : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                type,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _tripType == type ? Colors.blueGrey[800] : Colors.blueGrey[300],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTripContent() {
    switch (_tripType) {
      case 'Return':
        return _buildReturnTrip();
      case 'One-way':
        return _buildOneWayTrip();
      case 'Multi-city':
        return _buildMultiCityTrip();
      default:
        return Container();
    }
  }

  Widget _buildReturnTrip() {
    return Column(
      children: [
        _buildFromToBox(isReturn: true),
        const SizedBox(height: 10),
        _buildDatePassengerBox(isReturn: true),
      ],
    );
  }

  Widget _buildOneWayTrip() {
    return Column(
      children: [
        _buildFromToBox(isReturn: false),
        const SizedBox(height: 10),
        _buildDatePassengerBox(isReturn: false),
      ],
    );
  }

  Widget _buildMultiCityTrip() {
    return Column(
     children: [
        _buildMultiCityBusStationBox('B-Stop 1', _from, _to, _multiCityDates[0], 0),
        const SizedBox(height: 10),
        _buildMultiCityBusStationBox('B-Stop 2', 'Select departure', 'Select destination', _multiCityDates[1], 1),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blueGrey[200]!),
            borderRadius: BorderRadius.circular(20),
          ),
          child: _buildPassengerClassBox(),
        ),
      ],
    );
  }

  Widget _buildFromToBox({required bool isReturn}) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueGrey[200]!),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLocationField('From', _from, _fromBusStation),
                Divider(height: 1, color: Colors.blueGrey[200]),
                _buildLocationField('To', _to, _toBusStation),
              ],
            ),
          ),
          SizedBox(
            width: 40,
            child: Center(
              child: IconButton(
                icon: Icon(isReturn ? Icons.swap_vert : Icons.arrow_downward, color: Colors.blueGrey),
                onPressed: () {
                  setState(() {
                    final temp = _from;
                    _from = _to;
                    _to = temp;
                    final tempBusStation = _fromBusStation;
                    _fromBusStation = _toBusStation;
                    _toBusStation = tempBusStation;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationField(String label, String location, String busStation) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.blueGrey[400], fontSize: 12)),
          Text(location, style: TextStyle(color: Colors.blueGrey[800], fontSize: 16, fontWeight: FontWeight.bold)),
          Text(busStation, style: TextStyle(color: Colors.blueGrey[600], fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildDatePassengerBox({required bool isReturn}) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueGrey[200]!),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: isReturn ? 1 : 2,
                child: _buildDateField('Departure', _departure, false),
              ),
              if (isReturn) ...[
                VerticalDivider(width: 1, color: Colors.blueGrey[200]),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: _buildDateField('Return', _return, true),
                  ),
                ),
              ],
            ],
          ),
          Divider(height: 1, color: Colors.blueGrey[200]),
          _buildPassengerClassBox(),
        ],
      ),
    );
  }

  Widget _buildDateField(String label, String date, bool isReturn) {
    return GestureDetector(
      onTap: () => _showDateSelectionSheet(isReturn),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: Colors.blueGrey[400], fontSize: 12)),
            Text(date, style: TextStyle(color: Colors.blueGrey[800], fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildPassengerClassBox() {
    return GestureDetector(
      onTap: () => _showPassengerSelectionSheet(),
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
                '${_adults + _children + _infants} passenger${_adults + _children + _infants > 1 ? 's' : ''}',
                style: TextStyle(color: Colors.blueGrey[800], fontSize: 16)
            ),
            GestureDetector(
              onTap: () => _showClassSelectionSheet(),
              child: Text(_travelClass, style: TextStyle(color: Colors.blueGrey[800], fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiCityBusStationBox(String BusStationlabel, String from, String to, String date, int index) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.blueGrey[200]!),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: 1,
              child: _buildMultiCityField(BusStationlabel, isCenter: true),
            ),
            VerticalDivider(width: 1, color: Colors.blueGrey[200]),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMultiCityField(from),
                  Divider(height: 1, color: Colors.blueGrey[200]),
                  _buildMultiCityField(to),
                ],
              ),
            ),
            VerticalDivider(width: 1, color: Colors.blueGrey[200]),
            Expanded(
              flex: 1,
              child: GestureDetector(
                onTap: () => _showMultiCityDateSelectionSheet(index),
                child: _buildMultiCityField(date, isCenter: true),
              ),
            ),
          ],
        ),
      ],
    ),
  );
  }

  Widget _buildMultiCityField(String value, {bool isCenter = false}) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Text(
        value,
        textAlign: isCenter ? TextAlign.center : TextAlign.start,
        style: TextStyle(
          color: value.startsWith('Select') ? Colors.blueGrey[400] : Colors.blueGrey[800],
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildPromoCode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Promo code', style: TextStyle(color: Colors.blueGrey[600])),
        IconButton(
          icon: const Icon(Icons.add, color: Colors.blueGrey),
          onPressed: () {
            // Add promo code logic
          },
        ),
      ],
    );
  }

  Widget _buildAwardTicketToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Book an award ticket', style: TextStyle(color: Colors.blueGrey[600])),
        Switch(
          value: _awardTicket,
          onChanged: (value) {
            setState(() {
              _awardTicket = value;
            });
          },
          activeColor: Colors.blueGrey,
        ),
      ],
    );
  }

  Widget _buildSeatSelectButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueGrey,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SeatSelectionScreen(numberOfPersons: _adults + _children + _infants)),
          );
        },
        child: const Text('Select Seats'),
      ),
    );
  }

  void _showDateSelectionSheet(bool isReturn) {
    String currentDate = isReturn ? _return : _departure;
    DateTime initialDate;
    try {
      initialDate = DateFormat('d MMM y').parse(currentDate);
    } catch (e) {
      initialDate = DateTime.now();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DateSelectionSheet(
        initialDate: initialDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
      ),
    ).then((selectedDate) {
      if (selectedDate != null) {
        setState(() {
          if (isReturn) {
            _return = DateFormat('d MMM y').format(selectedDate);
          } else {
            _departure = DateFormat('d MMM y').format(selectedDate);
          }
        });
      }
    });
  }

  void _showPassengerSelectionSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => PassengerSelectionSheet(
        initialAdults: _adults,
        initialChildren: _children,
        initialInfants: _infants,
      ),
    ).then((value) {
      if (value != null) {
        setState(() {
          _adults = value['adults'];
          _children = value['children'];
          _infants = value['infants'];
        });
      }
    });
  }

  void _showClassSelectionSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => ClassSelectionSheet(selectedClass: _travelClass),
    ).then((value) {
      if (value != null) {
        setState(() {
          _travelClass = value;
        });
      }
    });
  }

  void _showMultiCityDateSelectionSheet(int index) {
    DateTime initialDate;
      try {
        initialDate = DateFormat('d MMM y').parse(_multiCityDates[index]);
      } catch (e) {
        initialDate = DateTime.now();
      }

      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => DateSelectionSheet(
        initialDate: initialDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
      ),
    ).then((selectedDate) {
      if (selectedDate != null) {
        setState(() {
          _multiCityDates[index] = DateFormat('d MMM y').format(selectedDate);
        });
      }
    });
  }
}

class PassengerSelectionSheet extends StatefulWidget {
  final int initialAdults;
  final int initialChildren;
  final int initialInfants;

  const PassengerSelectionSheet({
    super.key,
    required this.initialAdults,
    required this.initialChildren,
    required this.initialInfants,
  });

  @override
  _PassengerSelectionSheetState createState() => _PassengerSelectionSheetState();
}

class _PassengerSelectionSheetState extends State<PassengerSelectionSheet> {
  late int adults;
  late int children;
  late int infants;

  @override
  void initState() {
    super.initState();
    adults = widget.initialAdults;
    children = widget.initialChildren;
    infants = widget.initialInfants;
  }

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
              backgroundColor: Colors.blueGrey,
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

class ClassSelectionSheet extends StatelessWidget {
  final String selectedClass;
  const ClassSelectionSheet({super.key, required this.selectedClass});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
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
          _buildClassOption(context, 'Economy', selectedClass == 'Economy'),
          _buildClassOption(context, 'Business', selectedClass == 'Business'),
        ],
      ),
    );
  }

  Widget _buildClassOption(BuildContext context, String className, bool isSelected) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context, className);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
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