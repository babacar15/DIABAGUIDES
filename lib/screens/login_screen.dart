import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

// ===================== LOGIN SCREEN =====================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _pwdCtrl   = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  void _login() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _loading = false);
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header bleu
          Container(
            color: AppColors.primary,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              left: 20, right: 20, bottom: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.arrow_back_ios, size: 14, color: Colors.white70),
                      Text('Retour', style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text('Connexion', style: GoogleFonts.sora(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                Text('Bon retour parmi nous', style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ),
          // Formulaire
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              margin: const EdgeInsets.only(top: -8),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    DGField(label: 'Email', hint: 'amadou@example.com', controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      suffixIcon: const Icon(Icons.email_outlined, size: 18)),
                    const SizedBox(height: 14),
                    DGField(
                      label: 'Mot de passe', hint: '••••••••', controller: _pwdCtrl,
                      obscure: _obscure,
                      suffixIcon: GestureDetector(
                        onTap: () => setState(() => _obscure = !_obscure),
                        child: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Mot de passe oublié ?', style: GoogleFonts.sora(fontSize: 12, color: AppColors.primary)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    DGButton(label: _loading ? 'Connexion...' : 'Se connecter', onTap: _loading ? null : _login),
                    const SizedBox(height: 20),
                    Row(children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text('ou continuer avec', style: GoogleFonts.sora(fontSize: 11, color: AppColors.subtle)),
                      ),
                      const Expanded(child: Divider()),
                    ]),
                    const SizedBox(height: 16),
                    Row(children: [
                      Expanded(child: _SocialBtn(label: 'Google', icon: Icons.g_mobiledata)),
                      const SizedBox(width: 10),
                      Expanded(child: _SocialBtn(label: 'LinkedIn', icon: Icons.work_outline)),
                    ]),
                    const SizedBox(height: 24),
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pushReplacementNamed(context, '/register'),
                        child: RichText(
                          text: TextSpan(
                            style: GoogleFonts.sora(fontSize: 13, color: AppColors.muted),
                            children: [
                              const TextSpan(text: "Pas encore de compte ? "),
                              TextSpan(text: "S'inscrire", style: GoogleFonts.sora(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== REGISTER SCREEN =====================
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nomCtrl   = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _telCtrl   = TextEditingController();
  final _pwdCtrl   = TextEditingController();
  String _role = 'Commerçant';
  bool _obscure = true;
  double _pwdStrength = 0;

  void _checkPwd(String v) {
    double s = 0;
    if (v.length >= 8) s += 0.25;
    if (v.contains(RegExp(r'[A-Z]'))) s += 0.25;
    if (v.contains(RegExp(r'[0-9]'))) s += 0.25;
    if (v.contains(RegExp(r'[^A-Za-z0-9]'))) s += 0.25;
    setState(() => _pwdStrength = s);
  }

  Color get _pwdColor {
    if (_pwdStrength <= 0.25) return AppColors.error;
    if (_pwdStrength <= 0.5)  return AppColors.warning;
    if (_pwdStrength <= 0.75) return AppColors.gold;
    return AppColors.success;
  }

  String get _pwdLabel {
    if (_pwdStrength <= 0.25) return 'Très faible';
    if (_pwdStrength <= 0.5)  return 'Faible';
    if (_pwdStrength <= 0.75) return 'Moyen';
    return 'Fort';
  }

  void _register() {
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: AppColors.dark,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              left: 20, right: 20, bottom: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.arrow_back_ios, size: 14, color: Colors.white70),
                    Text('Retour', style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
                  ]),
                ),
                const SizedBox(height: 10),
                Text('Créer un compte', style: GoogleFonts.sora(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                Text('Rejoignez la communauté DIABA GUIDES', style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
              margin: const EdgeInsets.only(top: -8),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    // Avatar upload
                    Center(
                      child: Column(children: [
                        Container(
                          width: 72, height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryLight,
                            border: Border.all(color: AppColors.primary.withOpacity(0.4), width: 2, style: BorderStyle.solid),
                          ),
                          child: const Icon(Icons.add_a_photo_outlined, color: AppColors.primary, size: 28),
                        ),
                        const SizedBox(height: 6),
                        Text('Ajouter une photo', style: GoogleFonts.sora(fontSize: 11, color: AppColors.muted)),
                      ]),
                    ),
                    const SizedBox(height: 20),
                    DGField(label: 'Nom complet', hint: 'Amadou Mbaye', controller: _nomCtrl, suffixIcon: const Icon(Icons.person_outline, size: 18)),
                    const SizedBox(height: 14),
                    DGField(label: 'Email', hint: 'votre@email.com', controller: _emailCtrl, keyboardType: TextInputType.emailAddress, suffixIcon: const Icon(Icons.email_outlined, size: 18)),
                    const SizedBox(height: 14),
                    // Téléphone avec indicatif
                    Text('TÉLÉPHONE', style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.muted, letterSpacing: 0.5)),
                    const SizedBox(height: 6),
                    Row(children: [
                      Container(
                        width: 90,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.border, width: 1.5),
                          borderRadius: BorderRadius.circular(11),
                          color: AppColors.surface,
                        ),
                        child: Text('+221 🇸🇳', style: GoogleFonts.sora(fontSize: 12)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _telCtrl,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(hintText: '77 000 00 00', hintStyle: GoogleFonts.sora(fontSize: 13, color: AppColors.subtle)),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 14),
                    // Mot de passe
                    DGField(
                      label: 'Mot de passe', hint: '8 caractères minimum',
                      controller: _pwdCtrl, obscure: _obscure,
                      onChanged: _checkPwd,
                      suffixIcon: GestureDetector(
                        onTap: () => setState(() => _obscure = !_obscure),
                        child: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18),
                      ),
                    ),
                    if (_pwdCtrl.text.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: _pwdStrength, minHeight: 3,
                          backgroundColor: AppColors.border,
                          valueColor: AlwaysStoppedAnimation(_pwdColor),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(_pwdLabel, style: GoogleFonts.sora(fontSize: 10, color: _pwdColor)),
                    ],
                    const SizedBox(height: 16),
                    // Rôle
                    Text('VOUS ÊTES', style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.muted, letterSpacing: 0.5)),
                    const SizedBox(height: 8),
                    Row(children: [
                      for (final r in ['Commerçant', 'Fournisseur', 'Guide'])
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _role = r),
                            child: Container(
                              margin: EdgeInsets.only(right: r != 'Guide' ? 8 : 0),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: _role == r ? AppColors.primaryLight : AppColors.surface,
                                border: Border.all(color: _role == r ? AppColors.primary : AppColors.border, width: 1.5),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(r, textAlign: TextAlign.center, style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: _role == r ? AppColors.primary : AppColors.dark)),
                            ),
                          ),
                        ),
                    ]),
                    const SizedBox(height: 20),
                    DGButton(label: 'Créer mon compte', onTap: _register),
                    const SizedBox(height: 14),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: GoogleFonts.sora(fontSize: 10, color: AppColors.muted, height: 1.6),
                          children: [
                            const TextSpan(text: 'En créant un compte, vous acceptez nos '),
                            TextSpan(text: 'Conditions d\'utilisation', style: GoogleFonts.sora(fontSize: 10, color: AppColors.primary)),
                            const TextSpan(text: ' et notre '),
                            TextSpan(text: 'Politique de confidentialité', style: GoogleFonts.sora(fontSize: 10, color: AppColors.primary)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                        child: RichText(
                          text: TextSpan(
                            style: GoogleFonts.sora(fontSize: 13, color: AppColors.muted),
                            children: [
                              const TextSpan(text: 'Déjà un compte ? '),
                              TextSpan(text: 'Se connecter', style: GoogleFonts.sora(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  const _SocialBtn({required this.label, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border, width: 1.5),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: AppColors.dark),
          const SizedBox(width: 6),
          Text(label, style: GoogleFonts.sora(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.dark)),
        ],
      ),
    );
  }
}
