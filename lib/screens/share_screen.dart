import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/user_model.dart';
import '../widgets/business_card_widget.dart';
import '../utils/analytics_service.dart';

class ShareScreen extends StatefulWidget {
  final UserModel user;
  final ThemeSettings theme;

  const ShareScreen({super.key, required this.user, required this.theme});

  @override
  State<ShareScreen> createState() => _ShareScreenState();
}

class _ShareScreenState extends State<ShareScreen>
    with SingleTickerProviderStateMixin {
  double _shareOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Fade in share buttons after Hero animation settles
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _shareOpacity = 1.0);
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontWeight: FontWeight.w600)),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFF7C3AED),
      ),
    );
  }

  void _handleShare(String message) {
    AnalyticsService().incrementShare();
    _showSnackBar(message);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF07050E) : const Color(0xFFF8F7FA);
    final surface = isDark ? const Color(0xFF0B081A) : Colors.white;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(LucideIcons.chevronLeft, color: cs.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Share Card',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : const Color(0xFF1A1040),
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Full business card with Hero ───────────────────────
            BusinessCardWidget(user: widget.user, theme: widget.theme),

            const SizedBox(height: 36),

            // ── Share via ─────────────────────────────────────────
            AnimatedOpacity(
              opacity: _shareOpacity,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeIn,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SHARE VIA',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Share buttons grid
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.85,
                    children: [
                      _shareButton(
                        icon: LucideIcons.messageCircle,
                        label: 'WhatsApp',
                        color: const Color(0xFF25D366),
                        onTap: () => _handleShare('Shared via WhatsApp!'),
                        isDark: isDark,
                      ),
                      _shareButton(
                        icon: LucideIcons.mail,
                        label: 'Email',
                        color: const Color(0xFFEA4335),
                        onTap: () => _handleShare('Card shared via Email!'),
                        isDark: isDark,
                      ),
                      _shareButton(
                        icon: LucideIcons.briefcase,
                        label: 'LinkedIn',
                        color: const Color(0xFF0A66C2),
                        onTap: () => _handleShare('Shared to LinkedIn!'),
                        isDark: isDark,
                      ),
                      _shareButton(
                        icon: LucideIcons.link,
                        label: 'Copy Link',
                        color: cs.primary,
                        onTap: () => _handleShare('Link copied to clipboard!'),
                        isDark: isDark,
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // ── QR Code placeholder ────────────────────────
                  Text(
                    'QR CODE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: Container(
                      width: 170,
                      height: 170,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: isDark
                            ? Colors.white.withOpacity(0.06)
                            : Colors.white,
                        border: Border.all(
                          color: isDark ? Colors.white12 : Colors.black12,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          QrImageView(
                            data: widget.user.toVCard().isNotEmpty ? widget.user.toVCard() : 'No Data',
                            version: QrVersions.auto,
                            size: 110.0,
                            padding: EdgeInsets.zero,
                            backgroundColor: Colors.transparent,
                            dataModuleStyle: QrDataModuleStyle(
                              dataModuleShape: QrDataModuleShape.square,
                              color: isDark ? Colors.white : widget.theme.accentColor,
                            ),
                            eyeStyle: QrEyeStyle(
                              eyeShape: QrEyeShape.square,
                              color: isDark ? Colors.white : widget.theme.accentColor,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Scan to connect',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white54 : Colors.black45,
                            ),
                          ),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ── Download button ────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        AnalyticsService().incrementScan();
                        _showSnackBar('Card saved to gallery!');
                      },
                      icon: const Icon(LucideIcons.download),
                      label: const Text(
                        'Download as Image',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cs.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 6,
                        shadowColor: cs.primary.withOpacity(0.45),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _shareButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.15),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
