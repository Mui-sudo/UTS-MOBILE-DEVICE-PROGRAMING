import 'package:flutter/material.dart';

void main() {
  runApp(const HospitalApp());
}

// ==========================================
// PALET WARNA (Sesuai Gambar)
// ==========================================
const Color clrDarkGreen = Color(0xFF12372A);
const Color clrMedGreen = Color(0xFF436850);
const Color clrLightGreen = Color(0xFFADBC9F);
const Color clrCream = Color(0xFFFBFADA);

class HospitalApp extends StatelessWidget {
  const HospitalApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistem Data RS',
      theme: ThemeData(
        // Background utama menggunakan warna Cream
        scaffoldBackgroundColor: clrCream,
        appBarTheme: const AppBarTheme(
          backgroundColor: clrDarkGreen,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: clrCream),
          titleTextStyle: TextStyle(
            color: clrCream,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        // Mengatur default teks ke Dark Green agar sangat jelas terbaca di atas Cream
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: clrDarkGreen, fontSize: 16),
          bodyMedium: TextStyle(color: clrDarkGreen, fontSize: 14),
          titleLarge: TextStyle(
              color: clrDarkGreen, fontWeight: FontWeight.bold, fontSize: 22),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: clrMedGreen, // Tombol menggunakan Medium Green
            foregroundColor: clrCream, // Teks tombol Cream
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

// ==========================================
// SCREEN 1: DASHBOARD / HOME
// ==========================================
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RS Bina Sehat'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selamat Datang, Admin',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: clrDarkGreen,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Ringkasan Data Pasien Hari Ini',
                style: TextStyle(
                  fontSize: 16,
                  color: clrMedGreen,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 30),

              // Widget Dasar: Row dan Container untuk Kartu Statistik
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard('Total Pasien', '100', Icons.people,
                        clrMedGreen, clrCream),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard('Kamar Tersedia', '28', Icons.bed,
                        clrLightGreen, clrDarkGreen),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard('Dokter Jaga', '15',
                        Icons.medical_services, clrLightGreen, clrDarkGreen),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard('Kondisi Darurat', '3', Icons.warning,
                        clrDarkGreen, clrCream),
                  ),
                ],
              ),

              const SizedBox(height: 50),

              // Tombol Navigasi ke Screen 2
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const PatientListScreen()),
                    );
                  },
                  icon: const Icon(Icons.list_alt),
                  label: const Text(
                    'Lihat Daftar Pasien',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi bantuan untuk membuat kartu statistik agar rapi
  Widget _buildStatCard(String title, String value, IconData icon,
      Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: textColor, size: 30),
          const SizedBox(height: 16),
          Text(
            value,
            style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w900, color: textColor),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w500, color: textColor),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// DATA DUMMY PASIEN
// ==========================================
final List<Map<String, String>> patients = [
  {
    'id': 'RM-001',
    'name': 'Ahmad Fauzi',
    'diagnosa': 'Demam Berdarah',
    'ruang': 'Melati 01',
    'status': 'Rawat Inap'
  },
  {
    'id': 'RM-002',
    'name': 'Siti Aminah',
    'diagnosa': 'Tifus',
    'ruang': 'Anggrek 04',
    'status': 'Pemulihan'
  },
  {
    'id': 'RM-003',
    'name': 'Budi Santoso',
    'diagnosa': 'Asma Berulang',
    'ruang': 'IGD',
    'status': 'Kritis'
  },
  {
    'id': 'RM-004',
    'name': 'Rina Kartika',
    'diagnosa': 'Maag Akut',
    'ruang': 'Mawar 02',
    'status': 'Rawat Inap'
  },
  {
    'id': 'RM-005',
    'name': 'Doni Pratama',
    'diagnosa': 'Fraktur Kaki',
    'ruang': 'Dahlia 05',
    'status': 'Pasca Operasi'
  },
  {
    'id': 'RM-005',
    'name': 'Saskiatus safira',
    'diagnosa': 'Bronkitis',
    'ruang': 'Anggrek 06',
    'status': 'Pasca Operasi'
  },
];

// ==========================================
// SCREEN 2: DAFTAR PASIEN
// ==========================================
class PatientListScreen extends StatelessWidget {
  const PatientListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pasien'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: patients.length,
          itemBuilder: (context, index) {
            final patient = patients[index];
            return Card(
              color: clrLightGreen, // Background kartu
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                leading: const CircleAvatar(
                  backgroundColor: clrDarkGreen,
                  child: Icon(Icons.person, color: clrCream),
                ),
                title: Text(
                  patient['name']!,
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, color: clrDarkGreen),
                ),
                subtitle: Text(
                  'No. RM: ${patient['id']}\nRuang: ${patient['ruang']}',
                  style: const TextStyle(color: clrDarkGreen, height: 1.5),
                ),
                trailing: const Icon(Icons.arrow_forward_ios,
                    color: clrMedGreen, size: 20),
                onTap: () {
                  // Navigasi ke Screen 3 dengan membawa data pasien
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          PatientDetailScreen(patientData: patient),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 3: DETAIL PASIEN
// ==========================================
class PatientDetailScreen extends StatelessWidget {
  final Map<String, String> patientData;

  const PatientDetailScreen({Key? key, required this.patientData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekam Medis Pasien'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar Pasien
              const CircleAvatar(
                radius: 50,
                backgroundColor: clrMedGreen,
                child: Icon(Icons.person, size: 60, color: clrCream),
              ),
              const SizedBox(height: 20),
              Text(
                patientData['name']!,
                style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: clrDarkGreen),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: clrDarkGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'ID: ${patientData['id']}',
                  style: const TextStyle(
                      color: clrCream, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 40),

              // Widget Dasar: Container untuk Detail Data
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: clrLightGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // PERBAIKAN: Menggunakan Container untuk memberikan Border bawah
                    Container(
                      padding: const EdgeInsets.only(bottom: 8),
                      decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(color: clrMedGreen, width: 2)),
                      ),
                      child: const Text(
                        'Informasi Klinis',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: clrDarkGreen),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildDetailRow(Icons.medical_information, 'Diagnosa',
                        patientData['diagnosa']!),
                    const Divider(color: clrMedGreen, height: 30),
                    _buildDetailRow(
                        Icons.meeting_room, 'Ruangan', patientData['ruang']!),
                    const Divider(color: clrMedGreen, height: 30),
                    _buildDetailRow(Icons.monitor_heart, 'Status Perawatan',
                        patientData['status']!),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Tombol kembali
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Tutup Detail',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi bantuan untuk merapikan baris informasi
  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: clrDarkGreen, size: 28),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 14,
                      color: clrMedGreen,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(value,
                  style: const TextStyle(
                      fontSize: 18,
                      color: clrDarkGreen,
                      fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ],
    );
  }
}
