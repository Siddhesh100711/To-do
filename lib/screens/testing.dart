import 'package:flutter/material.dart';
import 'TextInput.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Testing extends StatefulWidget {
  const Testing({super.key});

  @override
  State<Testing> createState() => _TestingState();
}

class _TestingState extends State<Testing> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController contactController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    contactController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = nameController.text.trim();
    final contact = contactController.text.trim();

    if (name.isEmpty || contact.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance.collection("Approvals").add({
        "Name": name,
        "Contact": contact,
        "createdAt": FieldValue.serverTimestamp(),
      });

      print("Testing done");

      // Clear fields after submit if you want
      nameController.clear();
      contactController.clear();
    } catch (e) {
      print("Error saving to Firestore: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to submit, try again.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextInput(label: "Name", hint: "Name", controller: nameController),
            const SizedBox(height: 12),
            TextInput(label: "Contact", hint: "Number", controller: contactController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit, // 👈 async function above
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
