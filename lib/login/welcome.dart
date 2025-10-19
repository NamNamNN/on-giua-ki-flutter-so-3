import 'package:flutter/material.dart';
import 'login.dart';
import 'register.dart';
import '../widget.dart';

class welcome extends StatelessWidget {
  const welcome({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Nửa trên màu xanh
          Container(
            height: size.height * 0.45,
            decoration: const BoxDecoration(
              color: Colors.blueAccent,
              // borderRadius: BorderRadius.only(
              //   bottomLeft: Radius.circular(40),
              //   bottomRight: Radius.circular(40),
              // ),
            ),
          ),

          // Nội dung chính
          Align(
            alignment: Alignment.center,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Ảnh minh họa
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      'assets/images/book.jpg',
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Tiêu đề
                  const Text(
                    'HỆ THỐNG QUẢN LÝ THƯ VIỆN',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Mô tả ngắn
                  const Text(
                    'Ứng dụng hỗ trợ bạn mượn và trả sách nhanh chóng, '
                        'tiện lợi, dễ sử dụng và hiện đại.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Nút bắt đầu
                  MainButton(
                    text: 'Đăng nhập',
                    onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const login()),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  MainButton(
                    text: 'Đăng ký',
                    color: Colors.lightBlueAccent,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const register()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
