import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../data/quotes.dart';
import '../widgets/custom_button.dart';
import '../widgets/quote_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = Random().nextInt(quotes.length);

  void generateQuote() {
    setState(() {
      int newIndex;
      do {
        newIndex = Random().nextInt(quotes.length);
      } while (newIndex == currentIndex);

      currentIndex = newIndex;
    });
  }

  void shareQuote() {
    Share.share(
      '"${quotes[currentIndex]["quote"]}"\n\n— ${quotes[currentIndex]["author"]}',
    );
  }

  void copyQuote() {
    Clipboard.setData(
      ClipboardData(
        text:
            '"${quotes[currentIndex]["quote"]}"\n- ${quotes[currentIndex]["author"]}',
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Quote copied successfully!"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff5B2EFF),
              Color(0xff8A4DFF),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 15),

                  const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 65,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Random Quote Generator",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 35),

                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: QuoteCard(
                      key: ValueKey(currentIndex),
                      quote: quotes[currentIndex]["quote"]!,
                      author: quotes[currentIndex]["author"]!,
                    ),
                  ),

                  const SizedBox(height: 30),

                  CustomButton(
                    text: "Generate Quote",
                    icon: Icons.refresh,
                    onPressed: generateQuote,
                    backgroundColor: Colors.white,
                    textColor: Colors.deepPurple,
                  ),

                  const SizedBox(height: 15),

                  CustomButton(
                    text: "Share Quote",
                    icon: Icons.share,
                    onPressed: shareQuote,
                    backgroundColor: Colors.deepPurple,
                    textColor: Colors.white,
                  ),

                  const SizedBox(height: 15),

                  CustomButton(
                    text: "Copy Quote",
                    icon: Icons.copy,
                    onPressed: copyQuote,
                    backgroundColor: Colors.orange,
                    textColor: Colors.white,
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}