import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'dart:ui';
import '../models/user_model.dart';
import '../widgets/business_card_widget.dart';

class ThemeScreen extends StatefulWidget {
  final ThemeSettings current;
  final UserModel user;

  const ThemeScreen({super.key, required this.current, required this.user});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  late Color _cardColor;
  late Color _textColor;
  late Color _accentColor;
  late String _selectedFont;
  late String _selectedTemplate;
  late bool _isGradient;

  // Available card background colours
  static const List<Color> _cardColors = [
    Color(0xFF1A1040),
    Color(0xFF0D1F40),
    Color(0xFF0A2E1A),
    Color(0xFF1C1C1C),
    Color(0xFF002B5C),
    Color(0xFF3D0952),
    Color(0xFF0F172A), // Slate 900
    Color(0xFFF5F4FF),
  ];

  // Available text colours
  static const List<Color> _textColors = [
    Colors.white,
    Color(0xFFF0E6FF),
    Color(0xFFE0F0FF),
    Color(0xFF94A3B8), // Slate 400
    Color(0xFF1A1040),
    Color(0xFF0D1F40),
    Color(0xFF2D2D2D),
  ];

  // Available accent colours
  static const List<Color> _accentColors = [
    Color(0xFF7C3AED),
    Color(0xFF2563EB),
    Color(0xFF059669),
    Color(0xFFE11D48), // Rose 600
    Color(0xFFD97706),
    Color(0xFFDC2626),
    Color(0xFF0891B2),
    Color(0xFF10B981), // Emerald 500
  ];

  static const List<String> _fonts = ['Modern', 'Classic', 'Bold', 'Elegant'];
  static const List<String> _templates = ['Modern', 'Corporate', 'Creative', 'Dark Pro', 'Elegant'];

  @override
  void initState() {
    super.initState();
    _cardColor = widget.current.cardColor;
    _textColor = widget.current.textColor;
    _accentColor = widget.current.accentColor;
    _selectedFont = widget.current.fontFamily;
    _selectedTemplate = widget.current.templateType;
    _isGradient = widget.current.isGradient;
  }

  ThemeSettings get _currentSettings => ThemeSettings(
        cardColor: _cardColor,
        textColor: _textColor,
        accentColor: _accentColor,
        fontFamily: _selectedFont,
        templateType: _selectedTemplate,
        isGradient: _isGradient,
      );

