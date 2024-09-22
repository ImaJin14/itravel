import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  _PersonalInformationScreenState createState() => _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  final formKey = GlobalKey<FormState>();
  String _title = 'Mr';
  String _gender = '';
  late TextEditingController title, gender, firstName, middleName, lastName, dob;
  FirebaseFirestore db = FirebaseFirestore.instance;
  List<Map> infos = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    title = TextEditingController(text: 'Mr');
    gender = TextEditingController(text: '');
    firstName = TextEditingController(text: 'Muluh Penn');
    middleName = TextEditingController(text: '');
    lastName = TextEditingController();
    dob = TextEditingController(text: "14 / 03 / 2002");
    DateTime? date;
    fetchData();
  }

  fetchData() async {
    final List list = [];
    await db.collection("personal-info").get().then((event) {
      for (var doc in event.docs) {
        print("${doc.id} => ${doc.data()}");
        infos.add(doc.data());
      }
    });
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    title.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.8,
      minChildSize: 0.5,
      maxChildSize: 0.89,
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Personal information',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Review your personal details',
                      style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 20),
                    _buildDropdownField('Title', _title, ['Mr', 'miss', 'Ms', 'Mrs', 'Master', 'Dr', 'Professor']),
                    _buildDropdownField('Gender', _gender, ['Male', 'Female']),
                    _buildTextField('First name (as on passport or ID)', firstName),
                    _buildTextField('Middle name (optional)', middleName),
                    _buildTextField('Last name (as on passport)', lastName),
                    _buildTextField('Date of birth', dob),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: handleFormSubmission,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[100],
                        foregroundColor: Colors.blue[800],
                      ),
                      child: const SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Center(child: Text('Save')),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void handleFormSubmission() async {
    if(formKey.currentState!.validate()){
      Map<String, dynamic> data = {
        'firstname': firstName.text,
        'middlename': middleName.text,
        'lastname': lastName.text,
        'gender': gender.text,
        'title': title.text,
        'dob': dob.text,
      };

      try {
        final id = "slkjd";
        final doc = await db.collection('personal-info').doc(id).set(data);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Personal Information uploaded ${id}')));
      } on FirebaseException catch (err) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Personal Information failed ${err.code}')));
      }
    }
  }

  Widget _buildDropdownField(String label, String value, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.grey[600])),
        DropdownButtonFormField<String>(
          value: value.isNotEmpty ? value : null,
          onChanged: (newValue) {
            setState(() {
              if (label == 'Title') _title = newValue!;
              if (label == 'Gender') _gender = newValue!;
            });
          },
          items: items.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          decoration: const InputDecoration(
            border: UnderlineInputBorder(),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.grey[600])),
        TextFormField(
          controller: controller,
          validator: (value) {
            if(value!.trim().isEmpty || controller.text.isEmpty){
              return "$label is required";
            }
            return null;
          },
          decoration: const InputDecoration(
            border: UnderlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}