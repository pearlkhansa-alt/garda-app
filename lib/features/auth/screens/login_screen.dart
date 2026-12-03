import 'package:flutter/material.dart';
import '../../../theme/garda_colors.dart';
import '../widgets/garda_logo_header.dart';
import '../widgets/garda_pill_input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 850));
    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selamat datang, ${_emailController.text.trim()}!'),
        backgroundColor: GardaColors.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showInfoSheet(String title, String message) {
    showModalBottomSheet(
      context: context,
      backgroundColor: GardaColors.cardFlat,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: const TextStyle(
                color: GardaColors.textSecondary,
                fontSize: 13.5,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: GardaColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Mengerti'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GardaColors.bg,
      body: Stack(
        children: [
          // Background mesh blur biru halus penuh tanpa batas garis
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _BlueMeshGlowPainter(),
              ),
            ),
          ),

          // Konten Utama
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: constraints.maxHeight * 0.30),
                                const GardaLogoHeader(),
                                const SizedBox(height: 18),
                                const Text(
                                  'Masuk ke Akun',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: GardaColors.textPrimary,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.6,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Khusus Musyrifah & Pembina Asrama',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: GardaColors.textSecondary,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(height: 28),
                                GardaPillInput(
                                  controller: _emailController,
                                  hintText: 'Email atau Username',
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (val) {
                                    if (val == null || val.trim().isEmpty) {
                                      return 'Email atau username wajib diisi';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 14),
                                GardaPillInput(
                                  controller: _passwordController,
                                  hintText: 'Kata Sandi',
                                  obscureText: _obscurePassword,
                                  validator: (val) {
                                    if (val == null || val.isEmpty) {
                                      return 'Kata sandi wajib diisi';
                                    }
                                    return null;
                                  },
                                  suffixIcon: Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        color: GardaColors.textSecondary,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: GestureDetector(
                                    onTap: () => _showInfoSheet(
                                      'Lupa Kata Sandi?',
                                      'Silakan hubungi Admin Kesantrian atau Koordinator Unit Kesehatan Asrama untuk melakukan reset kata sandi akun Musyrifah/Pembina.',
                                    ),
                                    child: const Text(
                                      'Lupa kata sandi?',
                                      style: TextStyle(
                                        color: GardaColors.primaryLight,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                const SizedBox(height: 24),
                                Container(
                                  width: double.infinity,
                                  height: 54,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: [
                                        Color(0xFF1759E6),
                                        Color(0xFF4D8BFF),
                                        Color(0xFF1759E6),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: GardaColors.primary
                                            .withOpacity(0.45),
                                        blurRadius: 20,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: ElevatedButton(
                                    onPressed: _isLoading ? null : _handleLogin,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      disabledBackgroundColor:
                                          Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                            width: 22,
                                            height: 22,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Text(
                                            'Masuk',
                                            style: TextStyle(
                                              fontSize: 15.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Wrap(
                                  alignment: WrapAlignment.center,
                                  children: [
                                    const Text(
                                      'Belum terdaftar? ',
                                      style: TextStyle(
                                        color: GardaColors.textPrimary,
                                        fontSize: 13,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () => _showInfoSheet(
                                        'Pendaftaran Akun Baru',
                                        'Pembuatan akun Garda Keasramaan hanya dilakukan oleh Admin Asrama. Hubungi operator bagian kesantrian untuk aktivasi akunmu.',
                                      ),
                                      child: const Text(
                                        'Hubungi Admin Asrama',
                                        style: TextStyle(
                                          color: GardaColors.textSecondary,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlueMeshGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Orb biru elektrik besar di kiri atas
    final leftBluePaint = Paint()
      ..color = const Color(0xFF1759E6).withOpacity(0.75)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 95);
    canvas.drawCircle(Offset(w * 0.22, h * 0.14), w * 0.52, leftBluePaint);

    // 2. Orb biru muda cerah di kanan atas (efek pendaran terang ala referensi)
    final rightHighlightPaint = Paint()
      ..color = const Color(0xFF7AA7FF).withOpacity(0.62)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 105);
    canvas.drawCircle(Offset(w * 0.82, h * 0.10), w * 0.46, rightHighlightPaint);

    // 3. Kilau biru keputihan lembut di sudut kanan atas
    final topSparkPaint = Paint()
      ..color = const Color(0xFFD6E4FF).withOpacity(0.45)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 85);
    canvas.drawCircle(Offset(w * 0.90, h * 0.03), w * 0.30, topSparkPaint);

    // 4. Lapisan gradasi vertikal ke #141414 agar transisinya super mulus tanpa garis
    final fadeRect = Rect.fromLTWH(0, 0, w, h);
    final fadePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 0.32, 0.56, 1.0],
        colors: [
          Colors.transparent,
          GardaColors.bg.withOpacity(0.20),
          GardaColors.bg.withOpacity(0.92),
          GardaColors.bg,
        ],
      ).createShader(fadeRect);
    canvas.drawRect(fadeRect, fadePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}