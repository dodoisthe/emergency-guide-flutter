# ຄູ່ມືສຸກເສີນຕາມສະຖານທີ່ (Location-Based Emergency Guide)

## 1. ແນວຄວາມຄິດຂອງແອັບ
ແອັບພລິເຄຊັນນີ້ຖືກອອກແບບມາເພື່ອແກ້ໄຂບັນຫາເວລາເກີດເຫດສຸກເສີນ ໂດຍສະເພາະສຳລັບນັກທ່ອງທ່ຽວ ຫຼື ຄົນທີ່ບໍ່ຄຸ້ນເຄີຍກັບພື້ນທີ່ ແລະ ບໍ່ຮູ້ເບີໂທສຸກເສີນໃໝ່. ແນວຄວາມຄິດຫຼັກແມ່ນ **“ກົດປຸ່ມດຽວເຂົ້າເຖິງທັນທີ”** ຫຼຸດຂັ້ນຕອນການຄົ້ນຫາທີ່ສັບສົນ ແລະ ຮອງຮັບການໃຊ້ງານແບບ Offline ດ້ວຍ Basic Flutter Widgets ເພື່ອບໍ່ໃຫ້ຕິດບັນຫາ API Key, GPS, ຫຼື Permission ໃນເວລາສາທິດ/ສຸກເສີນ.

## 2. ຫຼັກການເຮັດວຽກຂອງໂປຣແກຣມ
- **ຈຸດເລີ່ມຕົ້ນ (`lib/main.dart`):** ໂຫຼດແອັບ ແລະ ເຊື່ອມຕໍ່ໜ້າຈໍຫຼັກ.
- **ໂຄງສ້າງຂໍ້ມູນ (`lib/models/emergency_models.dart`):** ເກັບໂມເດວຂໍ້ມູນໂຮງໝໍ, ພື້ນທີ່/ເມືອງ, ເບີໂທສຸກເສີນ, ແລະ ລາຍຊື່ຍາດພີ່ນ້ອງ.
- **ໜ້າຫຼັກ / SOS (`lib/screens/home_screen.dart`):** ສະແດງປຸ່ມສຸກເສີນໃຫ້ກົດໄດ້ໄວ ແລະ ກຳນົດບໍລິບົດ/ສະຖານທີ່ປັດຈຸບັນເພື່ອພາໄປຫາຂໍ້ມູນທີ່ກ່ຽວຂ້ອງ.
- **ໂຮງໝໍໃກ້ທີ່ສຸດ & ສົ່ງພິກັດ (`lib/screens/nearest_hospital_screen.dart`):** ຈັດລຳດັບໂຮງໝໍຕາມພື້ນທີ່ທີ່ເລືອກ, ສະແດງເບີໂທສຸກເສີນ, ແລະ ມີ dialog ໃຫ້ເລືອກຍາດພີ່ນ້ອງຫຼາຍຄົນພ້ອມກັນເພື່ອສົ່ງພິກັດ/ຂໍ້ຄວາມ.
- **ແຜນທີ່ໄປຫາໂຮງໝໍ (`lib/screens/hospital_map_screen.dart`):** ແຕ້ມແຜນທີ່ຈຳລອງດ້ວຍ Widget ພື້ນຖານຂອງ Flutter (`Stack`, `Positioned`, `CustomPaint`) ເພື່ອສະແດງຕຳແໜ່ງ ແລະ ເສັ້ນທາງໂດຍບໍ່ຕ້ອງໃຊ້ Google Maps API Key.
- **ຕັ້ງຄ່າຍາດພີ່ນ້ອງ (`lib/screens/emergency_contacts_screen.dart`):** ຈັດການລາຍຊື່ຜູ້ຮັບການແຈ້ງເຕືອນ/ພິກັດ.

## 3. ໂຄງສ້າງໄຟລ໌ໃນ Repository
- `README.md` — ຄຳອະທິບາຍໂປຣແກຣມ ແລະ ລິ້ງເອກະສານ
- `docs/prompt-log.md` — ຕາຕະລາງບັນທຶກການໃຊ້ AI (Prompt Log)
- `lib/main.dart`
- `lib/models/emergency_models.dart`
- `lib/screens/home_screen.dart`
- `lib/screens/nearest_hospital_screen.dart`
- `lib/screens/hospital_map_screen.dart`
- `lib/screens/emergency_contacts_screen.dart`

## 4. ເອກະສານປະກອບ
- Prompt Log: [prompt-log.md](prompt-log.md)

## 5. ສະມາຊິກກຸ່ມ ແລະ ໜ້າທີ່
- *(ຕື່ມຊື່ສະມາຊິກ ແລະ ໜ້າທີ່ໃຫ້ກົງກັບວິດີໂອແນະນຳກຸ່ມ)*
