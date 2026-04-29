import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/crud_services.dart';

class UpdateContact extends StatefulWidget {
  final String docID;
  final String name;
  final String phone;
  final String email;

  const UpdateContact({
    super.key,
    required this.docID,
    required this.name,
    required this.phone,
    required this.email,
  });

  @override
  State<UpdateContact> createState() => _UpdateContactState();
}

class _UpdateContactState extends State<UpdateContact> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _phoneController = TextEditingController(text: widget.phone);
    _emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Update Contact",
          style: GoogleFonts.sora(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(children: [
            SizedBox(height: 20),
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextFormField(
                validator: (value) =>
                    value!.isEmpty ? "Name cannot be empty." : null,
                controller: _nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Name"),
                ),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextFormField(
                validator: (value) =>
                    value!.isEmpty ? "Phone cannot be empty." : null,
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Phone"),
                ),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextFormField(
                validator: (value) =>
                    value!.isEmpty ? "Email cannot be empty." : null,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Email"),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 65,
              width: MediaQuery.of(context).size.width * .9,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    CRUDService()
                        .updateContact(
                      _nameController.text,
                      _phoneController.text,
                      _emailController.text,
                      widget.docID,
                    )
                        .then((_) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Contact Updated")));
                      Navigator.pop(context);
                    });
                  }
                },
                child: Text(
                  "Update Contact",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
