import 'dart:io'; // Tambahan untuk mengelola File
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Tambahan untuk pilih gambar

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PortofolioDashboard(),
  ));
}

// Skema Warna Sesuai Gambar
const Color navySmk = Color(0xFF0A1D37);
const Color yellowSmk = Color(0xFFFFB703);
const Color bgLight = Color(0xFFF3F4F6);
const Color grayText = Color(0xFF64748B);

class PortofolioDashboard extends StatefulWidget {
  const PortofolioDashboard({super.key});

  @override
  State<PortofolioDashboard> createState() => _PortofolioDashboardState();
}

class _PortofolioDashboardState extends State<PortofolioDashboard> {
  // Data State: Daftar Prestasi (Ditambah field 'image')
  List<Map<String, dynamic>> achievements = [
    {
      "id": "1",
      "judul": "Juara 1 Olimpiade Matematika",
      "kategori": "Akademik",
      "tahun": "2024",
      "user": "Ahmad Rizki",
      "isGroup": false,
      "image": null // Tempat menyimpan file gambar
    },
    {
      "id": "2",
      "judul": "Juara 2 Lomba Basket Tingkat Provinsi",
      "kategori": "Olahraga",
      "tahun": "2024",
      "user": "Tim Basket Putra",
      "isGroup": true,
      "image": null
    },
    {
      "id": "3",
      "judul": "Juara 1 Festival Tari Tradisional",
      "kategori": "Seni",
      "tahun": "2023",
      "user": "Siti Nurhaliza",
      "isGroup": false,
      "image": null
    },
  ];

  // Fungsi untuk Menambah atau Mengupdate Data
  void _saveAchievement(Map<String, dynamic> data) {
    setState(() {
      if (data.containsKey('id')) {
        int index = achievements.indexWhere((element) => element['id'] == data['id']);
        if (index != -1) {
          achievements[index] = data;
        }
      } else {
        data['id'] = DateTime.now().millisecondsSinceEpoch.toString();
        data['user'] = "Grace Sania Silalahi";
        data['isGroup'] = false;
        achievements.insert(0, data);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb
            Row(
              children: const [
                Text("Admin", style: TextStyle(color: grayText, fontSize: 12)),
                Icon(Icons.chevron_right, size: 14, color: grayText),
                Text("Prestasi", style: TextStyle(color: navySmk, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 15),
            const Text("Portofolio", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: navySmk)),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: dropDownSimulasi("Semua Kategori")),
                const SizedBox(width: 10),
                Expanded(child: dropDownSimulasi("Semua Tahun")),
              ],
            ),
            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PortofolioForm(onSave: _saveAchievement))
                ),
                icon: const Icon(Icons.add, color: navySmk, size: 20),
                label: const Text("Tambah Prestasi", style: TextStyle(fontWeight: FontWeight.w900, color: navySmk)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: yellowSmk,
                  elevation: 2,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search, color: grayText),
                      hintText: "Cari prestasi...",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: Container(height: 35, decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)))),
                      const SizedBox(width: 10),
                      Expanded(child: Container(height: 35, decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)))),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Daftar Kartu Dinamis
            ...achievements.map((item) => prestasiCard(
                context,
                item['judul'],
                item['kategori'],
                item['tahun'],
                item['user'],
                item['isGroup'],
                item
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget prestasiCard(BuildContext context, String judul, String kat, String tahun, String user, bool isGroup, Map<String, dynamic> rawData) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tampilkan Preview Gambar jika ada
          if (rawData['image'] != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.file(rawData['image'] as File, height: 150, width: double.infinity, fit: BoxFit.cover),
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(judul, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: navySmk))),
              const Icon(Icons.more_vert, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              tagLabel(kat,
                  kat == "Akademik" ? const Color(0xFFFFF7ED) : kat == "Olahraga" ? const Color(0xFFEFF6FF) : const Color(0xFFFEF2F2),
                  kat == "Akademik" ? const Color(0xFFF97316) : kat == "Olahraga" ? const Color(0xFF2563EB) : Colors.red),
              const SizedBox(width: 8),
              tagLabel(tahun, const Color(0xFFF1F5F9), navySmk),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Icon(isGroup ? Icons.group : Icons.person, size: 16, color: grayText),
              const SizedBox(width: 6),
              Text(user, style: const TextStyle(color: grayText, fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: actionBtn(Icons.visibility, "Detail", navySmk, Colors.white)),
              const SizedBox(width: 12),
              Expanded(child: actionBtn(Icons.edit, "Edit", const Color(0xFFE2E8F0), grayText,
                  onPress: () => Navigator.push(context,
                      MaterialPageRoute(builder: (context) => PortofolioForm(
                        initialData: rawData,
                        onSave: _saveAchievement,
                      ))
                  ))),
            ],
          )
        ],
      ),
    );
  }

  Widget tagLabel(String text, Color bg, Color txt) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: TextStyle(color: txt, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  Widget actionBtn(IconData icon, String text, Color bg, Color txt, {VoidCallback? onPress}) {
    return ElevatedButton.icon(
      onPressed: onPress ?? () {},
      icon: Icon(icon, size: 16, color: txt),
      label: Text(text, style: TextStyle(color: txt, fontSize: 13, fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget dropDownSimulasi(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)), const Icon(Icons.keyboard_arrow_down)],
      ),
    );
  }
}

