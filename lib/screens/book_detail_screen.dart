import 'package:flutter/material.dart';

import '../models/book.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;

  const BookDetailScreen({
    super.key,
    required this.book,
  });

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  int userRating = 0;

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 42,
                child: Text(
                  '#${book.rank}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),

            const SizedBox(height: 32),

            Text(
              book.title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'by ${book.author}',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                const SizedBox(width: 8),
                Text(
                  'Goodreads Rating: ${book.rating.toStringAsFixed(2)} / 5',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),

            const SizedBox(height: 32),

            Text(
              'Your Review',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Tap a star to rate this book:',
            ),

            const SizedBox(height: 12),

            Row(
              children: List.generate(5, (index) {
                final starNumber = index + 1;

                return IconButton(
                  onPressed: () {
                    setState(() {
                      userRating = starNumber;
                    });
                  },
                  iconSize: 38,
                  icon: Icon(
                    starNumber <= userRating
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                  ),
                );
              }),
            ),

            const SizedBox(height: 8),

            if (userRating > 0)
              Text(
                'You rated this book $userRating out of 5 stars.',
                style: Theme.of(context).textTheme.titleMedium,
              )
            else
              Text(
                'You have not rated this book yet.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

            const SizedBox(height: 32),

            Text(
              'Ranked #${book.rank} on Goodreads’ '
                  '“The 50 Greatest Books of All Time” list.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}