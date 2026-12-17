import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ChessCoachApp());
}

class ChessCoachApp extends StatelessWidget {
  const ChessCoachApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chess Coach',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B50),
          brightness: Brightness.light,
        ),
      ),
      home: const ChessHomePage(),
    );
  }
}

class ChessHomePage extends StatelessWidget {
  const ChessHomePage({super.key});

  final List<String> levels = const [
    'Beginner',
    'Intermediate',
    'Advanced',
    'Master',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '♟ Chess Coach',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_outlined),
            tooltip: 'Sign in',
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 20),
              const Text(
                'Master the Game.',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Learn chess step by step, from your first move '
                'to advanced strategies.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF176B50),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.school,
                      color: Colors.white,
                      size: 42,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Your Chess Journey Starts Here',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Unlock lessons, practice moves, '
                      'and become a stronger chess player.',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Learning Levels',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...levels.map(
                (level) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.lock_outline),
                    title: Text(
                      level,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: const Text('Lessons coming soon'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Explore Modules',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text('Openings')),
                  Chip(label: Text('Strategies')),
                  Chip(label: Text('Traps')),
                  Chip(label: Text('Tactics')),
                  Chip(label: Text('Endgames')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
