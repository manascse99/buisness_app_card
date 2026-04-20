import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'dart:ui';
import '../models/user_model.dart';
import '../widgets/business_card_widget.dart';
import '../utils/analytics_service.dart';
import 'edit_screen.dart';
import 'theme_screen.dart';
import 'share_screen.dart';
import 'analytics_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const HomeScreen({super.key, required this.onToggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserModel _user = UserModel(); // Starts empty based on our new defaults
  ThemeSettings _theme = ThemeSettings();

  @override
  void initState() {
    super.initState();
    AnalyticsService().incrementView();
  }

  // Floating tab state
  int _currentIndex = 0;

  // Navigate to EditScreen
  Future<void> _openEdit() async {
    final result = await Navigator.push<UserModel>(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (_, __, ___) => EditScreen(user: _user),
        transitionsBuilder: (_, animation, __, child) {
          final slide = Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut));
          return SlideTransition(position: slide, child: child);
        },
      ),
    );
    if (result != null) setState(() => _user = result);
  }

  // Navigate to ThemeScreen
  Future<void> _openTheme() async {
    final result = await Navigator.push<ThemeSettings>(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (_, __, ___) => ThemeScreen(current: _theme, user: _user),
        transitionsBuilder: (_, animation, __, child) {
          final slide = Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut));
          return SlideTransition(position: slide, child: child);
        },
      ),
    );
    if (result != null) setState(() => _theme = result);
  }

  // Navigate to ShareScreen (Hero handles the transition)
  void _openShare() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ShareScreen(user: _user, theme: _theme),
      ),
    );
  }

  void _openAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AnalyticsScreen(),
      ),
    );
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).brightness == Brightness.dark 
            ? const Color(0xFF150D30) 
            : Colors.white,
        title: const Text('Delete Card?', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to delete your digital business card? This action cannot be undone.'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                _user = UserModel(); // Reset to empty
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent, 
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text('Delete', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _onNavTapped(int index) {
    if (_user.isEmpty && index != 0) {
      // Don't allow Theme or Share if card is empty
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please create a card first!'),
          backgroundColor: Theme.of(context).colorScheme.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (index == 0) {
      _openEdit();
    } else if (index == 1) {
      _openTheme();
    } else if (index == 2) {
      _openShare();
    } else if (index == 3) {
      _openAnalytics();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Core background colors
    final bg = isDark ? const Color(0xFF07050E) : const Color(0xFFF8F7FA);

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          // Ambient lighting setup
          Positioned(
            top: -100,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: cs.primary.withOpacity(isDark ? 0.2 : 0.1),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            right: -100,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00E5FF).withOpacity(isDark ? 0.15 : 0.08),
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
            child: Container(color: Colors.transparent),
          ),

          SafeArea(
            child: Column(
              children: [
                // Custom slick AppBar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'CardMe',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: isDark ? Colors.white : const Color(0xFF1A1040),
                          letterSpacing: 1.0,
                        ),
                      ),
                      Row(
                        children: [
                          if (!_user.isEmpty)
                            IconButton(
                              icon: const Icon(LucideIcons.trash2, color: Colors.redAccent),
                              tooltip: 'Delete Card',
                              onPressed: _confirmDelete,
                            ),
                          IconButton(
                            icon: Icon(
                              isDark ? LucideIcons.sun : LucideIcons.moon,
                              color: cs.primary,
                            ),
                            tooltip: isDark ? 'Switch to Light' : 'Switch to Dark',
                            onPressed: widget.onToggleTheme,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: _user.isEmpty 
                        ? _buildEmptyState(cs, isDark) 
                        : _buildDashboardMode(isDark),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // Floating Glass Bottom Navigation Bar
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _buildFloatingNavBar(cs, isDark),
    );
  }

  Widget _buildEmptyState(ColorScheme cs, bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.primary.withOpacity(0.1),
            border: Border.all(color: cs.primary.withOpacity(0.3), width: 2),
            boxShadow: [
              BoxShadow(
                color: cs.primary.withOpacity(0.2),
                blurRadius: 30,
              ),
            ],
          ),
          child: Icon(
            LucideIcons.creditCard,
            size: 50,
            color: isDark ? Colors.white : cs.primary,
          ),
        ),
        const SizedBox(height: 32),
        Text(
          'No Card Yet',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Create your digital identity and start networking effortlessly.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.white54 : Colors.black54,
          ),
        ),
        const SizedBox(height: 48),
        SizedBox(
          height: 56,
          width: 200,
          child: ElevatedButton.icon(
            onPressed: _openEdit,
            icon: const Icon(LucideIcons.plus),
            label: const Text(
              'Create Card',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: cs.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              shadowColor: cs.primary.withOpacity(0.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDashboardMode(bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Hi, ${_user.name.split(' ').first}',
          style: TextStyle(
            fontSize: 15,
            color: isDark ? Colors.white54 : Colors.black45,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Your Digital Business Card',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : const Color(0xFF1A1040),
          ),
        ),

        const SizedBox(height: 36),

        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.8, end: 1.0),
          duration: const Duration(milliseconds: 600),
          curve: Curves.elasticOut,
          builder: (_, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: BusinessCardWidget(user: _user, theme: _theme),
        ),
      ],
    );
  }

  Widget _buildFloatingNavBar(ColorScheme cs, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 65,
            margin: const EdgeInsets.symmetric(horizontal: 40), // Margin gives floating effect
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.08) : Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
                width: 1.5,
              ),
              boxShadow: [
                if (!isDark) BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navItem(icon: LucideIcons.edit2, label: 'Edit', index: 0, cs: cs, isDark: isDark),
                _navItem(icon: LucideIcons.palette, label: 'Theme', index: 1, cs: cs, isDark: isDark),
                _navItem(icon: LucideIcons.share2, label: 'Share', index: 2, cs: cs, isDark: isDark),
                _navItem(icon: LucideIcons.barChart2, label: 'Analytics', index: 3, cs: cs, isDark: isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon, 
    required String label, 
    required int index, 
    required ColorScheme cs,
    required bool isDark
  }) {
    // If the card is empty, we fade out Theme and Share slightly
    final disabled = _user.isEmpty && index != 0;
    
    return GestureDetector(
      onTap: () => _onNavTapped(index),
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: disabled ? 0.4 : 1.0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isDark ? Colors.white.withOpacity(0.8) : Colors.black87,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white.withOpacity(0.7) : Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
