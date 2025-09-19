import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:keisha_app/tts_helper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // remove debug banner
      title: 'Alphabet Dashboard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AlphabetDashboard(),
    );
  }
}

class AlphabetDashboard extends StatefulWidget {
  const AlphabetDashboard({super.key});

  @override
  State<AlphabetDashboard> createState() => _AlphabetDashboardState();
}

class _AlphabetDashboardState extends State<AlphabetDashboard> {
  String? selectedOption;

  final FlutterTts flutterTts = FlutterTts(); // TTS instance
  final List<String> options = ["Musics", "Numbers", "Fruits", "Flowers"];

  final List<String> letters = List.generate(
    26,
    (index) => String.fromCharCode(65 + index),
  );

  final List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.amber,
    Colors.cyan,
    Colors.brown,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Alphabet Dashboard"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Dropdown Selection
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: DropdownButtonFormField<String>(
              value: selectedOption,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Select an option",
              ),
              items: options.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(option),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedOption = value;
                });

                // Navigate if Numbers is selected
                if (value == "Numbers") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NumbersDashboard(),
                    ),
                  );
                }
              },
            ),
          ),

          // Grid of A-Z Buttons
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // bigger buttons
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.0,
              ),
              itemCount: letters.length,
              itemBuilder: (context, index) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors[index % colors.length],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    TtsHelper.speak(letters[index]); // <-- Speak the letter
                  },
                  child: Text(
                    letters[index],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// ==========================
/// Numbers Dashboard (0–9)
/// ==========================
class NumbersDashboard extends StatelessWidget {
  const NumbersDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> numbers = List.generate(10, (index) => "$index");

    final List<Color> colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.amber,
      Colors.cyan,
      Colors.brown,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Numbers Dashboard"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 per row (bigger numbers)
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.0,
        ),
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: colors[index % colors.length],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              TtsHelper.speak(numbers[index]); // <-- Speak the number
            },
            child: Text(
              numbers[index],
              style: const TextStyle(
                fontSize: 32, // bigger font for numbers
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
    );
  }
}