class PortofolioForm extends StatefulWidget {
  final Map<String, dynamic>? initialData;
  final Function(Map<String, dynamic>) onSave;

  const PortofolioForm({super.key, this.initialData, required this.onSave});

  @override
  State<PortofolioForm> createState() => _PortofolioFormState();
}

class _PortofolioFormState extends State<PortofolioForm> {
  late TextEditingController judulController;
  late TextEditingController kategoriController;
  late TextEditingController tahunController;
  File? _image; // Variabel untuk menyimpan gambar yang dipilih
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    judulController = TextEditingController(text: widget.initialData?['judul'] ?? '');
    kategoriController = TextEditingController(text: widget.initialData?['kategori'] ?? '');
    tahunController = TextEditingController(text: widget.initialData?['tahun'] ?? '2024');
    _image = widget.initialData?['image'] as File?;
  }

  // Fungsi untuk memicu pemilihan gambar
  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isEdit = widget.initialData != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(isEdit ? "Edit Portofolio" : "Tambah Portofolio",
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: navySmk)),
            const Text("Pencapaian siswa-siswi SMA Negeri 3 Balige", style: TextStyle(color: grayText, fontSize: 14)),
            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  formInput("Nama Prestasi", "Masukkan nama portofolio", judulController),
                  formInput("Kategori", "Contoh: Akademik", kategoriController),
                  formInput("Tahun", "2024", tahunController),

                  const Text("Upload Dokumen", style: TextStyle(fontWeight: FontWeight.bold, color: navySmk)),
                  const SizedBox(height: 10),

                  // Kotak Upload yang bisa diklik
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      width: double.infinity,
                      height: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFCBD5E1), style: BorderStyle.solid),
                        borderRadius: BorderRadius.circular(15),
                        color: const Color(0xFFF8FAFC),
                      ),
                      child: _image == null
                          ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.cloud_upload, size: 45, color: Color(0xFF94A3B8)),
                          SizedBox(height: 5),
                          Text("Klik untuk pilih gambar", style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                        ],
                      )
                          : ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.file(_image!, fit: BoxFit.cover, width: double.infinity),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  btnForm("Tolak", const Color(0xFFEF4444), Icons.close, Colors.white),
                  const SizedBox(height: 12),
                  btnForm("Batal", grayText, Icons.block, Colors.white, onPress: () => Navigator.pop(context)),
                  const SizedBox(height: 12),
                  btnForm("Save", yellowSmk, Icons.save, navySmk, onPress: () {
                    Map<String, dynamic> newData = {
                      "judul": judulController.text,
                      "kategori": kategoriController.text,
                      "tahun": tahunController.text,
                      "image": _image, // Sertakan image dalam data yang disimpan
                    };
                    if (isEdit) newData['id'] = widget.initialData!['id'];
                    if (isEdit) newData['user'] = widget.initialData!['user'];
                    if (isEdit) newData['isGroup'] = widget.initialData!['isGroup'];

                    widget.onSave(newData);
                    Navigator.pop(context);
                  }),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text("Portofolio Terbaru", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: navySmk)),
            const SizedBox(height: 15),
            recentItem("Juara 1 Olimpiade Matematika", "Akademik • 2024", Icons.emoji_events),
            recentItem("Juara 2 Lomba Karya Tulis", "Akademik • 2024", Icons.stars),
          ],
        ),
      ),
    );
  }

  Widget formInput(String label, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: navySmk, fontSize: 14)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            ),
          ),
        ],
      ),
    );
  }

  Widget btnForm(String label, Color bg, IconData icon, Color txt, {VoidCallback? onPress}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPress ?? () {},
        icon: Icon(icon, size: 20, color: txt),
        label: Text(label, style: TextStyle(color: txt, fontWeight: FontWeight.w900, fontSize: 16)),
        style: ElevatedButton.styleFrom(backgroundColor: bg, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), elevation: 2),
      ),
    );
  }

  Widget recentItem(String title, String sub, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: navySmk, fontSize: 14)),
            Text(sub, style: const TextStyle(color: grayText, fontSize: 12)),
          ]),
          CircleAvatar(backgroundColor: yellowSmk, child: Icon(icon, color: navySmk, size: 20)),
        ],
      ),
    );
  }
}

// Widget AppBar Custom
PreferredSizeWidget customAppBar() {
  return AppBar(
    backgroundColor: navySmk,
    elevation: 5,
    iconTheme: const IconThemeData(color: Colors.white),
    title: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: const BoxDecoration(color: yellowSmk, shape: BoxShape.circle),
          child: const Icon(Icons.school, size: 20, color: navySmk),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("SMK NEGERI 3", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
            Text("BALIGE", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: yellowSmk)),
          ],
        ),
      ],
    ),
    actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.menu, color: Colors.white, size: 28))],
  );
}