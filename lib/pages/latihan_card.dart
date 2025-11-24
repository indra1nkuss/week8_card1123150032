import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text("Dashboard"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Card with color"),
            const SizedBox(height: 8),

            // 🔹 Card 1: Tentang Saya
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              shadowColor: Colors.black.withOpacity(0.2),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tentang Saya",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Semuanya akan indah pada waktunya ya. Jadi semua orang harus tetap semangat menjalani hari-harinya dengan penuh harapan dan kerja keras.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Card 2: Profil / Credit Card Style
            Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEB001B), Color(0xFF3A47D5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 12,
                      spreadRadius: 2,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Column(
                    children: [
                      // Foto profil bundar
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/logo_energi1.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "1nkuss",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Consultant Energy",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Statistik
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: const [
                          _StatItem(value: "100", label: "Certificated"),
                          _VerticalDivider(),
                          _StatItem(value: "25 year", label: "Experience"),
                          _VerticalDivider(),
                          _StatItem(value: "250", label: "Project"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
             const SizedBox(height: 10),
Card(
  elevation: 5.0,
  margin: const EdgeInsets.all(16.0),
  shadowColor: Colors.black.withValues(alpha: 0.2),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: const [
      ListTile(
        leading: Icon(
          Icons.install_desktop_rounded,
          size: 50,
          color: Colors.deepPurple,
        ),
        title: Text(
          'Belum ada judul',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          'sebuah judul lagu dari Iwan Fals',
          style: TextStyle(color: Colors.black54),
        ),
      ),
      Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'Card dapat di isi berbagai widget seperti text, image, button, dan lainnya.',
          style: TextStyle(color: Colors.black87, height: 1.4),
          textAlign: TextAlign.justify,
        ),
      ),
    ],
  ),
),
const SizedBox(height: 20),

Card(
  elevation: 8,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),
  child: Container(
    width: 340,
    height: 200,
    decoration: BoxDecoration(
      color: const Color(0xFF1E3A8A),
      borderRadius: BorderRadius.circular(20),
       boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Icon(Icons.credit_card, color: Colors.white70, size: 32),
        Icon(Icons.contactless, color: Colors.white54, size: 32),
      ],
    ),
    const SizedBox(height: 20),
    const Text(
      "5521  1144  4555  7772",
      style: TextStyle(
        color: Colors.white,
        fontSize: 22,
        letterSpacing: 2,
        fontWeight: FontWeight.bold,
      ),
    ),
    const SizedBox(height: 16),
    const Text(
      "Gus 1nkuss",
      style: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
     const Spacer(),
     Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Expiry Date",
            style: TextStyle(color: Colors.white70, fontSize: 12)),
        Text("24/2000",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            )),
      ],
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("CVV", style: TextStyle(color: Colors.white70, fontSize: 12)),
        Text("6986",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            )),
      ],
    ),
    Row(
      children: [
        Stack(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Color(0xFFEB001B),
                shape: BoxShape.circle,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 15),
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Color(0xFFF79E1B),
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
        const Text(
          "Mastercard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ],
),

  ],
    ),
  ),
),


          ],
        ),
      ),
    );
  }
}

// 🔹 Widget kecil untuk angka + label
class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}

// 🔹 Garis vertikal pemisah statistik
class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 35,
      color: Colors.white.withOpacity(0.4),
    );
  }
}
