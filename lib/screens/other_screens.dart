// ============================================================
//  MAP SCREEN
// ============================================================
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  String _filter = 'Tout';
  final filters = ['Tout', 'Marchés', 'Restaurants', 'Hôtels', 'Fournisseurs'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: AppColors.card,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 10,
              left: 16, right: 16, bottom: 12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Carte interactive', style: GoogleFonts.sora(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.dark)),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: filters.map((f) {
                      final sel = f == _filter;
                      return GestureDetector(
                        onTap: () => setState(() => _filter = f),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: sel ? AppColors.primary : AppColors.card,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: sel ? AppColors.primary : AppColors.border),
                          ),
                          child: Text(f, style: GoogleFonts.sora(fontSize: 12, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppColors.dark)),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                // Fond carte simulé
                Container(
                  color: const Color(0xFFE8E6E0),
                  child: CustomPaint(
                    painter: _MapPainter(),
                    child: const SizedBox.expand(),
                  ),
                ),
                // Pins
                ..._buildPins(context),
                // Contrôles zoom
                Positioned(
                  right: 14, bottom: 14,
                  child: Column(children: [
                    _ZoomBtn(icon: Icons.add),
                    const SizedBox(height: 6),
                    _ZoomBtn(icon: Icons.remove),
                    const SizedBox(height: 6),
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.my_location, size: 18, color: Colors.white),
                    ),
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPins(BuildContext context) {
    final pins = [
      _PinData(0.22, 0.28, '🏪', 'Marché Xiguan', 0),
      _PinData(0.58, 0.45, '🍽️', 'Rest. Africain', 2),
      _PinData(0.60, 0.20, '📱', 'Électronique', 1),
      _PinData(0.25, 0.62, '🏨', 'Hotel Fortune', 3),
    ];
    return pins.map((p) => Positioned(
      left: MediaQuery.of(context).size.width * p.left - 14,
      top: (MediaQuery.of(context).size.height * 0.5) * p.top,
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/detail', arguments: DemoData.emplacements[p.index]),
        child: Column(children: [
          Container(
            width: 30, height: 30,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Center(child: Text(p.emoji, style: const TextStyle(fontSize: 13))),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            margin: const EdgeInsets.only(top: 3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(p.label, style: GoogleFonts.sora(fontSize: 8, fontWeight: FontWeight.w600, color: AppColors.dark),
              overflow: TextOverflow.ellipsis),
          ),
        ]),
      ),
    )).toList();
  }
}

class _PinData {
  final double left, top;
  final String emoji, label;
  final int index;
  _PinData(this.left, this.top, this.emoji, this.label, this.index);
}

class _ZoomBtn extends StatelessWidget {
  final IconData icon;
  const _ZoomBtn({required this.icon});
  @override
  Widget build(BuildContext context) => Container(
    width: 36, height: 36,
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.border)),
    child: Icon(icon, size: 18, color: AppColors.dark),
  );
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()..color = Colors.white.withOpacity(0.65)..strokeWidth = 8..style = PaintingStyle.stroke;
    final grid = Paint()..color = Colors.white.withOpacity(0.25)..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    canvas.drawLine(Offset(0, size.height * 0.35), Offset(size.width, size.height * 0.35), road);
    canvas.drawLine(Offset(0, size.height * 0.60), Offset(size.width, size.height * 0.60), road);
    canvas.drawLine(Offset(size.width * 0.30, 0), Offset(size.width * 0.30, size.height), road);
    canvas.drawLine(Offset(size.width * 0.65, 0), Offset(size.width * 0.65, size.height), road);
  }
  @override
  bool shouldRepaint(_) => false;
}

// ============================================================
//  AI SCREEN
// ============================================================
class AiScreen extends StatefulWidget {
  const AiScreen({super.key});
  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final _ctrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  final List<_Msg> _messages = [
    _Msg(isAi: true, text: 'Bonjour ! Je suis votre guide IA pour la Chine. Je peux vous aider à trouver des marchés, fournisseurs, restaurants et bien plus encore.'),
  ];
  bool _typing = false;

