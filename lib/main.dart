import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'scr/login.dart'; // Đường dẫn tới file login của bạn

// 1. Thêm chữ "async" vào đây
void main() async {
  // 2. Bắt buộc phải có dòng này để Flutter chuẩn bị sẵn sàng
  WidgetsFlutterBinding.ensureInitialized();
  
  // 3. Khởi động Firebase bằng file cấu hình vừa tạo lúc nãy
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const LoginScreen(),
    );
  }
}