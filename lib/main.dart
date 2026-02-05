import 'package:flutter/material.dart';

// --- 1. จุดเริ่มต้นของแอปพลิเคชัน ---
void main() {
  runApp(const App2());
}

// --- 2. ตัวกำหนดตั้งค่าพื้นฐานของแอป ---
class App2 extends StatelessWidget {
  const App2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal, // กำหนดโทนสีหลักของแอป
      ),
      home: const ProfilePage(),
    );
  }
}

// --- 3. หน้าแสดงผลโปรไฟล์ ---
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ใช้ Stack เพื่อทำพื้นหลังไล่เฉดสี (Gradient)
      body: Stack(
        children: [
          // ส่วนพื้นหลัง
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.teal, Colors.white],
              ),
            ),
          ),
          // ส่วนเนื้อหา
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // รูปโปรไฟล์พร้อมเงา
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 80,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 75,
                          backgroundImage: NetworkImage(
                            'https://scontent.fcnx1-1.fna.fbcdn.net/v/t39.30808-6/476835214_638359032035400_3423046640305558898_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=f727a1&_nc_eui2=AeGrvpYuB_J9AhmpyQ4YNtXPiuFrCYBSxoiK4WsJgFLGiPDHD3xACISCNkEUkpbMhG4w-ok52JWwcIJ5_Ch10n2V&_nc_ohc=5YLWkWwfr28Q7kNvwGVbavR&_nc_oc=AdnmWY-7lBPA1Nb3-GDQFuCrdwiWdkJVApVpziXrr-x7B1LsmumZETdT4s_oI9mtCMY&_nc_zt=23&_nc_ht=scontent.fcnx1-1.fna&_nc_gid=sLelKoAaeilE2kwQ1b8t9g&oh=00_AftIU0htjffXeWkA_XkUw24_vtpTLbwjwx-AiOh0mMf_pQ&oe=6986218D',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // ชื่อชื่อ-นามสกุล
                    const Text(
                      'Thanaphat Buasrithong',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF004D40),
                      ),
                    ),
                    
                    // ตำแหน่ง
                    const Text(
                      'FLUTTER DEVELOPER MASTER',
                      style: TextStyle(
                        fontSize: 16,
                        letterSpacing: 2.0,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    
                    const SizedBox(
                      width: 150,
                      child: Divider(height: 40, thickness: 1),
                    ),
                    
                    // การ์ดข้อมูลติดต่อ (สร้างเป็น Helper Widget ด้านล่าง)
                    _buildInfoCard(
                      icon: Icons.phone,
                      text: '097-183-4987',
                    ),
                    _buildInfoCard(
                      icon: Icons.email,
                      text: 'nam34987@email.com',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget สำหรับสร้างการ์ดข้อมูล
  Widget _buildInfoCard({required IconData icon, required String text}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(
          text,
          style: const TextStyle(fontSize: 16, color: Colors.teal),
        ),
      ),
    );
  }
}