import 'package:flutter/material.dart';
import '../screens/mainHome.dart';
import 'register.dart';
import '../database.dart';
import '../widget.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _LoginPageState();
}

class _LoginPageState extends State<login> {
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  void _login() async {
    String username = userController.text.trim();
    String password = passController.text.trim();

    bool isValid = await DatabaseHelper.login(username, password);

    if (isValid) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const mainHome()),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Đăng nhập thất bại'),
          content: const Text('Thông tin tài khoản hoặc mật khẩu không chính xác'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Nền chia làm 2 phần
          Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(color: Colors.blue), // nửa trên xanh
              ),
              Expanded(
                flex: 3,
                child: Container(color: Colors.white), // nửa dưới trắng
              ),
            ],
          ),

          // 🔹 Nội dung chính
          Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'QUẢN LÝ THƯ VIỆN',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Icon(Icons.account_circle, size: 80, color: Colors.blue),
                    const SizedBox(height: 15),
                    TextField(
                      controller: userController,
                      decoration: InputDecoration(
                        labelText: 'Tài khoản',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: passController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Mật khẩu',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text('Quên mật khẩu'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //   children: [
                    //     ElevatedButton(
                    //       onPressed: _login,
                    //       style: ElevatedButton.styleFrom(
                    //         backgroundColor: Colors.blue,
                    //         padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(15),
                    //         ),
                    //       ),
                    //       child: const Text('Đăng nhập'),
                    //     ),
                    //     ElevatedButton(
                    //       onPressed: () {},
                    //       style: ElevatedButton.styleFrom(
                    //         backgroundColor: Colors.lightBlueAccent,
                    //         padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(15),
                    //         ),
                    //       ),
                    //       child: const Text('Đăng ký'),
                    //     ),
                    //   ],
                    // ),
                    Column(
                      children: [
                        MainButton(
                          text: 'Đăng nhập',
                          onPressed: _login,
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
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
