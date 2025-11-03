import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// 🌟 Main Application Widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true, // Removes the debug banner
      title: 'Flutter UI Challenge',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: HomePage(), // Calls our home screen widget
    );
  }
}

/// 🏠 Home Page Widget
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // A function triggered when the button is clicked
  void _showMessage() {
    print("🎉 Button Clicked! Welcome to Flutter UI Challenge 🚀");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter UI Challenge 🦋',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      // The main content body
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🌟 Welcome Text
              const Text(
                'Welcome to Flutter UI Challenge!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // 🌐 Displaying an Image from the Internet
              Image.network(
                'https://flutter.dev/assets/homepage/carousel/slide_1-layer_0-1a111b6b2d00fb64db17d1cf91edb857ae11472a8a4da2c8fd741d4a7e9f657e.png',
                height: 200,
              ),
              const SizedBox(height: 30),

              // 💬 Interactive Button
              ElevatedButton(
                onPressed: _showMessage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text(
                  'Click Me!',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
