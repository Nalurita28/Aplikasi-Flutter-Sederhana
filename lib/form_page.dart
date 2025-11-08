import 'package:flutter/material.dart';
import 'result_page.dart'; // Import Halaman 3

class UserData {
  String name;
  String nim;
  String prodi;

  UserData({this.name = '', this.nim = '', this.prodi = ''});
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  // State management dasar untuk menyimpan data input
  UserData _userData = UserData();

  // Controller untuk TextFormField
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nimController = TextEditingController(); // Controller NIM
  final TextEditingController _prodiController = TextEditingController(); // Controller Prodi

  // Contoh penggunaan setState() untuk memperbarui tampilan/state
  void _updateName(String value) {
    setState(() {
      _userData.name = value;
    });
  }

  // Fungsi untuk memproses pengiriman data
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Simpan nilai input saat validasi berhasil
      _userData = UserData(
        name: _nameController.text,
        nim: _nimController.text,
        prodi: _prodiController.text,
      );

      // Navigasi ke ResultPage dan kirim data
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultPage(userData: _userData),
        ),
      );
    }
  }

  // Fitur Tambahan: Reset Form
  void _resetForm() {
    _formKey.currentState!.reset();
    _nameController.clear();
    _nimController.clear();
    _prodiController.clear();
    setState(() {
      _userData = UserData(); // Reset state data
    });
    // Notifikasi SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Form telah dikosongkan!')),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _prodiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Container(
          decoration: BoxDecoration(
          ),
          child: Text(
            "Halaman 2: Form Page",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Preview:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              // Demonstrasi setState()
              Text(
                _userData.name.isEmpty ? 'Belum ada' : _userData.name,
                style: const TextStyle(color: Colors.blueAccent),
              ),
              const SizedBox(height: 20),

              // --- Field 1: Nama ---
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Lengkap',
                  hintText: 'Masukkan nama Anda',
                  border: OutlineInputBorder(),
                ),
                onChanged: _updateName, // Memanggil setState() di _updateName
                validator: (value) {
                  // Aturan Validasi 1: Tidak boleh kosong
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong.';
                  }
                  // Aturan Validasi 2: Batas karakter minimal
                  if (value.length < 3) {
                    return 'Nama harus memiliki minimal 3 karakter.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // --- Field 2: NIM (NIM menggantikan Email) ---
              TextFormField(
                controller: _nimController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'NIM (Nomor Induk Mahasiswa)',
                  hintText: 'Misalnya: C2383207001',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  // Aturan Validasi 1: Tidak boleh kosong
                  if (value == null || value.isEmpty) {
                    return 'NIM tidak boleh kosong.';
                  }
                  // Aturan Validasi 2: Harus alfanumerik (huruf dan angka) dan memiliki panjang yang wajar (misalnya 10 sampai 15 karakter)
                  // Pola regex berikut memastikan nilai hanya mengandung huruf, angka, dan titik/strip (jika diperlukan dalam format NIM)
                  final alphanumeric = RegExp(r'^[a-zA-Z0-9\.\-]+$');

                  if (!alphanumeric.hasMatch(value)) {
                    return 'NIM bisa berisi huruf dan angka.';
                  }
                  if (value.length != 11) {
                    return 'NIM harus terdiri dari 11 digit angka.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // --- Field 3: Prodi (Prodi menggantikan Umur) ---
              TextFormField(
                controller: _prodiController,
                decoration: const InputDecoration(
                  labelText: 'Program Studi (Prodi)',
                  hintText: 'Misalnya: Teknik Informatika',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  // Aturan Validasi 1: Tidak boleh kosong
                  if (value == null || value.isEmpty) {
                    return 'Program Studi tidak boleh kosong.';
                  }
                  // Aturan Validasi 2: Batas karakter minimal
                  if (value.length < 3) {
                    return 'Nama Prodi minimal 3 karakter.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // Tombol Kirim dan Reset
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                    ),
                    child: const Text('Kirim Data'),
                  ),
                  ElevatedButton(
                    onPressed: _resetForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                    ),
                    child: const Text('Reset Form'),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // Tombol kembali ke halaman sebelumnya (HomePage)
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Kembali ke Home Page'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}