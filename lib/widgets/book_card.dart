import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/book.dart'; // Path adjusted for lib/widgets/ folder

class BookCard extends StatelessWidget {
  final Book book;
  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      elevation: 3,
      child: ListTile(
        onTap: () => context.pushNamed('bookDetail', extra: book),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Image.network(
            book.coverUrl,
            width: 50,
            height: 75,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.book, size: 40),
          ),
        ),
        title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(book.author),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}