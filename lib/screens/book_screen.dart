import 'package:flutter/material.dart';

import '../data/top_books.dart';
import '../models/book.dart';
import 'book_detail_screen.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  String query = '';

  // Stores each user's rating while the app remains open.
  // Key = book rank
  // Value = user's rating from 1 to 5
  final Map<int, int> userRatings = {};

  List<Book> get filteredBooks {
    final search = query.trim().toLowerCase();

    if (search.isEmpty) {
      return topBooks;
    }

    return topBooks.where((book) {
      return book.title.toLowerCase().contains(search) ||
          book.author.toLowerCase().contains(search);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final books = filteredBooks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Top 50 Books'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search books or authors',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: books.isEmpty
                  ? const Center(
                child: Text('No books found'),
              )
                  : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: books.length,
                separatorBuilder: (_, __) =>
                const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final book = books[index];

                  final userRating =
                      userRatings[book.rank] ?? 0;

                  return Card(
                    elevation: 0,
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      leading: CircleAvatar(
                        child: Text('${book.rank}'),
                      ),
                      title: Text(
                        book.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${book.author} • Goodreads ★ '
                                  '${book.rating.toStringAsFixed(2)}',
                            ),

                            if (userRating > 0) ...[
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Text('Your rating: '),
                                  ...List.generate(
                                    5,
                                        (starIndex) {
                                      return Icon(
                                        starIndex < userRating
                                            ? Icons.star
                                            : Icons.star_border,
                                        size: 18,
                                        color: Colors.amber,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BookDetailScreen(
                              book: book,
                              initialRating:
                              userRatings[book.rank] ?? 0,
                              onRatingChanged: (rating) {
                                setState(() {
                                  userRatings[book.rank] = rating;
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}