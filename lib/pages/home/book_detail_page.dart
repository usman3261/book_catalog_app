import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/book.dart';

class BookDetailPage extends StatelessWidget {
  final Book book;

  const BookDetailPage({super.key, required this.book});

  // Helper function to launch any URL securely
  Future<void> _launchExternalUrl(BuildContext context, String urlString) async {
    if (urlString.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Link not available for this book')),
      );
      return;
    }

    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open $urlString')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Book Cover
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  book.coverUrl,
                  height: 300, width: 200, fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(height: 300, width: 200, color: Colors.grey[300], child: const Icon(Icons.book)),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // DUAL DIRECT BUTTONS

            Row(
              children: [
                // Button 1: Wikipedia (Direct Page)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _launchExternalUrl(context, book.downloadUrl),
                    icon: const FaIcon(FontAwesomeIcons.wikipediaW, size: 16),
                    label: const Text('Wikipedia'),
                  ),
                ),
                const SizedBox(width: 12),

                // Button 2: PDF Drive (Direct Book Page)
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchExternalUrl(context, book.fileUrl),
                    icon: const FaIcon(FontAwesomeIcons.filePdf, size: 16),
                    label: const Text('PDF Drive'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
            Text(book.description, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}