  final Map<String, String> _responses = {
    'marchés à guangzhou': 'À Guangzhou, je vous recommande :\n\n📍 Marché de Xiguan — Vêtements et chaussures, Ligne 1 station Changshou Lu\n📍 Marché Tianhe — Électronique, Ligne 3 station Tianhe\n\nLes prix sont négociables surtout pour les achats en gros.',
    'fournisseurs téléphones': 'Pour les téléphones et accessoires, Huaqiangbei à Shenzhen est la référence mondiale.\n\n👤 Zhang Wei (WeChat: zhangwei-hqb) — Contact fiable pour les grossistes africains.\n\nConseils : venez en semaine pour éviter la foule.',
    'restaurants africains': 'Le restaurant Chez Mamadou à Guangzhou est très apprécié :\n\n📍 12 Renmin Lu, Yuexiu District\n🚇 Ligne 6, station Cultural Park, sortie B\n⏰ Ouvert 11h-22h\n\nThiéboudienne, yassa, attiéké au menu !',
    'paiement en chine': 'En Chine, les paiements se font principalement via :\n\n💳 WeChat Pay — Liez votre carte internationale\n💳 Alipay — Alternative populaire\n💵 Espèces (yuan/RMB) — Acceptés partout\n\nConseils : retirez des yuans à l\'aéroport à votre arrivée.',
  };

  void _send([String? text]) async {
    final q = (text ?? _ctrl.text).trim();
    if (q.isEmpty) return;
    setState(() {
      _messages.add(_Msg(isAi: false, text: q));
      _typing = true;
      _ctrl.clear();
    });
    _scroll();
    await Future.delayed(const Duration(seconds: 2));
    final key = q.toLowerCase();
    final resp = _responses.entries
        .firstWhere((e) => key.contains(e.key.split(' ')[0]), orElse: () => MapEntry('', 'Je recherche cette information pour vous. Consultez la section carte pour trouver les lieux les plus proches de vous.'))
        .value;
    if (mounted) {
      setState(() {
        _messages.add(_Msg(isAi: true, text: resp));
        _typing = false;
      });
      _scroll();
    }
  }

