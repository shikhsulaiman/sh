import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
// يجب أن يتم توليد هذا الملف بعد تشغيل flutterfire configure
import 'firebase_options.dart';
// الاستيرادات تم تحديثها لـ sh
import 'package:sh/screens/login_screen.dart';
import 'package:sh/screens/home_screen.dart';

// الدالة الرئيسية، نقطة الدخول للتطبيق
void main() async {
  // هذا السطر يضمن أن Flutter جاهز قبل تهيئة Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة Firebase باستخدام الإعدادات المُولّدة
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

// الويدجت الرئيسي للتطبيق
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق المصادقة',
      theme: ThemeData(
        primarySwatch: Colors.indigo, // تغيير اللون الرئيسي إلى Indigo
        appBarTheme: const AppBarTheme(
          color: Colors.indigo,
          elevation: 0,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      // استخدام StreamBuilder للتحقق من حالة المصادقة فوراً
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // عرض مؤشر تحميل أثناء التحقق من حالة المستخدم.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // إذا كان هناك مستخدم مسجل للدخول، اعرض الشاشة الرئيسية.
          if (snapshot.hasData) {
            return const HomeScreen();
          }
          // إذا لم يكن هناك مستخدم مسجل، اعرض شاشة تسجيل الدخول.
          return const LoginScreen();
        },
      ),
    );
  }
}
