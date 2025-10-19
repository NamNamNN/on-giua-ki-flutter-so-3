import 'package:flutter/material.dart';
import 'bookDetail.dart';

class Book {
  String title;
  String image;
  int available;

  Book({required this.title, required this.image, required this.available});
}

class book extends StatefulWidget {
  const book({super.key});

  @override
  State<book> createState() => _BookPageState();
}

class _BookPageState extends State<book> {
  List<Book> books = [
    Book(title: 'Sách ngữ văn lớp 6 tập 2', image: 'assets/images/book.jpg', available: 10),
    Book(title: 'Toán nâng cao lớp 6', image: 'assets/images/book.jpg', available: 5),
    Book(title: 'Lịch sử Việt Nam', image: 'assets/images/book.jpg', available: 8),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sách'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
        ],
      ),
      body: Column(
        children: [
          // Thanh tab
          Container(
            color: Colors.white,
            child: const TabBarWidget(),
          ),

          // Danh sách sách
          Expanded(
            child: ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Image.asset(book.image, width: 50, height: 60, fit: BoxFit.cover),
                    title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text("Có thể mượn: ${book.available}", style: const TextStyle(color: Colors.blue)),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookDetailPage(book: book),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          // Nút thêm sách
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text("Thêm sách"),
            ),
          ),
        ],
      ),
    );
  }
}

class TabBarWidget extends StatelessWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: const TabBar(
        indicatorColor: Colors.blue,
        labelColor: Colors.blue,
        unselectedLabelColor: Colors.grey,
        tabs: [
          Tab(text: 'Tất cả'),
          Tab(text: 'Thể loại'),
        ],
      ),
    );
  }
}
