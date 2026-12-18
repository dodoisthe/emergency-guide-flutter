// ໂຄງສ້າງຂໍ້ມູນໂຮງໝໍ
class Hospital {
  final String name;
  final String area;
  final String distance;
  final String phone;
  final String imageUrl;
  final String coordinate;

  Hospital({
    required this.name,
    required this.area,
    required this.distance,
    required this.phone,
    required this.imageUrl,
    required this.coordinate,
  });
}

// ໂຄງສ້າງຂໍ້ມູນເບີໂທຍາດພີ່ນ້ອງ
class EmergencyContact {
  final String name;
  final String phone;

  EmergencyContact({required this.name, required this.phone});
}

// ຂໍ້ມູນໂຮງໝໍໃນເຄື່ອງ (Offline-first ເພື່ອໃຫ້ໃຊ້ໄດ້ເຖິງແມ່ນບໍ່ມີອິນເຕີເນັດ)
final List<Hospital> hospitalList = [
  Hospital(
    name: 'ໂຮງໝໍເມືອງຫາດຊາຍຟອງ',
    area: 'ຫາດຊາຍຟອງ',
    distance: '0.9 ກມ.',
    phone: '021 812 045',
    imageUrl: 'https://cdn-icons-png.flaticon.com/512/4320/4320350.png',
    coordinate: '17.8890° N, 102.6380° E',
  ),
  Hospital(
    name: 'ໂຮງໝໍມະໂຫສົດ',
    area: 'ຈັນທະບູລີ',
    distance: '1.2 ກມ.',
    phone: '021 214 018',
    imageUrl: 'https://cdn-icons-png.flaticon.com/512/4320/4320350.png',
    coordinate: '17.9628° N, 102.6085° E',
  ),
  Hospital(
    name: 'ໂຮງໝໍເສດຖາທິຣາດ',
    area: 'ສີສັດຕະນາກ',
    distance: '1.8 ກມ.',
    phone: '021 351 156',
    imageUrl: 'https://cdn-icons-png.flaticon.com/512/4320/4320350.png',
    coordinate: '17.9531° N, 102.6256° E',
  ),
  Hospital(
    name: 'ໂຮງໝໍມິດຕະພາບ (150 ຕຽງ)',
    area: 'ໄຊເສດຖາ',
    distance: '2.5 ກມ.',
    phone: '021 710 006',
    imageUrl: 'https://cdn-icons-png.flaticon.com/512/4320/4320350.png',
    coordinate: '17.9812° N, 102.6371° E',
  ),
];
