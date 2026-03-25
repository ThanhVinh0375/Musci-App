import 'package:flutter/material.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  // Biến lưu trạng thái của ô Checkbox (true là có tích, false là không tích)
  bool _isAgreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Màu nền đen xám
      appBar: AppBar(
        backgroundColor: Colors.transparent, // AppBar trong suốt
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white), // Nút quay lại
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // SingleChildScrollView giúp màn hình có thể cuộn được khi bàn phím hiện lên
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Discover your\nworld of music',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, height: 1.2),
              ),
              const SizedBox(height: 32),
              
              // Ô nhập Email
              _buildTextField('Email'),
              const SizedBox(height: 16),
              
              // Ô nhập Password
              _buildTextField('Password', isPassword: true),
              const SizedBox(height: 8),
              
              // Thanh hiển thị độ mạnh mật khẩu (Strength Indicator)
              const Text('Strength Indicator', style: TextStyle(color: Color(0xFF1DB954), fontSize: 12)),
              const SizedBox(height: 4),
              Container(
                height: 4,
                width: 200, // Chiều dài thanh màu xanh
                decoration: BoxDecoration(color: const Color(0xFF1DB954), borderRadius: BorderRadius.circular(2)),
              ),
              const SizedBox(height: 16),
              
              // Ô nhập Display Name
              _buildTextField('Display Name'),
              const SizedBox(height: 16),
              
              // Phần chọn ngày sinh (Date of Birth)
              const Text('Date of Birth', style: TextStyle(color: Colors.white, fontSize: 14)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Date of Birth', style: TextStyle(color: Colors.grey)),
                    Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Ô Checkbox Điều khoản
              Row(
                children: [
                  Checkbox(
                    value: _isAgreed,
                    onChanged: (value) {
                      setState(() {
                        _isAgreed = value ?? false; // Cập nhật trạng thái khi bấm
                      });
                    },
                    checkColor: Colors.black, // Màu dấu tích
                    activeColor: const Color(0xFF1DB954), // Màu nền ô vuông khi tích
                    side: const BorderSide(color: Colors.grey), // Màu viền khi chưa tích
                  ),
                  const Text('I agree to the ', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const Text('Terms & Conditions', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 24),
              
              // Nút Create Account
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1DB954), // Màu xanh lá Spotify
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Create Account', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 24),
              
              // Dòng chữ Log in ở dưới cùng
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context); // Bấm vào đây để quay lại trang Đăng nhập
                  },
                  child: RichText(
                    text: const TextSpan(
                      text: 'Already have an account? ',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                      children: [
                        TextSpan(text: 'Log in', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // Hàm hỗ trợ tạo các ô nhập chữ (TextField) để đỡ phải viết code lặp đi lặp lại
  Widget _buildTextField(String hint, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword, // Ẩn chữ nếu là mật khẩu
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF2A2A2A), // Màu nền xám của ô nhập
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
      ),
    );
  }
}