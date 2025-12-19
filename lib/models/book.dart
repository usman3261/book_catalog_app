import 'package:cloud_firestore/cloud_firestore.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String downloadUrl;
  final String fileUrl;
  final String description;
  final String genre;
  final int year;
  final int pageCount;

  Book({
    required this.id, required this.title, required this.author,
    required this.coverUrl, required this.downloadUrl, required this.fileUrl,
    required this.description, required this.genre, required this.year,
    required this.pageCount,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      author: json['author'] ?? '',
      coverUrl: json['coverUrl'] ?? '',
      downloadUrl: json['downloadUrl'] ?? '',
      fileUrl: json['fileUrl'] ?? '',
      description: json['description'] ?? '',
      genre: json['genre'] ?? '',
      year: json['year'] ?? 0,
      pageCount: json['pageCount'] ?? 0,
    );
  }

  // This MUST match the names used in BookService
  static Book fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot, SnapshotOptions? options) {
    final data = snapshot.data()!;
    return Book.fromJson({...data, 'id': snapshot.id});
  }

  Map<String, Object?> toFirestore() {
    return {
      'title': title, 'author': author, 'coverUrl': coverUrl,
      'download_url': downloadUrl, 'fileUrl': fileUrl,
      'description': description, 'genre': genre,
      'year': year, 'pageCount': pageCount,
    };
  }
}