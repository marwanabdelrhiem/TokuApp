import 'package:flutter/material.dart';
import 'package:test_app/screen/home_page.dart'; // تأكد من المسار الصحيح للـ HomePage

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // الانتقال للصفحة الرئيسية بعد 3 ثواني
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // استخدام نفس هوية الألوان (البني والكريمي)
      backgroundColor: const Color(0xff46322B),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // لو عندك لوجو حطه هنا، لو مفيش هنستخدم أيقونة تعبر عن اللغة
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0XFFFEF6DB),
              child: Icon(
                Icons.translate_rounded,
                size: 60,
                color: Color(0xff46322B),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "TOKU",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 5,
              ),
            ),
            const Text(
              "Learn Japanese the Fun Way",
              style: TextStyle(
                fontSize: 16,
                color: Color(0XFFFEF6DB),
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 50),
            // مؤشر تحميل شيك
            const CircularProgressIndicator(
              color: Color(0XFFFEF6DB),
            ),
          ],
        ),
      ),
    );
  }
}