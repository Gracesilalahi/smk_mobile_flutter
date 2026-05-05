import 'dart:io'; // Untuk mengelola File gambar
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Untuk fitur upload galeri

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PortofolioDashboard(),
  ));
}

// Skema Warna Sesuai Identitas SMK Negeri 3 Balige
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
  // Data State: Daftar Prestasi Utama
  List<Map<String, dynamic>> achievements = [
    {
      "id": "1",
      "judul": "Juara 1 Olimpiade Matematika",
      "kategori": "Akademik",
      "tahun": "2024",
      "user": "Ahmad Rizki",
      "isGroup": false,
      "image": null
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
  ];

  // Fungsi untuk Menambah atau Mengupdate Data secara Real-time
  void _saveAchievement(Map<String, dynamic> data) {
    setState(() {
      if (data.containsKey('id') && data['id'] != null) {
        // Logika EDIT
        int index = achievements.indexWhere((element) => element['id'] == data['id']);
        if (index != -1) {
          achievements[index] = data;
        }
      } else {
        // Logika TAMBAH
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

            // Tombol Tambah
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

            // Search Box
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

            // Mapping List ke Kartu
            ...achievements.map((item) => prestasiCard(context, item)).toList(),
          ],
        ),
      ),
    );
  }

  Widget prestasiCard(BuildContext context, Map<String, dynamic> item) {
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
          if (item['image'] != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.file(item['image'] as File, height: 150, width: double.infinity, fit: BoxFit.cover),
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(item['judul'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: navySmk))),
              const Icon(Icons.more_vert, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              tagLabel(item['kategori'], const Color(0xFFFFF7ED), const Color(0xFFF97316)),
              const SizedBox(width: 8),
              tagLabel(item['tahun'], const Color(0xFFF1F5F9), navySmk),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: actionBtn(Icons.visibility, "Detail", navySmk, Colors.white,
                  onPress: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PortofolioDetail(item: item))))),
              const SizedBox(width: 12),
              Expanded(child: actionBtn(Icons.edit, "Edit", const Color(0xFFE2E8F0), grayText,
                  onPress: () => Navigator.push(context,
                      MaterialPageRoute(builder: (context) => PortofolioForm(
                        initialData: item,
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
}

// --- HALAMAN DETAIL (READ-ONLY) ---
class PortofolioDetail extends StatelessWidget {
  final Map<String, dynamic> item;
  const PortofolioDetail({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Detail Portofolio", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: navySmk)),
            const Text("Informasi lengkap pencapaian siswa", style: TextStyle(color: grayText, fontSize: 14)),
            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  detailViewItem("Nama Prestasi", item['judul']),
                  detailViewItem("Kategori", item['kategori']),
                  detailViewItem("Tahun", item['tahun']),
                  detailViewItem("Nama Siswa", item['user']),

                  const Text("Dokumen Pendukung", style: TextStyle(fontWeight: FontWeight.bold, color: navySmk, fontSize: 14)),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0xFFCBD5E1)),
                    ),
                    child: item['image'] != null
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.file(item['image'] as File, fit: BoxFit.cover),
                    )
                        : const Center(child: Text("Tidak ada dokumen", style: TextStyle(color: grayText))),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailViewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: navySmk, fontSize: 14)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(10)),
            child: Text(value, style: const TextStyle(fontSize: 15, color: navySmk, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN FORM (TAMBAH/EDIT) ---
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
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    judulController = TextEditingController(text: widget.initialData?['judul'] ?? '');
    kategoriController = TextEditingController(text: widget.initialData?['kategori'] ?? '');
    tahunController = TextEditingController(text: widget.initialData?['tahun'] ?? '2024');
    _selectedImage = widget.initialData?['image'] as File?;
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _selectedImage = File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isEdit = widget.initialData != null;

    return Scaffold(
      backgroundColor: bgLight,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(isEdit ? "Edit Portofolio" : "Tambah Portofolio",
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: navySmk)),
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
                      child: _selectedImage == null
                          ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.cloud_upload, size: 45, color: Color(0xFF94A3B8)),
                          Text("Klik untuk pilih gambar", style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                        ],
                      )
                          : ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.file(_selectedImage!, fit: BoxFit.cover, width: double.infinity),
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
                      "image": _selectedImage,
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
}

// --- GLOBAL WIDGETS ---
PreferredSizeWidget customAppBar() {
  return AppBar(
    backgroundColor: navySmk,
    elevation: 5,
    iconTheme: const IconThemeData(color: Colors.white),
    title: const Text("SMK NEGERI 3 BALIGE", style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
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