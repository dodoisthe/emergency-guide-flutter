import 'package:flutter/material.dart';

import 'emergency_models.dart';

class EmergencyContactsScreen extends StatefulWidget {
  final List<EmergencyContact> contacts;

  const EmergencyContactsScreen({super.key, required this.contacts});

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  void _addContact() {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();

    if (name.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ກະລຸນາປ້ອນຊື່ ແລະ ເບີໂທໃຫ້ຄົບຖ້ວນ')),
      );
      return;
    }

    setState(() {
      widget.contacts.add(EmergencyContact(name: name, phone: phone));
      _nameController.clear();
      _phoneController.clear();
    });

    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ຕັ້ງຄ່າເບີຍາດພີ່ນ້ອງ'),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'ຊື່ຍາດພີ່ນ້ອງ (ເຊັ່ນ: ພໍ່, ອ້າຍ)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'ເບີໂທສຸກເສີນ (ເຊັ່ນ: 020 xxxx xxxx)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('ບັນທຶກເບີໂທ'),
                onPressed: _addContact,
              ),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'ລາຍຊື່ເບີທີ່ຕັ້ງໄວ້:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: widget.contacts.isEmpty
                  ? const Center(child: Text('ຍັງບໍ່ມີເບີໂທທີ່ບັນທຶກໄວ້'))
                  : ListView.builder(
                      itemCount: widget.contacts.length,
                      itemBuilder: (context, index) {
                        final contact = widget.contacts[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      contact.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(contact.phone),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    widget.contacts.removeAt(index);
                                  });
                                },
                                child: const Text(
                                  'ລຶບ',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
