import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:keisha_app/tts_helper.dart';
import 'dart:async';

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
      home:
          const SplashScreen(), // Start with SplashScreen instead of Dashboard
    );
  }
}

/// ==========================
/// Splash Screen (Loading)
/// ==========================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // After 3 seconds, navigate to Alphabet Dashboard
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AlphabetDashboard()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            // Show your app logo instead of the default icon
            Image(
              image: AssetImage("assets/images/app_logo.png"),
              width: 120,
              height: 120,
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
            SizedBox(height: 20),
            Text(
              "Paghulat...",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

/// ==========================
/// Alphabet Dashboard
/// ==========================
class AlphabetDashboard extends StatefulWidget {
  const AlphabetDashboard({super.key});

  @override
  State<AlphabetDashboard> createState() => _AlphabetDashboardState();
}

class _AlphabetDashboardState extends State<AlphabetDashboard> {
  String? selectedOption;

  final FlutterTts flutterTts = FlutterTts(); // TTS instance
  final List<String> options = ["Animals", "Numbers", "Fruits", "Flowers"];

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
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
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
                  // Fruits Navigate
                  if (value == "Fruits") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FruitsDashboard(),
                      ),
                    );
                  }
                  // animals
                  if (value == "Animals") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AnimalsDashboard(),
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
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: GridView.builder(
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
      ),
    );
  }
}

/// ==========================
/// Fruits Dashboard
/// ==========================
class FruitsDashboard extends StatelessWidget {
  const FruitsDashboard({super.key});

  // Fruit list: each has an image + name to speak
  final List<Map<String, String>> fruits = const [
    {"name": "Apple", "image": "assets/fruits/apple.png"},
    {"name": "Banana", "image": "assets/fruits/banana.png"},
    {"name": "Orange", "image": "assets/fruits/orange.png"},
    {"name": "Mango", "image": "assets/fruits/mango.png"},
    {"name": "Grapes", "image": "assets/fruits/grapes.png"},
    {"name": "strawberry", "image": "assets/fruits/strawberry.png"},
    {"name": "pineapple", "image": "assets/fruits/pineapple.png"},
    {"name": "watermelon", "image": "assets/fruits/watermelon.png"},
    {"name": "avoccado", "image": "assets/fruits/avocado.png"},
    {"name": "cherry", "image": "assets/fruits/cherry.png"},
    {"name": "atis", "image": "assets/fruits/atis.png"},
    {"name": "durian", "image": "assets/fruits/durian.png"},
    {"name": "jackfruit", "image": "assets/fruits/jackfruit.png"},
    {"name": "mangosteen", "image": "assets/fruits/mangosteen.png"},
    {"name": "rambutan", "image": "assets/fruits/rambutan.png"},
    {"name": "sambag", "image": "assets/fruits/sambag.png"},
    {"name": "santol", "image": "assets/fruits/santol.png"},
    {"name": "tambis", "image": "assets/fruits/tambis.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fruits")),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 per row (like numbers)
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.0,
          ),
          itemCount: fruits.length,
          itemBuilder: (context, index) {
            final fruit = fruits[index];
            return GestureDetector(
              onTap: () {
                TtsHelper.speak(fruit["name"]!); // 👈 speaks the fruit name
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white.withOpacity(0.2), // light bg
                ),
                child: Image.asset(fruit["image"]!, fit: BoxFit.contain),
              ),
            );
          },
        ),
      ),
    );
  }
}

//Animal dashboard
class AnimalsDashboard extends StatelessWidget {
  const AnimalsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Map of animals and their sounds
    final List<Map<String, String>> animals = [
      {"image": "assets/animals/bee.png", "sound": "assets/sounds/bee.mp3"},
      {"image": "assets/animals/bird.png", "sound": "assets/sounds/bird.mp3"},
      {"image": "assets/animals/cat.png", "sound": "assets/sounds/cat.mp3"},
      {
        "image": "assets/animals/chicken.png",
        "sound": "assets/sounds/chicken.mp3",
      },
      {"image": "assets/animals/cow.png", "sound": "assets/sounds/cow.mp3"},
      {"image": "assets/animals/deer.png", "sound": "assets/sounds/deer.mp3"},
      {"image": "assets/animals/dog.png", "sound": "assets/sounds/dog.mp3"},
      {"image": "assets/animals/duck.png", "sound": "assets/sounds/duck.mp3"},
      {
        "image": "assets/animals/elephant.png",
        "sound": "assets/sounds/elephant.mp3",
      },
      {"image": "assets/animals/horse.png", "sound": "assets/sounds/horse.mp3"},
      {"image": "assets/animals/jeraf.png", "sound": "assets/sounds/jeraf.mp3"},
      {
        "image": "assets/animals/monkey.png",
        "sound": "assets/sounds/monkey.mp3",
      },
      {"image": "assets/animals/panda.png", "sound": "assets/sounds/panda.mp3"},
      {
        "image": "assets/animals/rabbit.png",
        "sound": "assets/sounds/rabbit.mp3",
      },
      {"image": "assets/animals/sheep.png", "sound": "assets/sounds/sheep.mp3"},
      {"image": "assets/animals/snake.png", "sound": "assets/sounds/snake.mp3"},
      {"image": "assets/animals/tiger.png", "sound": "assets/sounds/tiger.mp3"},
      {"image": "assets/animals/zebra.png", "sound": "assets/sounds/zebra.mp3"},
    ];

    //final player = AudioPlayer();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Animals Dashboard"),
        backgroundColor: Colors.brown,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 animals per row
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: animals.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () async {
              //await player.play(AssetSource(
              //  animals[index]["sound"]!.replaceFirst("assets/", ""),
              //));
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  animals[index]["image"]!,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
