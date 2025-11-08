import 'package:flutter/material.dart';
import 'form_page.dart'; // Import UserData yang telah diubah

class ResultPage extends StatelessWidget {
  // Menerima objek UserData sebagai parameter
  final UserData userData;
  const ResultPage({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Container(
          decoration: BoxDecoration(
          ),
          child: Text(
            "Halaman 3: Result Page",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Data Mahasiswa Berhasil Disimpan!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 20),

            // Menggunakan Card untuk tampilan yang rapi
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Output Data
                    _buildResultRow('Nama:', userData.name),
                    _buildResultRow('NIM:', userData.nim), // LABEL NIM
                    _buildResultRow('Prodi:', userData.prodi), // LABEL PRODI
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Tombol "Kembali" untuk navigasi ke halaman sebelumnya (FormPage)
            ElevatedButton(
              onPressed: () {
                // Navigasi: Navigator.pop()
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text('Kembali ke Form'),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pembantu untuk menampilkan setiap baris data
  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}