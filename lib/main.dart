import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:keisha_app/tts_helper.dart';
import 'package:audioplayers/audioplayers.dart';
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
                  if (value == "Flowers") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FlowersDashboard(),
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
class NumbersDashboard extends StatefulWidget {
  const NumbersDashboard({super.key});

  @override
  State<NumbersDashboard> createState() => _NumbersDashboardState();
}

class _NumbersDashboardState extends State<NumbersDashboard> {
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

  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Numbers Dashboard"),
        backgroundColor: const Color.fromARGB(255, 233, 83, 244),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover, // background covers full screen
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 numbers per row
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.0,
          ),
          itemCount: numbers.length,
          itemBuilder: (context, index) {
            final isHovered = hoveredIndex == index;
            return GestureDetector(
              onTapDown: (_) => setState(() => hoveredIndex = index),
              onTapUp: (_) => setState(() => hoveredIndex = null),
              child: AnimatedScale(
                scale: isHovered ? 1.1 : 1.0, // hover zoom animation
                duration: const Duration(milliseconds: 150),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors[index % colors.length],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: isHovered ? 8 : 3,
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: () {
                    TtsHelper.speak(numbers[index]); // 👈 speaks the number
                  },
                  child: Text(
                    numbers[index],
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
class FruitsDashboard extends StatefulWidget {
  const FruitsDashboard({super.key});

  @override
  State<FruitsDashboard> createState() => _FruitsDashboardState();
}

class _FruitsDashboardState extends State<FruitsDashboard> {
  final List<Map<String, String>> fruits = const [
    {"name": "Apple", "image": "assets/fruits/apple.png"},
    {"name": "Banana", "image": "assets/fruits/banana.png"},
    {"name": "Orange", "image": "assets/fruits/orange.png"},
    {"name": "Mango", "image": "assets/fruits/mango.png"},
    {"name": "Grapes", "image": "assets/fruits/grapes.png"},
    {"name": "Strawberry", "image": "assets/fruits/strawberry.png"},
    {"name": "Pineapple", "image": "assets/fruits/pineapple.png"},
    {"name": "Watermelon", "image": "assets/fruits/watermelon.png"},
    {"name": "Avocado", "image": "assets/fruits/avocado.png"},
    {"name": "Cherry", "image": "assets/fruits/cherry.png"},
    {"name": "Atis", "image": "assets/fruits/atis.png"},
    {"name": "Durian", "image": "assets/fruits/durian.png"},
    {"name": "Jackfruit", "image": "assets/fruits/jackfruit.png"},
    {"name": "Mangosteen", "image": "assets/fruits/mangosteen.png"},
    {"name": "Rambutan", "image": "assets/fruits/rambutan.png"},
    {"name": "Sambag", "image": "assets/fruits/sambag.png"},
    {"name": "Santol", "image": "assets/fruits/santol.png"},
    {"name": "Tambis", "image": "assets/fruits/tambis.png"},
  ];

  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fruits Dashboard"),
        backgroundColor: const Color.fromARGB(255, 233, 83, 244),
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
            crossAxisCount: 3, // 3 per row
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: fruits.length,
          itemBuilder: (context, index) {
            final fruit = fruits[index];
            final isHovered = hoveredIndex == index;

            return GestureDetector(
              onTapDown: (_) => setState(() => hoveredIndex = index),
              onTapUp: (_) => setState(() => hoveredIndex = null),
              child: GestureDetector(
                onTap: () {
                  TtsHelper.speak(fruit["name"]!);
                },
                child: AnimatedScale(
                  duration: const Duration(milliseconds: 200),
                  scale: isHovered ? 1.1 : 1.0, // hover zoom
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white.withOpacity(0.85),
                    elevation: isHovered ? 10 : 4,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(fruit["image"]!, fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

//Animal Dashboard
class AnimalsDashboard extends StatefulWidget {
  const AnimalsDashboard({super.key});

  @override
  State<AnimalsDashboard> createState() => _AnimalsDashboardState();
}

class _AnimalsDashboardState extends State<AnimalsDashboard> {
  final player = AudioPlayer();
  int? tappedIndex; // track which card is tapped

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
    {"image": "assets/animals/monkey.png", "sound": "assets/sounds/monkey.mp3"},
    {"image": "assets/animals/panda.png", "sound": "assets/sounds/panda.mp3"},
    {"image": "assets/animals/rabbit.png", "sound": "assets/sounds/rabbit.mp3"},
    {"image": "assets/animals/sheep.png", "sound": "assets/sounds/sheep.mp3"},
    {"image": "assets/animals/snake.png", "sound": "assets/sounds/snake.mp3"},
    {"image": "assets/animals/tiger.png", "sound": "assets/sounds/tiger.mp3"},
    {"image": "assets/animals/zebra.png", "sound": "assets/sounds/zebra.mp3"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Animals Dashboard"),
        backgroundColor: const Color.fromARGB(255, 233, 83, 244),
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
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: animals.length,
          itemBuilder: (context, index) {
            final isTapped = tappedIndex == index;

            return GestureDetector(
              onTapDown: (_) => setState(() => tappedIndex = index),
              onTapUp: (_) async {
                await player.play(
                  AssetSource(
                    animals[index]["sound"]!.replaceFirst("assets/", ""),
                  ),
                );
                await Future.delayed(const Duration(milliseconds: 150));
                setState(() => tappedIndex = null);
              },
              onTapCancel: () => setState(() => tappedIndex = null),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                transform: Matrix4.identity()
                  ..scale(isTapped ? 1.1 : 1.0), // slight zoom on tap
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isTapped
                      ? [
                          BoxShadow(
                            color: Colors.pinkAccent.withOpacity(0.7),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ]
                      : [],
                ),
                child: Card(
                  color: Colors.white.withOpacity(0.85),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: isTapped ? 10 : 4,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      animals[index]["image"]!,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class FlowersDashboard extends StatefulWidget {
  const FlowersDashboard({super.key});

  @override
  State<FlowersDashboard> createState() => _FlowersDashboardState();
}

class _FlowersDashboardState extends State<FlowersDashboard> {
  final List<Map<String, String>> flowers = const [
    {"name": "anthorium", "image": "assets/flowers/anthorium.jpg"},
    {"name": "daisy", "image": "assets/flowers/daisy.jpg"},
    {"name": "ginger_alpina", "image": "assets/flowers/ginger_alpina.jpg"},
    {"name": "hibiscus", "image": "assets/flowers/hibiscus.jpg"},
    {"name": "lily", "image": "assets/flowers/lily.jpg"},
    {"name": "plumeria", "image": "assets/flowers/plumeria.jpg"},
    {"name": "rose", "image": "assets/flowers/rose.jpg"},
    {"name": "sunflower", "image": "assets/flowers/sunflower.jpg"},
    {"name": "tiyala", "image": "assets/flowers/tiyala.jpg"},
    {"name": "tulip", "image": "assets/flowers/tulip.jpg"},
    {"name": "plumeria_red", "image": "assets/flowers/plumeria_red.jpg"},
    {"name": "corpaciulucia", "image": "assets/flowers/corpaciulucia.jpg"},
    {"name": "dhalia", "image": "assets/flowers/dhalia.jpg"},
    {"name": "vermelhas", "image": "assets/flowers/vermelhas.jpg"},
    {"name": "selosia_flower", "image": "assets/flowers/selosiaflower.jpg"},
    {"name": "gumamela", "image": "assets/flowers/gumamela.jpg"},
    {"name": "sun_plant", "image": "assets/flowers/sunplant.jpg"},
    {"name": "santan", "image": "assets/flowers/santan.jpg"},
  ];

  int? tappedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flowers Dashboard"),
        backgroundColor: const Color.fromARGB(255, 233, 83, 244),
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
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: flowers.length,
          itemBuilder: (context, index) {
            final flower = flowers[index];
            final isTapped = tappedIndex == index;

            return GestureDetector(
              onTapDown: (_) => setState(() => tappedIndex = index),
              onTapUp: (_) async {
                // Uncomment when TtsHelper is available
                TtsHelper.speak(flower["name"]!);
                await Future.delayed(const Duration(milliseconds: 150));
                setState(() => tappedIndex = null);
              },
              onTapCancel: () => setState(() => tappedIndex = null),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOut,
                transform: Matrix4.identity()..scale(isTapped ? 1.1 : 1.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isTapped
                      ? [
                          BoxShadow(
                            color: Colors.pinkAccent.withOpacity(0.7),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ]
                      : [],
                ),
                child: Card(
                  color: Colors.white.withOpacity(0.85),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: isTapped ? 10 : 4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          flower["image"]!,
                          fit: BoxFit.contain,
                          height: 80,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
