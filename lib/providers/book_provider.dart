import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/book.dart';
import '../services/book_service.dart';

// 1. Holds the current search text
final searchQueryProvider = StateProvider<String>((ref) => '');

// 2. Fetches the initial list from JSON
final booksProvider = FutureProvider<List<Book>>((ref) async {
  return await BookService().fetchLocalBooks();
});

// 3. The logic that combines the search query with the book list
final filteredBooksProvider = Provider<AsyncValue<List<Book>>>((ref) {
  final allBooksAsync = ref.watch(booksProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();

  return allBooksAsync.whenData((books) {
    if (query.isEmpty) return books;
    return books.where((book) {
      return book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);
    }).toList();
  });
});