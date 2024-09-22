import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';

class AddTripScreen extends StatefulWidget {
  const AddTripScreen({super.key});

  @override
  _AddTripScreenState createState() => _AddTripScreenState();
}

class _AddTripScreenState extends State<AddTripScreen> {
  bool isBookingReference = true;
  final TextEditingController _referenceController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  Future<void> _scanQR() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      final inputImage = InputImage.fromFilePath(image.path);
      final barcodeScanner = BarcodeScanner();
      final List<Barcode> barcodes = await barcodeScanner.processImage(inputImage);

      for (Barcode barcode in barcodes) {
        setState(() {
          _referenceController.text = barcode.rawValue ?? '';
        });
        break;  // We only need the first barcode
      }

      await barcodeScanner.close();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const Center(child: Text('Add a trip', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          const SizedBox(height: 20),
          Row(
            children: [
              GestureDetector(
                onTap: () => setState(() => isBookingReference = true),
                child: Column(
                  children: [
                    Text('Booking reference', style: TextStyle(color: isBookingReference ? Colors.purple : Colors.grey)),
                    if (isBookingReference) Container(height: 2, width: 150, color: Colors.purple),
                  ],
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() => isBookingReference = false),
                child: Column(
                  children: [
                    Text('E-ticket number', style: TextStyle(color: !isBookingReference ? Colors.purple : Colors.grey)),
                    if (!isBookingReference) Container(height: 2, width: 150, color: Colors.purple),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(isBookingReference ? 'Booking reference number' : 'E-ticket number'),
          TextField(
            controller: _referenceController,
            decoration: InputDecoration(
              suffixIcon: isBookingReference
                  ? IconButton(
                icon: const Icon(Icons.qr_code_scanner),
                onPressed: _scanQR,
              )
                  : const Icon(Icons.close),
            ),
          ),
          Text(
            isBookingReference ? 'This is a 6-digit alphanumeric code' : 'This is a 13-digit number',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          const Text('Last name (as on passport)'),
          TextField(controller: _lastNameController),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Handle adding the trip here
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[100],
                foregroundColor: Colors.grey,
              ),
              child: const Text('Add trip'),
            ),
          ),
        ],
      ),
    );
  }
}