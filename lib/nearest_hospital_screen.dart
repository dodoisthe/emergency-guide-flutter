import 'package:flutter/material.dart';

import 'emergency_models.dart';
import 'hospital_map_screen.dart';

class NearestHospitalScreen extends StatelessWidget {
  final String currentArea;
  final String coordinate;
  final List<EmergencyContact> contacts;

  const NearestHospitalScreen({
    super.key,
    required this.currentArea,
    required this.coordinate,
    required this.contacts,
  });

  void _showActionDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ຕົກລົງ'),
          ),
        ],
      ),
    );
  }

  void _showSendLocationDialog(BuildContext context) {
    if (contacts.isEmpty) {
      _showActionDialog(
        context,
        'ຍັງບໍ່ມີເບີຍາດພີ່ນ້ອງ',
        'ກະລຸນາໄປເພີ່ມເບີຍາດພີ່ນ້ອງໃນໜ້າຕັ້ງຄ່າກ່ອນ.',
      );
      return;
    }

    List<bool> selectedList = List<bool>.filled(contacts.length, true);
    bool showError = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('ເລືອກຜູ້ຮັບພິກັດ'),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 250),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: contacts.length,
                        itemBuilder: (context, index) {
                          final contact = contacts[index];
                          return CheckboxListTile(
                            title: Text(contact.name),
                            subtitle: Text(contact.phone),
                            value: selectedList[index],
                            onChanged: (bool? value) {
                              setDialogState(() {
                                selectedList[index] = value ?? false;
                                showError = false;
                              });
                            },
                          );
                        },
                      ),
                    ),
                    if (showError)
                      const Padding(
                        padding: EdgeInsets.only(top: 8.0),
                        child: Text(
                          'ກະລຸນາເລືອກຢ່າງໜ້ອຍ 1 ຄົນ',
                          style: TextStyle(color: Colors.red, fontSize: 13),
                        ),
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ຍົກເລີກ'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final List<EmergencyContact> chosenContacts = [];
                    for (int i = 0; i < contacts.length; i++) {
                      if (selectedList[i]) {
                        chosenContacts.add(contacts[i]);
                      }
                    }

                    if (chosenContacts.isEmpty) {
                      setDialogState(() {
                        showError = true;
                      });
                      return;
                    }

                    Navigator.pop(context);

                    final names = chosenContacts
                        .map((c) => '- ${c.name} (${c.phone})')
                        .join('\n');

                    _showActionDialog(
                      context,
                      'ສົ່ງພິກັດສຳເລັດ!',
                      'ສົ່ງພິກັດ: $coordinate (ເມືອງ $currentArea)\n'
                          'ໄປຫາຜູ້ທີ່ເລືອກແລ້ວ:\n$names',
                    );
                  },
                  child: const Text('ສົ່ງພິກັດ'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Hospital nearest = hospitalList.firstWhere(
      (h) => h.area == currentArea,
      orElse: () => hospitalList.first,
    );

    final List<Hospital> otherHospitals = hospitalList
        .where((h) => h.name != nearest.name)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ໂຮງໝໍໃກ້ທີ່ສຸດ'),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.red, width: 1.5),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.network(
                        nearest.imageUrl,
                        width: 60,
                        height: 60,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.local_hospital,
                            size: 60,
                            color: Colors.red,
                          );
                        },
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ໃກ້ທ່ານທີ່ສຸດ',
                              style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              nearest.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'ເມືອງ ${nearest.area} • ຫ່າງ ${nearest.distance}',
                            ),
                            Text(
                              'ເບີສຸກເສີນ: ${nearest.phone}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.call),
                          label: const Text('ໂທສຸກເສີນ'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            _showActionDialog(
                              context,
                              'ກຳລັງໂທອອກ...',
                              'ກຳລັງຕິດຕໍ່ ${nearest.name}\nເບີໂທ: ${nearest.phone}',
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.share_location),
                          label: const Text('ສົ່ງພິກັດ'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange.shade800,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => _showSendLocationDialog(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.map),
                      label: const Text('ເບິ່ງແຜນທີ່ໄປໂຮງໝໍ'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HospitalMapScreen(
                              hospital: nearest,
                              userCoordinate: coordinate,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'ໂຮງໝໍໃກ້ຄຽງອື່ນໆ:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: otherHospitals.length,
                itemBuilder: (context, index) {
                  final hospital = otherHospitals[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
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
                                hospital.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'ເມືອງ ${hospital.area} • ຫ່າງ ${hospital.distance}',
                              ),
                              Text('ເບີໂທ: ${hospital.phone}'),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            _showActionDialog(
                              context,
                              'ກຳລັງໂທອອກ...',
                              'ກຳລັງຕິດຕໍ່ ${hospital.name}\nເບີໂທ: ${hospital.phone}',
                            );
                          },
                          child: const Text('ໂທ'),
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
