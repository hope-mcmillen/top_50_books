import 'package:flutter/material.dart';

import '../models/book.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;
  final int initialRating;
  final ValueChanged<int> onRatingChanged;

  const BookDetailScreen({
    super.key,
    required this.book,
    required this.initialRating,
    required this.onRatingChanged,
  });

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  late int userRating;

  @override
  void initState() {
    super.initState();
    userRating = widget.initialRating;
  }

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

            Row(
              children: List.generate(5, (index) {
                final starNumber = index + 1;

                return IconButton(
                  onPressed: () {
                    setState(() {
                      userRating = starNumber;
                    });

                    widget.onRatingChanged(starNumber);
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

            if (userRating > 0)
              Text(
                'You rated this book $userRating out of 5 stars.',
              ),
          ],
        ),
      ),
    );
  }
}