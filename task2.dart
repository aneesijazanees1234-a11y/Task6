import 'dart:math';
import 'package:flutter/material.dart';

class MotivationalApp extends StatelessWidget {
  const MotivationalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuotePage(),
    );
  }
}

class QuotePage extends StatefulWidget {
  const QuotePage({super.key});

  @override
  State<QuotePage> createState() => _QuotePageState();
}

class _QuotePageState extends State<QuotePage> {
  // quotes list
  final List<String> quotes = [
    "Believe in yourself and all that you are.",
    "Push yourself, because no one else is going to do it for you.",
    "Dream it. Wish it. Do it.",
    "Success doesn’t just find you, you have to go out and get it.",
    "Great things never come from comfort zones."
  ];

  // random number generator
  final Random random = Random();
  late String currentQuote;

  @override
  void initState() {
    super.initState();
    // start with first random quote
    currentQuote = quotes[random.nextInt(quotes.length)];
  }

  void showRandomQuote() {
    setState(() {
      currentQuote = quotes[random.nextInt(quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // anywhere on screen tap
      onTap: showRandomQuote,
      child: Scaffold(
        backgroundColor: Colors.blueAccent,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              currentQuote,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        bottomNavigationBar: const Padding(
          padding: EdgeInsets.all(10),
          child: Text(
            "👉 Tap anywhere for a new quote",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