  void _scroll() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(_scrollCtrl.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Column(
        children: [
          Container(
            color: AppColors.dark,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              left: 16, right: 16, bottom: 14,
            ),
            child: Row(children: [
              Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary)),
              const SizedBox(width: 8),
              Text('IA Guide', style: GoogleFonts.sora(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
              const SizedBox(width: 6),
              Text('Assistant intelligent', style: GoogleFonts.sora(fontSize: 11, color: Colors.white38)),
            ]),
          ),
          Expanded(
            child: Container(
              color: AppColors.surface,
              child: ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.all(14),
                itemCount: _messages.length + (_typing ? 1 : 0),
                itemBuilder: (_, i) {
                  if (i == _messages.length) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          for (int d = 0; d < 3; d++) ...[
                            Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.subtle)),
                            if (d < 2) const SizedBox(width: 4),
                          ],
                        ]),
                      ),
                    );
                  }
                  final m = _messages[i];
                  return Align(
                    alignment: m.isAi ? Alignment.centerLeft : Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
                      decoration: BoxDecoration(
                        color: m.isAi ? Colors.white : AppColors.primary,
                        borderRadius: BorderRadius.only(
                          topLeft:     const Radius.circular(14),
                          topRight:    const Radius.circular(14),
                          bottomLeft:  Radius.circular(m.isAi ? 4 : 14),
                          bottomRight: Radius.circular(m.isAi ? 14 : 4),
                        ),
                        border: m.isAi ? Border.all(color: AppColors.border) : null,
                      ),
                      child: Text(m.text, style: GoogleFonts.sora(fontSize: 12, color: m.isAi ? AppColors.dark : Colors.white, height: 1.6)),
                    ),
                  );
                },
              ),
            ),
          ),
          // Suggestions
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                for (final s in ['Marchés à Guangzhou', 'Fournisseurs téléphones', 'Restaurants africains', 'Paiement en Chine'])
                  GestureDetector(
                    onTap: () => _send(s),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
                      child: Text(s, style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.dark)),
                    ),
                  ),
              ]),
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  onSubmitted: (_) => _send(),
                  decoration: InputDecoration(
                    hintText: 'Posez votre question...',
                    hintStyle: GoogleFonts.sora(fontSize: 12, color: AppColors.subtle),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: AppColors.border)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _send,
                child: Container(
                  width: 38, height: 38,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
                  child: const Icon(Icons.send, size: 16, color: Colors.white),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _Msg {
  final bool isAi;
  final String text;
  _Msg({required this.isAi, required this.text});
}

// ============================================================
//  FAVORITES SCREEN
// ============================================================
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: AppColors.primary,
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10, left: 16, right: 16, bottom: 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Mes Favoris', style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
              Text('Vos lieux sauvegardés', style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
            ]),
          ),
          Expanded(
            child: Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.favorite_outline, size: 52, color: AppColors.subtle),
                const SizedBox(height: 12),
                Text('Aucun favori encore', style: GoogleFonts.sora(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.dark)),
                const SizedBox(height: 6),
                Text('Explorez les lieux et sauvegardez\nvos préférés !', textAlign: TextAlign.center, style: GoogleFonts.sora(fontSize: 13, color: AppColors.muted, height: 1.6)),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                    child: Text('Explorer', style: GoogleFonts.sora(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
//  PROFILE SCREEN
// ============================================================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: AppColors.primary,
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10, left: 16, right: 16, bottom: 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Mon Profil', style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
              Text('Compte commerçant', style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
            ]),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Avatar + infos
                  Row(children: [
                    Container(
                      width: 60, height: 60,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
                      child: const Center(child: Text('AM', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white))),
                    ),
                    const SizedBox(width: 14),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Amadou Mbaye', style: GoogleFonts.sora(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.dark)),
                      Text('Dakar, Sénégal 🇸🇳', style: GoogleFonts.sora(fontSize: 12, color: AppColors.muted)),
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(6)),
                        child: Text('Contributeur vérifié', style: GoogleFonts.sora(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.primary)),
                      ),
                    ]),
                  ]),
                  const SizedBox(height: 16),
                  // Stats
                  Row(children: [
                    for (final s in [('12', 'Favoris'), ('5', 'Contributions'), ('3', 'Voyages')])
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: s.$1 != '3' ? 8 : 0),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border)),
                          child: Column(children: [
                            Text(s.$1, style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary)),
                            Text(s.$2, style: GoogleFonts.sora(fontSize: 10, color: AppColors.muted)),
                          ]),
                        ),
                      ),
                  ]),
                  const SizedBox(height: 16),
                  // Menu
                  for (final m in [
                    (Icons.person_outline, 'Modifier le profil'),
                    (Icons.star_outline, 'Mes contributions'),
                    (Icons.settings_outlined, 'Paramètres'),
                    (Icons.help_outline, 'Aide & Support'),
                  ]) _MenuItem(icon: m.$1, label: m.$2),
                  const SizedBox(height: 4),
                  _MenuItem(icon: Icons.logout, label: 'Déconnexion', danger: true, onTap: () => Navigator.pushReplacementNamed(context, '/login')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool danger;
  final VoidCallback? onTap;
  const _MenuItem({required this.icon, required this.label, this.danger = false, this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: danger ? AppColors.error.withOpacity(0.2) : AppColors.border),
        ),
        child: Row(children: [
          Icon(icon, size: 20, color: danger ? AppColors.error : AppColors.muted),
          const SizedBox(width: 12),
          Text(label, style: GoogleFonts.sora(fontSize: 13, color: danger ? AppColors.error : AppColors.dark)),
          const Spacer(),
          Icon(Icons.chevron_right, size: 18, color: danger ? AppColors.error : AppColors.subtle),
        ]),
      ),
    );
  }
}
