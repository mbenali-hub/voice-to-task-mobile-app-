import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'screens/record_screen.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/tasks_screen.dart';

void main() {
  runApp(const VoiceToTasksApp());
}

class VoiceToTasksApp extends StatefulWidget {
  const VoiceToTasksApp({Key? key}) : super(key: key);

  @override
  State<VoiceToTasksApp> createState() => _VoiceToTasksAppState();
}

class _VoiceToTasksAppState extends State<VoiceToTasksApp> {
  bool _isDarkMode = false;

  void toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? _buildDarkTheme() : _buildLightTheme(),
      home: MainNavigation(toggleTheme: toggleTheme, isDarkMode: _isDarkMode),
    );
  }

  ThemeData _buildLightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF2563EB),
      colorScheme: ColorScheme.light(
        primary: const Color(0xFF2563EB),
        secondary: const Color(0xFF10B981),
        background: const Color(0xFFF3F4F6),
        surface: Colors.white,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onBackground: const Color(0xFF1E293B),
        onSurface: const Color(0xFF1E293B),
      ),
      scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF3F4F6),
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF2563EB)),
        titleTextStyle: TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        displayMedium: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        displaySmall: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        headlineLarge: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        headlineMedium: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        headlineSmall: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        titleLarge: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        titleMedium: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        titleSmall: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        bodyLarge: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        bodyMedium: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        bodySmall: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF1E293B)),
        labelLarge: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF2563EB)),
        labelMedium: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF2563EB)),
        labelSmall: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF2563EB)),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFFFFFFFF),
        selectedItemColor: Color(0xFF2563EB),
        unselectedItemColor: Color(0xFF94A3B8),
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        elevation: 12,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  ThemeData _buildDarkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF60A5FA),
      colorScheme: ColorScheme.dark(
        primary: const Color(0xFF60A5FA),
        secondary: const Color(0xFF10B981),
        background: const Color(0xFF181C20),
        surface: const Color(0xFF23272F),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onBackground: Colors.white,
        onSurface: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFF181C20),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF181C20),
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF60A5FA)),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        displayMedium: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        displaySmall: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        headlineLarge: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        headlineMedium: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        headlineSmall: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        titleLarge: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        titleMedium: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        titleSmall: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        bodyLarge: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        bodyMedium: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        bodySmall: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        labelLarge: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF60A5FA)),
        labelMedium: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF60A5FA)),
        labelSmall: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF60A5FA)),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF23272F),
        selectedItemColor: Color(0xFF60A5FA),
        unselectedItemColor: Color(0xFF64748B),
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        elevation: 12,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF23272F),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const MainNavigation({
    Key? key, 
    required this.toggleTheme, 
    required this.isDarkMode,
  }) : super(key: key);

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> with TickerProviderStateMixin {
  int _selectedIndex = 0; // Default to Tasks
  late AnimationController _tabController;
  late Animation<double> _tabScale;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _tabController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _tabScale = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _tabController, curve: Curves.easeInOut),
    );
    _updateScreens();
  }

  void _updateScreens() {
    _screens = [
      TasksScreen(isDarkMode: widget.isDarkMode),
      HistoryScreen(isDarkMode: widget.isDarkMode),
      RecordScreen(isDarkMode: widget.isDarkMode),
      SettingsScreen(toggleTheme: widget.toggleTheme, isDarkMode: widget.isDarkMode),
    ];
  }

  @override
  void didUpdateWidget(MainNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isDarkMode != widget.isDarkMode) {
      _updateScreens();
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkMode ? const Color(0xFF121212) : const Color(0xFFF8FAFC),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: _screens[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        color: widget.isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF8FAFC),
        child: SafeArea(
          child: Container(
            height: 65,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTabItem(0, Icons.check_circle_outline, 'Tareas'),
                _buildTabItem(1, Icons.history, 'Historial'),
                _buildTabItem(2, Icons.mic, 'Grabar'),
                _buildTabItem(3, Icons.settings, 'Configuración'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    final isDark = widget.isDarkMode;
    
    return GestureDetector(
      onTap: () => _onTabTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected 
            ? (isDark ? Colors.white.withOpacity(0.2) : const Color(0xFF3B82F6).withOpacity(0.1))
            : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected 
                ? (isDark ? Colors.white : const Color(0xFF3B82F6))
                : (isDark ? Colors.white54 : const Color(0xFF64748B)),
              size: isSelected ? 22 : 20,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: isSelected 
                  ? (isDark ? Colors.white : const Color(0xFF3B82F6))
                  : (isDark ? Colors.white54 : const Color(0xFF64748B)),
                fontSize: isSelected ? 10 : 9,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
