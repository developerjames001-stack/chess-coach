import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';
import 'services/auth_service.dart';
import 'repositories/progress_repository.dart';
import 'models/learning_progress.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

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

class ChessHomePage extends StatefulWidget {
  const ChessHomePage({super.key});

  @override
  State<ChessHomePage> createState() => _ChessHomePageState();
}

class _ChessHomePageState extends State<ChessHomePage> {
  final _auth = AuthService.instance;
  final _progressRepository = ProgressRepository();

  bool _busy = false;
  String? _error;

  final List<String> levels = const [
    'Beginner',
    'Intermediate',
    'Advanced',
    'Master',
  ];

  Future<void> _signIn() async {
    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await _auth.signInWithGoogle();
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signOut() async {
    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await _auth.signOut();
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _accountSection(User? user) {
    if (user == null) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.account_circle_outlined),
          title: const Text('Save your learning progress'),
          subtitle: const Text('Sign in with Google'),
          trailing: _busy
              ? const CircularProgressIndicator()
              : const Icon(Icons.login),
          onTap: _busy ? null : _signIn,
        ),
      );
    }

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: user.photoURL == null
              ? null
              : NetworkImage(user.photoURL!),
          child: user.photoURL == null ? const Icon(Icons.person) : null,
        ),
        title: Text(user.displayName ?? 'Chess Coach learner'),
        subtitle: Text(user.email ?? 'Signed in'),
        trailing: IconButton(
          tooltip: 'Sign out',
          onPressed: _busy ? null : _signOut,
          icon: const Icon(Icons.logout),
        ),
      ),
    );
  }

  Widget _progressSection(User? user) {
    if (user == null) {
      return const Text('Sign in to sync your lessons across devices.');
    }

    return FutureBuilder<LearningProgress>(
      future: _progressRepository.load(user.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LinearProgressIndicator();
        }

        final progress = snapshot.data ?? const LearningProgress();

        return Text(
          '${progress.completedLessonIds.length} lessons completed · '
          '${progress.unlockedLessonIds.length} lessons unlocked',
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _auth.authStateChanges,
      builder: (context, snapshot) {
        final user = snapshot.data;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              '♟ Chess Coach',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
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
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Learn chess step by step, from your first move '
                    'to advanced strategies.',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  _accountSection(user),
                  if (_error != null) ...[
                    const SizedBox(height: 8),
                    Text(_error!, style: const TextStyle(color: Colors.red)),
                  ],
                  const SizedBox(height: 16),
                  const Text(
                    'Your Progress',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  _progressSection(user),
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
                        Icon(Icons.school, color: Colors.white, size: 42),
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
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...levels.map(
                    (level) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.lock_outline),
                        title: Text(
                          level,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: const Text('Lessons coming soon'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Explore Modules',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
      },
    );
  }
}
