// ============================================================
//  HOME SCREEN
// ============================================================
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedVille = 'Guangzhou';
  String _selectedCat   = '';

  List<EmplacementModel> get _filtered {
    return DemoData.emplacements.where((e) {
      final villeOk = _selectedVille.isEmpty || e.ville == _selectedVille;
      final catOk   = _selectedCat.isEmpty   || e.typeNom == _selectedCat;
      return villeOk && catOk;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            color: AppColors.primary,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 10,
              left: 16, right: 16, bottom: 16,
            ),
            child: Column(
              children: [
                Row(children: [
                  Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(9)),
                    child: const Icon(Icons.location_on, color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('DIABA GUIDES', style: GoogleFonts.sora(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.5)),
                    Text('Guide du commerçant africain', style: GoogleFonts.sora(fontSize: 10, color: Colors.white70)),
                  ]),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined, color: Colors.white70, size: 22),
                    onPressed: () {},
                  ),
                ]),
                const SizedBox(height: 12),
                Container(
                  height: 42,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Row(children: [
                    const SizedBox(width: 12),
                    const Icon(Icons.search, color: AppColors.subtle, size: 18),
                    const SizedBox(width: 8),
                    Text('Marchés, fournisseurs, hôtels...', style: GoogleFonts.sora(fontSize: 12, color: AppColors.subtle)),
                  ]),
                ),
              ],
            ),
          ),
          // Contenu
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Villes
                  Text('VILLES', style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.muted, letterSpacing: 0.5)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: DemoData.villes.map((v) {
                        final sel = v.nomFr == _selectedVille;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedVille = v.nomFr),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: sel ? AppColors.primary : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: sel ? AppColors.primary : AppColors.border, width: 1.5),
                            ),
                            child: Row(mainAxisSize: MainAxisSize.min, children: [
                              Text(v.nomFr, style: GoogleFonts.sora(fontSize: 12, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppColors.dark)),
                              const SizedBox(width: 5),
                              Text(v.nomLocal ?? '', style: GoogleFonts.sora(fontSize: 10, color: sel ? Colors.white70 : AppColors.subtle)),
                            ]),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 18),
                  // Catégories
                  Text('CATÉGORIES', style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.muted, letterSpacing: 0.5)),
                  const SizedBox(height: 8),
                  GridView.count(
                    crossAxisCount: 4, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 0.9,
                    children: [
                      _CatItem(emoji: '🏪', label: 'Marchés',     cat: 'Marché',     selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                      _CatItem(emoji: '🏭', label: 'Fournisseurs',cat: 'Fournisseur',selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                      _CatItem(emoji: '🍽️', label: 'Restaurants', cat: 'Restaurant', selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                      _CatItem(emoji: '🏨', label: 'Hôtels',      cat: 'Hôtel',      selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                      _CatItem(emoji: '🚇', label: 'Transports',  cat: 'Transport',  selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                      _CatItem(emoji: '💱', label: 'Change',      cat: 'Change',     selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                      _CatItem(emoji: '📦', label: 'Entrepôts',   cat: 'Entrepôt',   selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                      _CatItem(emoji: '🔍', label: 'Tout voir',   cat: '',           selected: _selectedCat, onTap: (c) => setState(() => _selectedCat = c)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  // Lieux
                  Text('LIEUX POPULAIRES', style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.muted, letterSpacing: 0.5)),
                  const SizedBox(height: 8),
                  ..._filtered.map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: PlaceCard(
                      place: e,
                      onTap: () => Navigator.pushNamed(context, '/detail', arguments: e),
                    ),
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CatItem extends StatelessWidget {
  final String emoji, label, cat, selected;
  final ValueChanged<String> onTap;
  const _CatItem({required this.emoji, required this.label, required this.cat, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final sel = cat == selected;
    return GestureDetector(
      onTap: () => onTap(cat),
      child: Container(
        decoration: BoxDecoration(
          color: sel ? AppColors.primaryLight : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: sel ? AppColors.primary : AppColors.border),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 4),
          Text(label, textAlign: TextAlign.center, style: GoogleFonts.sora(fontSize: 9, fontWeight: FontWeight.w500, color: sel ? AppColors.primary : AppColors.dark)),
        ]),
      ),
    );
  }
}
