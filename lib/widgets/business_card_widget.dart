import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/user_model.dart';

class BusinessCardWidget extends StatelessWidget {
  final UserModel user;
  final ThemeSettings theme;
  final bool isMini;

  const BusinessCardWidget({
    super.key,
    required this.user,
    required this.theme,
    this.isMini = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget card;
    switch (theme.templateType) {
      case 'Corporate':
        card = _buildCorporate();
        break;
      case 'Creative':
        card = _buildCreative();
        break;
      case 'Dark Pro':
        card = _buildDarkPro();
        break;
      case 'Elegant':
        card = _buildElegant();
        break;
      case 'Modern':
      default:
        card = _buildModern();
        break;
    }

    if (isMini) return card;

    return Hero(
      tag: 'business-card',
      child: Material(color: Colors.transparent, child: card),
    );
  }

  // ── 1. Modern (Default Glassmorphic) ──────────────────────────
  Widget _buildModern() {
    final double borderRadius = isMini ? 14 : 22;
    final double padding = isMini ? 14 : 24;

    BoxDecoration decoration;
    if (theme.isGradient) {
      decoration = BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          colors: [theme.cardColor, Color.lerp(theme.cardColor, theme.accentColor, 0.55)!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: theme.accentColor.withOpacity(0.35), blurRadius: isMini ? 10 : 22, offset: const Offset(0, 6)),
        ],
      );
    } else {
      decoration = BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: theme.cardColor,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.28), blurRadius: isMini ? 8 : 20, offset: const Offset(0, 5)),
        ],
      );
    }

    return Container(
      width: isMini ? 270 : double.infinity,
      decoration: decoration,
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _avatar(radius: isMini ? 22 : 36),
              SizedBox(width: isMini ? 10 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _nameText(),
                    const SizedBox(height: 2),
                    _titleText(),
                    const SizedBox(height: 1),
                    _companyText(theme.accentColor),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: isMini ? 10 : 18),
          Divider(color: theme.textColor.withOpacity(0.15), height: 1),
          SizedBox(height: isMini ? 10 : 16),
          _contactRows(),
        ],
      ),
    );
  }

  // ── 2. Corporate (Minimal, Sharp) ─────────────────────────────
  Widget _buildCorporate() {
    final double padding = isMini ? 16 : 28;
    return Container(
      width: isMini ? 270 : double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMini ? 6 : 8),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _nameText(overrideColor: const Color(0xFF0F172A)),
                    const SizedBox(height: 4),
                    _titleText(overrideColor: const Color(0xFF64748B)),
                    const SizedBox(height: 8),
                    _companyText(theme.accentColor),
                  ],
                ),
              ),
              Container(
                width: isMini ? 40 : 64,
                height: isMini ? 40 : 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(isMini ? 4 : 6),
                ),
                child: Center(
                  child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                    style: TextStyle(fontSize: isMini ? 20 : 28, fontWeight: FontWeight.bold, color: const Color(0xFF334155)),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMini ? 16 : 24),
          _contactRows(overrideColor: const Color(0xFF475569)),
        ],
      ),
    );
  }

  // ── 3. Creative (Bold, Centered, Saturated) ───────────────────
  Widget _buildCreative() {
    return Container(
      width: isMini ? 270 : double.infinity,
      decoration: BoxDecoration(
        color: theme.accentColor, // Entire card is accent color!
        borderRadius: BorderRadius.circular(isMini ? 24 : 32),
        boxShadow: [
          BoxShadow(color: theme.accentColor.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      padding: EdgeInsets.all(isMini ? 20 : 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: isMini ? 32 : 48,
            backgroundColor: Colors.white,
            child: Text(
              user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
              style: TextStyle(fontSize: isMini ? 32 : 48, fontWeight: FontWeight.w900, color: theme.accentColor),
            ),
          ),
          SizedBox(height: isMini ? 16 : 24),
          _nameText(overrideColor: Colors.white, center: true, sizeBoost: 2),
          const SizedBox(height: 4),
          _titleText(overrideColor: Colors.white70, center: true),
          const SizedBox(height: 4),
          _companyText(Colors.white.withOpacity(0.9), center: true),
          SizedBox(height: isMini ? 20 : 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(isMini ? 16 : 20),
            ),
            child: _contactRows(overrideColor: Colors.white, iconColor: Colors.white),
          ),
        ],
      ),
    );
  }

  // ── 4. Dark Pro (Hacker, Neon, Monospace) ─────────────────────
  Widget _buildDarkPro() {
    return Container(
      width: isMini ? 270 : double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F13), // Forced deeply dark
        borderRadius: BorderRadius.circular(isMini ? 8 : 12),
        border: Border.all(color: theme.accentColor.withOpacity(0.5), width: 1),
        boxShadow: [
          BoxShadow(color: theme.accentColor.withOpacity(0.2), blurRadius: 30, spreadRadius: -5),
        ],
      ),
      padding: EdgeInsets.all(isMini ? 20 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(LucideIcons.terminalSquare, color: theme.accentColor, size: isMini ? 24 : 36),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  user.name.toUpperCase(),
                  style: theme.nameStyle().copyWith(color: Colors.white, fontSize: isMini ? 16 : 24, letterSpacing: 2),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: isMini ? 16 : 24),
          _titleText(overrideColor: const Color(0xFFA1A1AA)),
          const SizedBox(height: 4),
          _companyText(theme.accentColor),
          SizedBox(height: isMini ? 20 : 32),
          // Command-line style contact format
          if (user.phone.isNotEmpty) _darkProRow('> TEL:', user.phone),
          if (user.email.isNotEmpty) _darkProRow('> EML:', user.email),
          if (user.website.isNotEmpty) _darkProRow('> URL:', user.website),
        ],
      ),
    );
  }

  Widget _darkProRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(label, style: TextStyle(color: theme.accentColor, fontSize: isMini ? 10 : 13, fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(child: Text(value, style: TextStyle(color: const Color(0xFFD4D4D8), fontSize: isMini ? 10 : 13), maxLines: 1, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }

  // ── 5. Elegant (Soft, Centered, Serif-ish) ────────────────────
  Widget _buildElegant() {
    return Container(
      width: isMini ? 270 : double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFAF9F6), // Off-white elegant canvas
        borderRadius: BorderRadius.circular(isMini ? 20 : 30),
        border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 24, offset: const Offset(0, 12)),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: isMini ? 20 : 32, vertical: isMini ? 32 : 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: theme.accentColor.withOpacity(0.3), width: 1),
            ),
            child: CircleAvatar(
              radius: isMini ? 28 : 42,
              backgroundColor: const Color(0xFFF3F4F6),
              child: Text(
                user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                style: TextStyle(fontSize: isMini ? 26 : 38, fontWeight: FontWeight.w400, color: const Color(0xFF111827), fontFamily: 'Georgia'),
              ),
            ),
          ),
          SizedBox(height: isMini ? 16 : 24),
          Text(
            user.name,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: isMini ? 18 : 26, fontWeight: FontWeight.w400, color: const Color(0xFF111827), letterSpacing: 1.2, fontFamily: 'Georgia'),
            maxLines: 1, overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            user.title.toUpperCase(),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: isMini ? 9 : 12, fontWeight: FontWeight.w600, color: theme.accentColor, letterSpacing: 3),
            maxLines: 1, overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: isMini ? 24 : 36),
          Divider(color: const Color(0xFFE5E5E5), height: 1, indent: isMini ? 20 : 40, endIndent: isMini ? 20 : 40),
          SizedBox(height: isMini ? 20 : 32),
          _contactRows(overrideColor: const Color(0xFF4B5563), iconColor: const Color(0xFF9CA3AF), center: true),
        ],
      ),
    );
  }

  // ── Generic Render Helpers ─────────────────────────────────────
  Widget _avatar({required double radius}) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: theme.accentColor.withOpacity(0.25),
      child: Text(
        user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
        style: TextStyle(fontSize: radius * 0.9, fontWeight: FontWeight.bold, color: theme.accentColor),
      ),
    );
  }

  Widget _nameText({Color? overrideColor, bool center = false, double sizeBoost = 0}) {
    return Text(
      user.name,
      textAlign: center ? TextAlign.center : TextAlign.start,
      style: theme.nameStyle().copyWith(color: overrideColor ?? theme.textColor, fontSize: (isMini ? 15 : 22) + sizeBoost),
      maxLines: 1, overflow: TextOverflow.ellipsis,
    );
  }

  Widget _titleText({Color? overrideColor, bool center = false}) {
    return Text(
      user.title,
      textAlign: center ? TextAlign.center : TextAlign.start,
      style: TextStyle(color: overrideColor ?? theme.textColor.withOpacity(0.78), fontSize: isMini ? 11 : 14, letterSpacing: 0.3),
      maxLines: 1, overflow: TextOverflow.ellipsis,
    );
  }

  Widget _companyText(Color color, {bool center = false}) {
    if (user.company.isEmpty) return const SizedBox.shrink();
    return Text(
      user.company,
      textAlign: center ? TextAlign.center : TextAlign.start,
      style: TextStyle(color: color, fontSize: isMini ? 11 : 14, fontWeight: FontWeight.w600),
      maxLines: 1, overflow: TextOverflow.ellipsis,
    );
  }

  Widget _contactRows({Color? overrideColor, Color? iconColor, bool center = false}) {
    final style = TextStyle(color: overrideColor ?? theme.textColor.withOpacity(0.82), fontSize: isMini ? 10 : 13);
    return Column(
      crossAxisAlignment: center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        if (user.phone.isNotEmpty) _infoRow(LucideIcons.phone, user.phone, style, iconColor, center),
        if (user.email.isNotEmpty) _infoRow(LucideIcons.mail, user.email, style, iconColor, center),
        if (user.website.isNotEmpty) _infoRow(LucideIcons.globe, user.website, style, iconColor, center),
        if (user.address.isNotEmpty && !isMini) _infoRow(LucideIcons.mapPin, user.address, style, iconColor, center),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text, TextStyle style, Color? iconColor, bool center) {
    if (center) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: (style.fontSize ?? 12) + 2, color: iconColor ?? theme.accentColor),
            const SizedBox(width: 8),
            Flexible(child: Text(text, style: style, maxLines: 1, overflow: TextOverflow.ellipsis)),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: (style.fontSize ?? 12) + 2, color: iconColor ?? theme.accentColor),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: style, maxLines: 1, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
