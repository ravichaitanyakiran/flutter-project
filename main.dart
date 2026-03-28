import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:math';
import 'dart:async';
import 'package:http/http.dart' as http;

void main() {
  runApp(const QuizApp());
}

// 1. Main Application Entry Point
class QuizApp extends StatelessWidget {
  const QuizApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AM Quiz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Set the home to our Login Screen
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// 2. Login Screen Interface
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _handleLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both email and password')),
      );
      return;
    }

    // In a real app, you would authenticate with a backend here.
    // For now, we just navigate to the dashboard.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainDashboardScreen()),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.quiz_rounded,
                size: 100,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                'Welcome Back',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Login to continue to AM Quiz',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  elevation: 2,
                ),
                onPressed: _handleLogin,
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUpScreen()),
                  );
                },
                child: Text(
                  'Don\'t have an account? Sign Up',
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 3. Sign Up Screen Interface
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _handleSignUp() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    // In a real app, you would create a new user in your backend here.
    // For now, we just navigate to the dashboard.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainDashboardScreen()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.primary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Create Account',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Sign up to get started with AM Quiz',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  elevation: 2,
                ),
                onPressed: _handleSignUp,
                child: const Text(
                  'Sign Up',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Already have an account? Login',
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 4. Data Model for a Question
class Question {
  final String text;
  final List<String> options;
  final int correctOptionIndex;

  Question({
    required this.text,
    required this.options,
    required this.correctOptionIndex,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      text: json['text'] as String,
      options: List<String>.from(json['options']),
      correctOptionIndex: json['correctOptionIndex'] as int,
    );
  }
}

// 5. Main Dashboard Interface
class MainDashboardScreen extends StatelessWidget {
  const MainDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AM Quiz', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // AI Quiz Generator Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: Theme.of(context).colorScheme.primaryContainer,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuizSetupScreen()),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Icon(Icons.auto_awesome, size: 60, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 16),
                      Text(
                        'AI Quiz Maker',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Generate a custom quiz on ANY topic using Google Gemini AI.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // Default Quizzes Section
            const Text(
              'Available Subjects',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Questions are randomized every time you play!',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            
            // Grid of default quizzes
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _buildQuizCard(
                  context,
                  title: 'Dart',
                  icon: Icons.code,
                  color: Colors.blue,
                  pool: DefaultQuestionPools.dartPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'Python',
                  icon: Icons.terminal,
                  color: Colors.green,
                  pool: DefaultQuestionPools.pythonPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'Java',
                  icon: Icons.coffee,
                  color: Colors.brown,
                  pool: DefaultQuestionPools.javaPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'C++',
                  icon: Icons.data_object,
                  color: Colors.indigo,
                  pool: DefaultQuestionPools.cppPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'C',
                  icon: Icons.computer,
                  color: Colors.blueGrey,
                  pool: DefaultQuestionPools.cPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'DSA',
                  icon: Icons.account_tree,
                  color: Colors.teal,
                  pool: DefaultQuestionPools.dsaPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'Soft Engg',
                  icon: Icons.engineering,
                  color: Colors.amber,
                  pool: DefaultQuestionPools.sePool,
                ),
                _buildQuizCard(
                  context,
                  title: 'Networks',
                  icon: Icons.router,
                  color: Colors.cyan,
                  pool: DefaultQuestionPools.cnPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'Spanish',
                  icon: Icons.language,
                  color: Colors.orange,
                  pool: DefaultQuestionPools.spanishPool,
                ),
                _buildQuizCard(
                  context,
                  title: 'English',
                  icon: Icons.menu_book,
                  color: Colors.redAccent,
                  pool: DefaultQuestionPools.englishPool,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizCard(BuildContext context, {required String title, required IconData icon, required Color color, required List<Question> pool}) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuizHomePage(
                questionPool: pool,
                questionsPerGame: 5, // Select 5 random questions per game
                title: '$title Quiz',
              ),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// 6. Stateful Widget to manage Quiz State & Shuffling
class QuizHomePage extends StatefulWidget {
  final List<Question> questionPool;
  final int questionsPerGame;
  final String title;

  const QuizHomePage({
    Key? key,
    required this.questionPool,
    required this.questionsPerGame,
    this.title = 'Knowledge Quiz',
  }) : super(key: key);

  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> {
  List<Question> _activeQuestions = [];
  List<int?> _userAnswers = [];
  int _questionIndex = 0;
  int _totalScore = 0;
  bool _isQuizFinished = false;

  Timer? _timer;
  int _remainingSeconds = 300; // 5 minutes timer

  @override
  void initState() {
    super.initState();
    _setupGame();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // Starts the 5-minute countdown
  void _startTimer() {
    _timer?.cancel();
    _remainingSeconds = 300;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _timer?.cancel();
          _submitQuiz(); // Auto-submit when time is up
        }
      });
    });
  }

  // Returns formatted string like "05:00"
  String get _formattedTime {
    int minutes = _remainingSeconds ~/ 60;
    int seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // Randomizes the pool and selects the subset of questions
  void _setupGame() {
    // Shuffle the pool to ensure random questions on every refresh
    List<Question> shuffledPool = List.of(widget.questionPool)..shuffle(Random());
    
    // Take up to 'questionsPerGame'
    _activeQuestions = shuffledPool.take(widget.questionsPerGame).toList();
    
    // Initialize user answers array with nulls
    _userAnswers = List.filled(_activeQuestions.length, null);
    
    _questionIndex = 0;
    _totalScore = 0;
    _isQuizFinished = false;

    _startTimer();
  }

  // Records the user's selected answer for the current question
  void _selectAnswer(int selectedIndex) {
    setState(() {
      _userAnswers[_questionIndex] = selectedIndex;
    });
  }

  // Navigate to the next question
  void _goToNext() {
    if (_questionIndex < _activeQuestions.length - 1) {
      setState(() {
        _questionIndex++;
      });
    }
  }

  // Navigate to the previous question
  void _goToPrevious() {
    if (_questionIndex > 0) {
      setState(() {
        _questionIndex--;
      });
    }
  }

  // Calculates the final score and shows the results screen
  void _submitQuiz() {
    _timer?.cancel(); // Stop timer when quiz is submitted
    int score = 0;
    for (int i = 0; i < _activeQuestions.length; i++) {
      if (_userAnswers[i] == _activeQuestions[i].correctOptionIndex) {
        score++;
      }
    }
    
    setState(() {
      _totalScore = score;
      _isQuizFinished = true;
    });
  }

  // Logic to restart the quiz
  void _resetQuiz() {
    setState(() {
      _setupGame(); // Re-shuffle and pick new questions, restarts timer!
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (!_isQuizFinished)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    const Icon(Icons.timer_outlined, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      _formattedTime,
                      style: const TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold, 
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      body: Container(
        color: Colors.grey.shade100,
        padding: const EdgeInsets.all(16.0),
        child: _isQuizFinished
            ? ResultScreen(
                score: _totalScore,
                totalQuestions: _activeQuestions.length,
                onReset: _resetQuiz,
              )
            : QuizScreen(
                question: _activeQuestions[_questionIndex],
                questionIndex: _questionIndex,
                totalQuestions: _activeQuestions.length,
                selectedOptionIndex: _userAnswers[_questionIndex],
                onAnswer: _selectAnswer,
                onNext: _goToNext,
                onPrevious: _goToPrevious,
                onSubmit: _submitQuiz,
              ),
      ),
    );
  }
}

// 7. UI for displaying the active Quiz Question
class QuizScreen extends StatelessWidget {
  final Question question;
  final int questionIndex;
  final int totalQuestions;
  final int? selectedOptionIndex;
  final Function(int) onAnswer;
  final VoidCallback onNext;
  final VoidCallback onPrevious;
  final VoidCallback onSubmit;

  const QuizScreen({
    Key? key,
    required this.question,
    required this.questionIndex,
    required this.totalQuestions,
    required this.selectedOptionIndex,
    required this.onAnswer,
    required this.onNext,
    required this.onPrevious,
    required this.onSubmit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'Question ${questionIndex + 1} of $totalQuestions',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        LinearProgressIndicator(
          value: (questionIndex + 1) / totalQuestions,
          backgroundColor: Colors.grey.shade300,
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(10),
          minHeight: 8,
        ),
        const SizedBox(height: 30),
        Expanded(
          flex: 2,
          child: Center(
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24.0),
                alignment: Alignment.center,
                child: Text(
                  question.text,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.4),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),
        Expanded(
          flex: 3,
          child: ListView.builder(
            itemCount: question.options.length,
            itemBuilder: (context, index) {
              final isSelected = selectedOptionIndex == index;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(18),
                    backgroundColor: isSelected 
                        ? Theme.of(context).colorScheme.primary 
                        : Colors.white,
                    foregroundColor: isSelected 
                        ? Colors.white 
                        : Theme.of(context).colorScheme.primary,
                    elevation: isSelected ? 4 : 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(
                        color: isSelected 
                            ? Theme.of(context).colorScheme.primary 
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  onPressed: () => onAnswer(index),
                  child: Text(
                    question.options[index],
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        // Navigation Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton.icon(
              onPressed: questionIndex > 0 ? onPrevious : null,
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text('Previous'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            if (questionIndex < totalQuestions - 1)
              ElevatedButton.icon(
                onPressed: onNext,
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Next'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              )
            else
              ElevatedButton.icon(
                onPressed: onSubmit,
                icon: const Icon(Icons.check_circle_rounded),
                label: const Text('Submit'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

// 8. UI for displaying the Final Score
class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final VoidCallback onReset;

  const ResultScreen({
    Key? key,
    required this.score,
    required this.totalQuestions,
    required this.onReset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String getFeedbackMessage() {
      double percentage = score / totalQuestions;
      if (percentage >= 0.8) return 'Outstanding Job! 🎉';
      if (percentage >= 0.5) return 'Good Effort! 👍';
      return 'Keep Practicing! 💪';
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.emoji_events_rounded, size: 120, color: Colors.amber),
          const SizedBox(height: 20),
          const Text('Quiz Completed!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(
            getFeedbackMessage(),
            style: TextStyle(fontSize: 22, color: Colors.grey.shade700, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Text('Your Score', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Text(
                  '$score / $totalQuestions',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: onReset, // Triggers a re-shuffle for default quizzes!
            icon: const Icon(Icons.refresh_rounded, size: 24),
            label: const Text('Play Again (New Questions)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context, 
                MaterialPageRoute(builder: (context) => const MainDashboardScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.home),
            label: const Text('Back to Dashboard', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}

// 9. Setup Screen for AI Generation
class QuizSetupScreen extends StatefulWidget {
  const QuizSetupScreen({Key? key}) : super(key: key);

  @override
  State<QuizSetupScreen> createState() => _QuizSetupScreenState();
}

class _QuizSetupScreenState extends State<QuizSetupScreen> {
  final _topicController = TextEditingController();
  int _questionCount = 5;
  bool _isLoading = false;

  Future<void> _generateQuiz() async {
    final topic = _topicController.text.trim();
    
    // The execution environment provides the key at runtime, or you can place yours directly here
    const String apiKey = ''; 

    if (topic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a topic')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final url = Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent?key=$apiKey');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {"parts": [{"text": "Create a $_questionCount question multiple choice quiz about: $topic. Make it educational."}]}
          ],
          "generationConfig": {
            "temperature": 0.7,
            "responseMimeType": "application/json",
            "responseSchema": {
              "type": "ARRAY",
              "items": {
                "type": "OBJECT",
                "properties": {
                  "text": {"type": "STRING"},
                  "options": {"type": "ARRAY", "items": {"type": "STRING"}},
                  "correctOptionIndex": {"type": "INTEGER"}
                },
                "required": ["text", "options", "correctOptionIndex"]
              }
            }
          }
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final textResponse = data['candidates'][0]['content']['parts'][0]['text'];
        final List<dynamic> jsonList = jsonDecode(textResponse);
        final questions = jsonList.map((q) => Question.fromJson(q)).toList();

        if (mounted) {
          // Push to Quiz screen and pass all AI questions as the pool
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => QuizHomePage(
                questionPool: questions,
                questionsPerGame: questions.length, 
                title: '$topic Quiz',
              ),
            ),
          );
        }
      } else {
        throw Exception('API Error: ${response.statusCode}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to generate quiz. Please try again.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Quiz Generator', style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.auto_awesome, size: 80, color: Colors.deepPurple),
              const SizedBox(height: 24),
              Text(
                'Generate a Custom Quiz',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _topicController,
                decoration: const InputDecoration(
                  labelText: 'What topic?',
                  hintText: 'e.g., Space Exploration, History',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lightbulb_outline),
                ),
              ),
              const SizedBox(height: 24),
              Text('Number of Questions: $_questionCount', textAlign: TextAlign.center),
              Slider(
                value: _questionCount.toDouble(),
                min: 3,
                max: 10,
                divisions: 7,
                label: _questionCount.toString(),
                onChanged: (val) => setState(() => _questionCount = val.toInt()),
              ),
              const SizedBox(height: 32),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _generateQuiz,
                      icon: const Icon(Icons.auto_awesome),
                      label: const Text('Generate Quiz', style: TextStyle(fontSize: 18)),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

// 10. Static Pools for Default Quizzes
class DefaultQuestionPools {
  static final List<Question> dartPool = [
    Question(text: 'Which company developed Dart?', options: ['Google', 'Apple', 'Microsoft', 'Facebook'], correctOptionIndex: 0),
    Question(text: 'What paradigm does Dart primarily use?', options: ['Functional', 'Object-Oriented', 'Procedural', 'Logic'], correctOptionIndex: 1),
    Question(text: 'Which framework uses Dart?', options: ['React Native', 'Xamarin', 'Flutter', 'Ionic'], correctOptionIndex: 2),
    Question(text: 'What keyword is used for constants in Dart?', options: ['const', 'let', 'static', 'var'], correctOptionIndex: 0),
    Question(text: 'How do you run asynchronous code in Dart?', options: ['async/await', 'Promises', 'Threads', 'Callbacks'], correctOptionIndex: 0),
    Question(text: 'Which file manages Dart project dependencies?', options: ['package.json', 'pubspec.yaml', 'build.gradle', 'pom.xml'], correctOptionIndex: 1),
    Question(text: 'What is the root widget of a material design app?', options: ['Container', 'Scaffold', 'MaterialApp', 'Widget'], correctOptionIndex: 2),
    Question(text: 'What does "SDK" stand for?', options: ['Software Data Kit', 'System Design Kit', 'Software Development Kit', 'System Development Kernel'], correctOptionIndex: 2),
    Question(text: 'Which of the following is NOT a core Dart type?', options: ['int', 'double', 'String', 'float'], correctOptionIndex: 3),
    Question(text: 'What is Dart\'s primary feature for avoiding null errors?', options: ['Null Safety', 'Try/Catch', 'Optionals', 'Pointers'], correctOptionIndex: 0),
  ];

  static final List<Question> pythonPool = [
    Question(text: 'Who created Python?', options: ['Dennis Ritchie', 'Guido van Rossum', 'James Gosling', 'Bjarne Stroustrup'], correctOptionIndex: 1),
    Question(text: 'What keyword defines a function in Python?', options: ['func', 'def', 'function', 'define'], correctOptionIndex: 1),
    Question(text: 'Which of these is a mutable data type?', options: ['Tuple', 'String', 'List', 'Integer'], correctOptionIndex: 2),
    Question(text: 'How do you start a comment in Python?', options: ['//', '/*', '<!--', '#'], correctOptionIndex: 3),
    Question(text: 'What is Python\'s package installer called?', options: ['npm', 'gem', 'pip', 'cargo'], correctOptionIndex: 2),
    Question(text: 'What function is used to output to the console?', options: ['console.log()', 'echo()', 'System.out.println()', 'print()'], correctOptionIndex: 3),
    Question(text: 'Which method is called when an object is created?', options: ['__init__', '__start__', 'constructor', '__main__'], correctOptionIndex: 0),
    Question(text: 'What does the "len()" function do?', options: ['Converts to string', 'Finds the length', 'Formats text', 'Loops'], correctOptionIndex: 1),
    Question(text: 'What is used to handle exceptions?', options: ['try/except', 'try/catch', 'do/catch', 'handle/error'], correctOptionIndex: 0),
    Question(text: 'Which operator is used for exponentiation?', options: ['^', '**', '//', '%'], correctOptionIndex: 1),
  ];
  
  static final List<Question> javaPool = [
    Question(text: 'Who developed Java?', options: ['James Gosling', 'Dennis Ritchie', 'Guido van Rossum', 'Bjarne Stroustrup'], correctOptionIndex: 0),
    Question(text: 'What does JVM stand for?', options: ['Java Variable Machine', 'Java Virtual Machine', 'Java Visual Machine', 'Just Virtual Machine'], correctOptionIndex: 1),
    Question(text: 'Which keyword is used to inherit a class in Java?', options: ['implements', 'inherits', 'extends', 'super'], correctOptionIndex: 2),
    Question(text: 'What is the default value of a local variable?', options: ['null', '0', 'Not assigned', 'Depends on type'], correctOptionIndex: 2),
    Question(text: 'Which of these is NOT an access modifier in Java?', options: ['public', 'private', 'protected', 'package'], correctOptionIndex: 3),
    Question(text: 'What is the size of an int variable in Java?', options: ['8 bit', '16 bit', '32 bit', '64 bit'], correctOptionIndex: 2),
    Question(text: 'Which method acts as the entry point in a Java program?', options: ['start()', 'main()', 'init()', 'run()'], correctOptionIndex: 1),
    Question(text: 'What does "OOP" stand for?', options: ['Object-Oriented Programming', 'Object-Oriented Protocol', 'Overloaded Object Programming', 'Original Object Program'], correctOptionIndex: 0),
    Question(text: 'Which concept is used to hide internal details?', options: ['Inheritance', 'Polymorphism', 'Encapsulation', 'Abstraction'], correctOptionIndex: 3),
    Question(text: 'What keyword creates a new object?', options: ['create', 'new', 'object', 'make'], correctOptionIndex: 1),
  ];

  static final List<Question> cppPool = [
    Question(text: 'Who is the creator of C++?', options: ['Dennis Ritchie', 'Bjarne Stroustrup', 'Ken Thompson', 'Brian Kernighan'], correctOptionIndex: 1),
    Question(text: 'What is used to output text to the screen in C++?', options: ['printf', 'System.out', 'cout', 'print'], correctOptionIndex: 2),
    Question(text: 'What does STL stand for in C++?', options: ['Standard Template Library', 'Simple Text Language', 'Standard Type Library', 'System Test Library'], correctOptionIndex: 0),
    Question(text: 'How do you define a constant in C++?', options: ['final', 'const', 'static', 'let'], correctOptionIndex: 1),
    Question(text: 'Which operator is used to access members of a pointer to an object?', options: ['.', '::', '->', '*'], correctOptionIndex: 2),
    Question(text: 'Which feature of OOP is demonstrated by function overloading?', options: ['Inheritance', 'Encapsulation', 'Polymorphism', 'Abstraction'], correctOptionIndex: 2),
    Question(text: 'What does "cin" do?', options: ['Calculates integer', 'Takes input', 'Clears console', 'Closes program'], correctOptionIndex: 1),
    Question(text: 'Which loop is guaranteed to execute at least once?', options: ['for loop', 'while loop', 'do-while loop', 'foreach loop'], correctOptionIndex: 2),
    Question(text: 'What is a "virtual" function used for?', options: ['Memory management', 'Fast execution', 'Run-time polymorphism', 'Data hiding'], correctOptionIndex: 2),
    Question(text: 'What operator is used to allocate dynamic memory?', options: ['alloc', 'malloc', 'create', 'new'], correctOptionIndex: 3),
  ];

  static final List<Question> cPool = [
    Question(text: 'Who developed the C programming language?', options: ['Ken Thompson', 'Dennis Ritchie', 'Linus Torvalds', 'Bjarne Stroustrup'], correctOptionIndex: 1),
    Question(text: 'What is the format specifier for an integer in C?', options: ['%d', '%f', '%c', '%s'], correctOptionIndex: 0),
    Question(text: 'What library is required for printf() and scanf()?', options: ['<math.h>', '<stdlib.h>', '<string.h>', '<stdio.h>'], correctOptionIndex: 3),
    Question(text: 'What symbol is used for a single-line comment in C99?', options: ['/*', '<!--', '//', '#'], correctOptionIndex: 2),
    Question(text: 'Which function is used to free dynamically allocated memory?', options: ['delete()', 'drop()', 'remove()', 'free()'], correctOptionIndex: 3),
    Question(text: 'What does a pointer variable store?', options: ['A string value', 'A memory address', 'An integer', 'A floating-point number'], correctOptionIndex: 1),
    Question(text: 'How are strings represented in C?', options: ['String objects', 'Character arrays ending with \\0', 'Dynamic text buffers', 'Linked lists'], correctOptionIndex: 1),
    Question(text: 'What operator is used to get the address of a variable?', options: ['*', '&', '->', '#'], correctOptionIndex: 1),
    Question(text: 'Which of the following is a logical AND operator?', options: ['&', '&&', '|', '||'], correctOptionIndex: 1),
    Question(text: 'What is the index of the first element in an array?', options: ['1', '-1', '0', 'Depends on compiler'], correctOptionIndex: 2),
  ];

  static final List<Question> dsaPool = [
    Question(text: 'Which data structure follows LIFO?', options: ['Queue', 'Stack', 'Linked List', 'Tree'], correctOptionIndex: 1),
    Question(text: 'Which data structure follows FIFO?', options: ['Queue', 'Stack', 'Array', 'Graph'], correctOptionIndex: 0),
    Question(text: 'What is the worst-case time complexity of QuickSort?', options: ['O(n log n)', 'O(n)', 'O(n^2)', 'O(log n)'], correctOptionIndex: 2),
    Question(text: 'Which search algorithm requires a sorted array?', options: ['Linear Search', 'Binary Search', 'Depth First Search', 'Breadth First Search'], correctOptionIndex: 1),
    Question(text: 'A tree with no cycles is also known as a...', options: ['Cyclic Graph', 'Directed Acyclic Graph', 'Heap', 'Linked List'], correctOptionIndex: 1),
    Question(text: 'What is the time complexity to insert at the head of a Linked List?', options: ['O(1)', 'O(n)', 'O(log n)', 'O(n^2)'], correctOptionIndex: 0),
    Question(text: 'Which data structure is used to implement recursion?', options: ['Queue', 'Hash Table', 'Stack', 'Array'], correctOptionIndex: 2),
    Question(text: 'In a Binary Search Tree, where are smaller values placed relative to the root?', options: ['Right', 'Left', 'Above', 'Below'], correctOptionIndex: 1),
    Question(text: 'What resolves collisions in a Hash Table?', options: ['Sorting', 'Chaining', 'Partitioning', 'Merging'], correctOptionIndex: 1),
    Question(text: 'What algorithm is used to find the shortest path in a graph?', options: ['Merge Sort', 'Kruskal\'s Algorithm', 'Dijkstra\'s Algorithm', 'Binary Search'], correctOptionIndex: 2),
  ];

  static final List<Question> sePool = [
    Question(text: 'What does SDLC stand for?', options: ['Software Design Life Cycle', 'System Development Life Cycle', 'Software Development Life Cycle', 'System Design Live Code'], correctOptionIndex: 2),
    Question(text: 'Which model is highly sequential and rigid?', options: ['Agile', 'Scrum', 'Spiral', 'Waterfall'], correctOptionIndex: 3),
    Question(text: 'What is "Agile"?', options: ['A programming language', 'A database tool', 'An iterative software development methodology', 'A hardware component'], correctOptionIndex: 2),
    Question(text: 'Which testing is performed by actual users before the official release?', options: ['Unit Testing', 'Beta Testing', 'Integration Testing', 'Alpha Testing'], correctOptionIndex: 1),
    Question(text: 'What does a UML Use Case diagram show?', options: ['Database tables', 'User interactions with the system', 'Code structure', 'Server architecture'], correctOptionIndex: 1),
    Question(text: 'What is Version Control used for?', options: ['Managing database versions', 'Tracking changes to source code over time', 'Updating software automatically', 'Controlling user access'], correctOptionIndex: 1),
    Question(text: 'Which is a popular distributed version control system?', options: ['SVN', 'CVS', 'Git', 'Mercurial'], correctOptionIndex: 2),
    Question(text: 'What is the primary purpose of Code Refactoring?', options: ['Adding new features', 'Fixing bugs', 'Improving internal structure without changing external behavior', 'Testing performance'], correctOptionIndex: 2),
    Question(text: 'What is "White-Box Testing"?', options: ['Testing without seeing code', 'Testing internal structures or workings', 'Testing user interfaces', 'Testing server performance'], correctOptionIndex: 1),
    Question(text: 'Which role is responsible for maximizing product value in Scrum?', options: ['Scrum Master', 'Developer', 'Project Manager', 'Product Owner'], correctOptionIndex: 3),
  ];

  static final List<Question> cnPool = [
    Question(text: 'What does IP stand for?', options: ['Internet Protocol', 'Internal Processor', 'Internet Provider', 'Internal Protocol'], correctOptionIndex: 0),
    Question(text: 'How many layers are in the OSI model?', options: ['5', '6', '7', '8'], correctOptionIndex: 2),
    Question(text: 'Which protocol is used for secure web browsing?', options: ['HTTP', 'FTP', 'HTTPS', 'SMTP'], correctOptionIndex: 2),
    Question(text: 'What translates domain names to IP addresses?', options: ['DHCP', 'DNS', 'ARP', 'TCP'], correctOptionIndex: 1),
    Question(text: 'Which layer is responsible for routing in the OSI model?', options: ['Data Link Layer', 'Transport Layer', 'Network Layer', 'Physical Layer'], correctOptionIndex: 2),
    Question(text: 'What is a typical loopback IP address for localhost?', options: ['192.168.1.1', '10.0.0.1', '127.0.0.1', '255.255.255.0'], correctOptionIndex: 2),
    Question(text: 'What does MAC address stand for?', options: ['Machine Access Control', 'Media Access Control', 'Main Access Computer', 'Memory Access Control'], correctOptionIndex: 1),
    Question(text: 'Which transport protocol is connection-oriented and reliable?', options: ['UDP', 'IP', 'ICMP', 'TCP'], correctOptionIndex: 3),
    Question(text: 'What port is commonly used for HTTP traffic?', options: ['21', '22', '80', '443'], correctOptionIndex: 2),
    Question(text: 'What command is used to test reachability of a host on an IP network?', options: ['ipconfig', 'ping', 'netstat', 'traceroute'], correctOptionIndex: 1),
  ];

  static final List<Question> spanishPool = [
    Question(text: 'What is "Hello" in Spanish?', options: ['Adiós', 'Hola', 'Gracias', 'Por favor'], correctOptionIndex: 1),
    Question(text: 'What does "Gracias" mean?', options: ['Please', 'Sorry', 'Thank you', 'Welcome'], correctOptionIndex: 2),
    Question(text: 'How do you say "Water"?', options: ['Fuego', 'Tierra', 'Agua', 'Viento'], correctOptionIndex: 2),
    Question(text: 'What is the color "Blue" in Spanish?', options: ['Azul', 'Rojo', 'Verde', 'Amarillo'], correctOptionIndex: 0),
    Question(text: 'What is the Spanish word for "Dog"?', options: ['Gato', 'Pájaro', 'Perro', 'Pez'], correctOptionIndex: 2),
    Question(text: 'Translate: "Good morning"', options: ['Buenas noches', 'Buenas tardes', 'Buenos días', 'Hola'], correctOptionIndex: 2),
    Question(text: 'What number is "Cinco"?', options: ['Three', 'Four', 'Five', 'Six'], correctOptionIndex: 2),
    Question(text: 'How do you say "Please"?', options: ['De nada', 'Por favor', 'Lo siento', 'Salud'], correctOptionIndex: 1),
    Question(text: 'What does "Gato" mean?', options: ['Dog', 'Cat', 'Mouse', 'Bird'], correctOptionIndex: 1),
    Question(text: 'What is "Goodbye" in Spanish?', options: ['Hola', 'Bien', 'Gracias', 'Adiós'], correctOptionIndex: 3),
  ];

  static final List<Question> englishPool = [
    Question(text: 'Which is a noun?', options: ['Quickly', 'Happy', 'Elephant', 'Running'], correctOptionIndex: 2),
    Question(text: 'Identify the verb: "She sings beautifully."', options: ['She', 'Sings', 'Beautifully', 'None'], correctOptionIndex: 1),
    Question(text: 'What is the plural of "Mouse"?', options: ['Mouses', 'Mice', 'Meese', 'Mice\'s'], correctOptionIndex: 1),
    Question(text: 'Choose the correct spelling:', options: ['Definitly', 'Definately', 'Definitely', 'Definitly'], correctOptionIndex: 2),
    Question(text: 'What is a synonym for "Happy"?', options: ['Sad', 'Angry', 'Joyful', 'Tired'], correctOptionIndex: 2),
    Question(text: 'Which word is an adjective?', options: ['Tall', 'Run', 'They', 'Quickly'], correctOptionIndex: 0),
    Question(text: 'Identify the pronoun:', options: ['Apple', 'Jump', 'He', 'Blue'], correctOptionIndex: 2),
    Question(text: 'What is the past tense of "Go"?', options: ['Goed', 'Gone', 'Went', 'Going'], correctOptionIndex: 2),
    Question(text: 'What is an antonym for "Cold"?', options: ['Freezing', 'Hot', 'Chilly', 'Cool'], correctOptionIndex: 1),
    Question(text: 'Which sentence is grammatically correct?', options: ['They is going.', 'He are going.', 'She am going.', 'I am going.'], correctOptionIndex: 3),
  ];
}