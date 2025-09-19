// Project: MAD Assignment CW #01
// Student: Bala Pavani Lakshmi Priya Koppuravuri.

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String kCounterKey = 'counter';
const String kIsFirstImageKey = 'isFirstImage';
const String kIsDarkModeKey = 'isDarkMode';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  bool _loadedPrefs = false;

  @override
  void initState() {
    super.initState();
    _loadThemeFromPrefs();
  }

  Future<void> _loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool(kIsDarkModeKey) ?? false;
      _loadedPrefs = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    // While we wait for SharedPreferences to load, show MaterialApp with default theme.
    return MaterialApp(
      title: 'MAD Assignment CW#01',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
      ),
      darkTheme: ThemeData(brightness: Brightness.dark),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: _loadedPrefs
          ? HomePage(
              initialDarkMode: _isDarkMode,
              onThemeChanged: (newValue) {
                setState(() {
                  _isDarkMode = newValue;
                });
              },
            )
          : const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
    );
  }
}

class HomePage extends StatefulWidget {
  final bool initialDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const HomePage({
    super.key,
    required this.initialDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late SharedPreferences _prefs;
  bool _isLoading = true;

  int _counter = 0;
  bool _isFirstImage = true;
  late bool _isDarkMode;

  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.initialDarkMode;

    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    final curved = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(curved);

    _loadState();
  }

  Future<void> _loadState() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = _prefs.getInt(kCounterKey) ?? 0;
      _isFirstImage = _prefs.getBool(kIsFirstImageKey) ?? true;
      _isDarkMode = _prefs.getBool(kIsDarkModeKey) ?? widget.initialDarkMode;
      _isLoading = false;
    });
    // Start with image visible
    _controller.value = 1.0;
    // Inform parent app about theme (so MaterialApp themeMode matches)
    widget.onThemeChanged(_isDarkMode);
  }

  void _incrementCounter() {
    if (_isLoading) return;
    setState(() {
      _counter++;
    });
    _prefs.setInt(kCounterKey, _counter);
  }

  void _toggleImage() {
    if (_isLoading) return;
    setState(() {
      _isFirstImage = !_isFirstImage;
    });
    _prefs.setBool(kIsFirstImageKey, _isFirstImage);
    _controller.forward(from: 0.0);
  }

  void _toggleTheme() {
    if (_isLoading) return;
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
    _prefs.setBool(kIsDarkModeKey, _isDarkMode);
    widget.onThemeChanged(_isDarkMode);
  }

  Future<void> _confirmAndReset() async {
    if (_isLoading) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Confirm Reset'),
          content: const Text(
              'This will reset the counter to 0, revert the image to the initial one, and clear saved data from this device. Proceed?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Reset', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await _prefs.remove(kCounterKey);
      await _prefs.remove(kIsFirstImageKey);
      await _prefs.remove(kIsDarkModeKey);

      setState(() {
        _counter = 0;
        _isFirstImage = true;
        _isDarkMode = false;
      });

      widget.onThemeChanged(false);
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildButtonsColumn() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton.icon(
          onPressed: _incrementCounter,
          icon: const Icon(Icons.add),
          label: const Text('Increment'),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _toggleImage,
          icon: const Icon(Icons.image),
          label: const Text('Toggle Image'),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _toggleTheme,
          icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
          label: Text(_isDarkMode ? 'Switch to Light' : 'Switch to Dark'),
        ),
        const SizedBox(height: 12),
        // Reset button visually distinct (red)
        ElevatedButton.icon(
          onPressed: _confirmAndReset,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            elevation: 3,
          ),
          icon: const Icon(Icons.refresh),
          label: const Text('Reset'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final imagePath =
        _isFirstImage ? 'assets/images/image1.jpeg' : 'assets/images/image2.jpeg';

    return Scaffold(
      appBar: AppBar(
        title: const Text('MAD CW#01 — Counter & Image Toggle'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Counter',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  '$_counter',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                // Animated image transition using AnimationController + FadeTransition
                SizedBox(
                  width: 260,
                  height: 260,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Image.asset(
                      imagePath,
                      key: ValueKey<bool>(_isFirstImage),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildButtonsColumn(),
                const SizedBox(height: 18),
                const Text(
                  'Note: state is saved automatically (SharedPreferences).',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