  void _apply() => Navigator.pop(context, _currentSettings);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF07050E) : const Color(0xFFF8F7FA);

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          // ── Ambient Animated Blurs ──────────────────────────────────────────
          Positioned(
            top: -50,
            right: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _accentColor.withOpacity(isDark ? 0.35 : 0.2),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -100,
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
            top: 300,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00E5FF).withOpacity(isDark ? 0.15 : 0.1),
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
            child: Container(color: Colors.transparent),
          ),

          // ── Main Content ──────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Glass AppBar
                _buildGlassAppBar(cs, isDark),

                // Sticky Live Preview
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.fastOutSlowIn,
                      child: BusinessCardWidget(
                        user: widget.user,
                        theme: _currentSettings,
                        isMini: true,
                      ),
                    ),
                  ),
                ),

                // Scrollable Tools Panel
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF0B081A).withOpacity(0.6) : Colors.white.withOpacity(0.6),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
                      border: Border(
                        top: BorderSide(
                          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
                          width: 1.5,
                        ),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
                          children: [
                            // ── Section: Layout Templates ────────────────────
                            _sectionHeader('Layout Templates', isDark),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 90,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _templates.length,
                                separatorBuilder: (_, __) => const SizedBox(width: 12),
                                itemBuilder: (context, i) {
                                  final tpl = _templates[i];
                                  return _templateCard(tpl, tpl == _selectedTemplate, cs, isDark);
                                },
                              ),
                            ),
                            const SizedBox(height: 32),

                            // ── Section: Card Style (Flat/Gradient) ─────────
                            _sectionHeader('Card Style', isDark),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                _styleToggle('Flat', LucideIcons.square, !_isGradient, isDark, cs),
                                const SizedBox(width: 16),
                                _styleToggle('Gradient', LucideIcons.layers, _isGradient, isDark, cs),
                              ],
                            ),
                            const SizedBox(height: 32),

                            // ── Section: Typography ──────────────────────────
                            _sectionHeader('Typography', isDark),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 90,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _fonts.length,
                                separatorBuilder: (_, __) => const SizedBox(width: 12),
                                itemBuilder: (context, i) {
                                  final font = _fonts[i];
                                  return _fontCard(font, font == _selectedFont, cs, isDark);
                                },
                              ),
                            ),
                            const SizedBox(height: 32),

                            // ── Section: Colors ──────────────────────────────
                            _sectionHeader('Accent Glow', isDark),
                            const SizedBox(height: 16),
                            _colorRow(_accentColors, _accentColor, (c) => setState(() => _accentColor = c), cs, isDark),
                            const SizedBox(height: 32),

                            _sectionHeader('Background Material', isDark),
                            const SizedBox(height: 16),
                            _colorRow(_cardColors, _cardColor, (c) => setState(() => _cardColor = c), cs, isDark),
                            const SizedBox(height: 32),

                            _sectionHeader('Text Contrast', isDark),
                            const SizedBox(height: 16),
                            _colorRow(_textColors, _textColor, (c) => setState(() => _textColor = c), cs, isDark),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Sticky Floating Apply Button ──────────────────────────────────
          Positioned(
            bottom: 30,
            left: 30,
            right: 30,
            child: _buildFloatingApplyButton(cs, isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassAppBar(ColorScheme cs, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(LucideIcons.chevronLeft, color: isDark ? Colors.white : Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
          Text(
            'Theme Studio',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 20,
              letterSpacing: 0.5,
              color: isDark ? Colors.white : const Color(0xFF1A1040),
            ),
          ),
          const SizedBox(width: 48), // Balance alignment
        ],
      ),
    );
  }

  Widget _sectionHeader(String text, bool isDark) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 2.0,
        color: isDark ? Colors.white54 : Colors.black45,
      ),
    );
  }

  Widget _colorRow(List<Color> colors, Color selected, ValueChanged<Color> onTap, ColorScheme cs, bool isDark) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: colors.map((color) {
        final isSelected = color.value == selected.value;
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 1.0, end: isSelected ? 1.2 : 1.0),
          duration: const Duration(milliseconds: 300),
          curve: Curves.elasticOut,
          builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
          child: GestureDetector(
            onTap: () => onTap(color),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.white : (isDark ? Colors.white24 : Colors.black12),
                  width: isSelected ? 3.0 : 1.5,
                ),
                boxShadow: isSelected
                    ? [BoxShadow(color: color.withOpacity(0.6), blurRadius: 15, spreadRadius: 2)]
                    : [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))],
              ),
              child: isSelected
                  ? Icon(LucideIcons.check, color: color.computeLuminance() > 0.5 ? Colors.black87 : Colors.white, size: 20)
                  : null,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _templateCard(String name, bool selected, ColorScheme cs, bool isDark) {
    return GestureDetector(
      onTap: () => setState(() => _selectedTemplate = name),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 110,
        decoration: BoxDecoration(
          color: selected ? _accentColor.withOpacity(isDark ? 0.2 : 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? _accentColor : (isDark ? Colors.white12 : Colors.black12),
            width: selected ? 2.0 : 1.0,
          ),
          boxShadow: selected ? [BoxShadow(color: _accentColor.withOpacity(0.15), blurRadius: 10)] : [],
        ),
        child: Center(
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.bold : FontWeight.w500,
              color: selected ? _accentColor : (isDark ? Colors.white70 : Colors.black87),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fontCard(String font, bool selected, ColorScheme cs, bool isDark) {
    final TextStyle preview = ThemeSettings(fontFamily: font).nameStyle().copyWith(
          color: selected ? _accentColor : (isDark ? Colors.white70 : Colors.black87),
          fontSize: 22,
        );
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: selected ? 1.05 : 1.0),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutBack,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: GestureDetector(
        onTap: () => setState(() => _selectedFont = font),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 110,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: selected
                ? _accentColor.withOpacity(0.15)
                : (isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.02)),
            border: Border.all(
              color: selected ? _accentColor : (isDark ? Colors.white12 : Colors.black12),
              width: selected ? 2.0 : 1.0,
            ),
            boxShadow: selected
                ? [BoxShadow(color: _accentColor.withOpacity(0.2), blurRadius: 15)]
                : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Aa', style: preview),
              const Spacer(),
              Text(
                font,
                style: TextStyle(
                  fontSize: 11,
                  color: selected ? _accentColor : (isDark ? Colors.white54 : Colors.black54),
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _styleToggle(String label, IconData icon, bool selected, bool isDark, ColorScheme cs) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _isGradient = label == 'Gradient'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 70,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: selected
                ? _accentColor.withOpacity(0.18)
                : (isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.02)),
            border: Border.all(
              color: selected ? _accentColor : (isDark ? Colors.white12 : Colors.black12),
              width: selected ? 2.0 : 1.0,
            ),
            boxShadow: selected
                ? [BoxShadow(color: _accentColor.withOpacity(0.2), blurRadius: 15)]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 24, color: selected ? _accentColor : (isDark ? Colors.white54 : Colors.black45)),
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected ? _accentColor : (isDark ? Colors.white70 : Colors.black54),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingApplyButton(ColorScheme cs, bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: SizedBox(
          height: 60,
          child: ElevatedButton(
            onPressed: _apply,
            style: ElevatedButton.styleFrom(
              backgroundColor: _accentColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(LucideIcons.sparkles, size: 22),
                const SizedBox(width: 10),
                const Text(
                  'Apply Master Theme',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
