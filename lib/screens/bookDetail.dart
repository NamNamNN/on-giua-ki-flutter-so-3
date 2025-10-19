import 'package:flutter/material.dart';
import 'book.dart';

class BookDetailPage extends StatefulWidget {
  final Book book;
  const BookDetailPage({super.key, required this.book});

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  late TextEditingController titleController;
  late TextEditingController authorController;
  late TextEditingController publisherController;
  late TextEditingController yearController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.book.title);
    authorController = TextEditingController();
    publisherController = TextEditingController();
    yearController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin sách'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Hình ảnh
            Row(
              children: [
                const Icon(Icons.image, size: 40, color: Colors.grey),
                const SizedBox(width: 10),
                Image.asset(widget.book.image, width: 80, height: 100),
              ],
            ),
            const SizedBox(height: 20),

            // Các ô nhập
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Tên sách *'),
            ),
            TextField(
              controller: authorController,
              decoration: const InputDecoration(labelText: 'Tác giả *'),
            ),
            TextField(
              controller: publisherController,
              decoration: const InputDecoration(labelText: 'Nhà xuất bản *'),
            ),
            TextField(
              controller: yearController,
              decoration: const InputDecoration(labelText: 'Năm xuất bản *'),
            ),

            const SizedBox(height: 25),

            // Nút hành động
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    // xóa sách
                    Navigator.pop(context);
                  },
                  child: const Text("Xóa sách"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () {
                    // cập nhật
                    Navigator.pop(context);
                  },
                  child: const Text("Cập nhật"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
