# ຄູ່ມືສຸກເສີນຕາມສະຖານທີ່ (Location-Based Emergency Guide)

ແອັບພລິເຄຊັນ Flutter ສຳລັບຊ່ວຍເຫຼືອໃນຍາມສຸກເສີນ ໂດຍເນັ້ນການໃຊ້ງານໄວ, ກົດປຸ່ມດຽວເຂົ້າເຖິງຂໍ້ມູນສຸກເສີນ, ຊອກຫາໂຮງໝໍໃກ້ທີ່ສຸດ, ເບິ່ງແຜນທີ່, ແລະ ສົ່ງພິກັດໃຫ້ຍາດພີ່ນ້ອງໄດ້ຫຼາຍຄົນພ້ອມກັນ (ຮອງຮັບການໃຊ້ງານແບບ Offline ດ້ວຍ Basic Flutter Widgets).

## ເອກະສານປະກອບ
- **Prompt Log:** [docs/prompt-log.md](docs/prompt-log.md)

## ໂຄງສ້າງ Source Code (`lib/`)
- `lib/main.dart` — ຈຸດເລີ່ມຕົ້ນຂອງແອັບ
- `lib/models/emergency_models.dart` — ໂຄງສ້າງຂໍ້ມູນໂຮງໝໍ ແລະ ເບີໂທສຸກເສີນ
- `lib/screens/home_screen.dart` — ໜ້າຫຼັກ / SOS
- `lib/screens/nearest_hospital_screen.dart` — ໂຮງໝໍໃກ້ທີ່ສຸດ ແລະ ລະບົບເລືອກຍາດພີ່ນ້ອງເພື່ອສົ່ງພິກັດ
- `lib/screens/hospital_map_screen.dart` — ໜ້າແຜນທີ່ໄປຫາໂຮງໝໍ
- `lib/screens/emergency_contacts_screen.dart` — ໜ້າຕັ້ງຄ່າລາຍຊື່ຍາດພີ່ນ້ອງ

## ວິທີສັ່ງລັນໂປຣເຈັກ
1. ເປີດໂຟນເດີໂປຣເຈັກໃນ VS Code ຫຼື Terminal
2. ດຶງ dependencies:
   ```bash
   flutter pub get
