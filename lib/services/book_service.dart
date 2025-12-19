import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book.dart';

class BookService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Book>> fetchLocalBooks() async {
    final String response = await rootBundle.loadString('assets/books.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Book.fromJson(json)).toList();
  }

  Stream<List<Book>> fetchFirestoreBooks() {
    return _firestore
        .collection('books')
        .withConverter<Book>(
      // This refers to the static method in your Book model
      fromFirestore: (snapshot, options) => Book.fromFirestore(snapshot, options),
      toFirestore: (book, _) => book.toFirestore(),
    )
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }
}