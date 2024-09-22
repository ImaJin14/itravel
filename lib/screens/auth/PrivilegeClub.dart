import 'package:flutter/material.dart';

class JoinPrivilegeClubPage extends StatefulWidget {
  @override
  _JoinPrivilegeClubPageState createState() => _JoinPrivilegeClubPageState();
}

class _JoinPrivilegeClubPageState extends State<JoinPrivilegeClubPage> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_currentStep > 0) {
          setState(() {
            _currentStep--;
          });
          return false;
        }
        return true;
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text('Create your account'),
          leading: _currentStep > 0
              ? IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              setState(() {
                _currentStep--;
              });
            },
          )
              : null,
          actions: [
            IconButton(
              icon: Icon(Icons.close),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
        body: Column(
          children: [
            _buildStepIndicator(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: _buildCurrentStep(),
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomSheet: _buildBottomSheet(),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildStepText('Personal details', 0),
          _buildStepText('Contact details', 1),
          _buildStepText('Set password', 2),
        ],
      ),
    );
  }

  Widget _buildStepText(String text, int step) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        text,
        style: TextStyle(
          color: _currentStep == step ? Colors.blue : Colors.grey,
          fontWeight: _currentStep == step ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildPersonalDetailsPage();
      case 1:
        return _buildContactDetailsPage();
      case 2:
        return _buildSetPasswordPage();
      default:
        return Container();
    }
  }

  Widget _buildPersonalDetailsPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text(
          "Let's get started. What is your name?",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
        ),
        SizedBox(height: 40),
        _buildDropdownField('Title'),
        _buildTextField('First name (as on passport)'),
        _buildTextField('Middle name (optional)'),
        _buildTextField('Last name (as on passport)'),
        _buildTextField('Date of birth'),
      ],
    );
  }

  Widget _buildContactDetailsPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text(
          'Hello H, how can we contact you?',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
        ),
        SizedBox(height: 40),
        _buildTextField('Your email address'),
        _buildDropdownField('Country/Region code'),
        _buildTextField('Phone number'),
      ],
    );
  }

  Widget _buildSetPasswordPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text(
          'Create your account password',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
        ),
        SizedBox(height: 20),
        _buildTextField('Password', isPassword: true),
        _buildTextField('Repeat password', isPassword: true),
        SizedBox(height: 20),
        _buildCheckboxField('I agree to the Privilege Club Terms and Conditions and understand that my information will be processed in accordance with the Qatar Airways Privacy Notice.'),
        SizedBox(height: 20),
        Text(
          'I would like to receive news and offers from:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        _buildCheckboxField('Privilege Club partners'),
        _buildCheckboxField('Other Qatar Airways group entities'),
      ],
    );
  }

  Widget _buildTextField(String label, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(height: 1),
        SizedBox(height: 40),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.grey[600]),
            border: InputBorder.none,
            contentPadding: EdgeInsets.only(bottom: 4),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(height: 1),
        SizedBox(height: 16),
        DropdownButtonFormField(
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.grey[600]),
            border: InputBorder.none,
            contentPadding: EdgeInsets.only(bottom: 4),
          ),
          items: [],
          onChanged: (value) {},
        ),
      ],
    );
  }

  Widget _buildCheckboxField(String label) {
    return Row(
      children: [
        Checkbox(
          value: false,
          onChanged: (value) {},
        ),
        Expanded(child: Text(label)),
      ],
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 5,
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildPromoCodeField(),
          SizedBox(height: 16),
          _buildContinueButton(),
        ],
      ),
    );
  }

  Widget _buildPromoCodeField() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              labelText: 'Promo code',
              labelStyle: TextStyle(color: Colors.grey[600]),
              border: InputBorder.none,
              contentPadding: EdgeInsets.only(bottom: 4),
            ),
          ),
        ),
        TextButton(
          child: Text('Add'),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        child: Text('Continue'),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.0),
        ),
        onPressed: () {
          if (_currentStep < 2) {
            setState(() {
              _currentStep++;
            });
          } else {
            // Handle form submission
          }
        },
      ),
    );
  }
}