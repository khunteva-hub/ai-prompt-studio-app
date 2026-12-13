import 'package:flutter/material.dart';

void main() {
  runApp(const AIPromptStudio());
}

class AIPromptStudio extends StatelessWidget {
  const AIPromptStudio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Prompt Studio',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101322),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Prompt Studio'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'สวัสดี ยินดีต้อนรับ',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'พื้นที่จัดการคำสั่ง AI ของคุณ',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 25),
            _menuCard(
              icon: Icons.library_books,
              title: 'คลัง Master Prompt',
              subtitle: 'จัดเก็บและจัดการ Prompt',
            ),
            _menuCard(
              icon: Icons.movie_creation,
              title: 'สร้าง Prompt รีวิวสินค้า',
              subtitle: 'เตรียมคำสั่งสร้างภาพและวิดีโอ',
            ),
            _menuCard(
              icon: Icons.folder,
              title: 'หมวดหมู่ Prompt',
              subtitle: 'จัดระเบียบคำสั่งของคุณ',
            ),
            _menuCard(
              icon: Icons.settings,
              title: 'ตั้งค่า',
              subtitle: 'ปรับแต่งการใช้งาน',
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: const Color(0xFF20263D),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurpleAccent, size: 30),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
