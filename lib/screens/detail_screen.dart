import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class DetailScreen extends StatefulWidget {
  final EmplacementModel emplacement;
  const DetailScreen({super.key, required this.emplacement});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFav = false;

  @override
  Widget build(BuildContext context) {
    final e = widget.emplacement;
    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            color: AppColors.primary,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              left: 16, right: 16, bottom: 18,
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.arrow_back_ios, size: 14, color: Colors.white70),
                  Text('Retour', style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
                ]),
              ),
              const SizedBox(height: 10),
              Text(e.nomFr, style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
              if (e.nomLocal != null)
                Text(e.nomLocal!, style: GoogleFonts.sora(fontSize: 12, color: Colors.white70)),
            ]),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image placeholder
                  Container(
                    width: double.infinity, height: 160,
                    color: _bgColor(e.typeNom),
                    child: Center(child: Text(e.typeIcone, style: const TextStyle(fontSize: 60))),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Tags
                        Row(children: [
                          _tag(e.typeNom, AppColors.primaryLight, AppColors.primary),
                          const SizedBox(width: 8),
                          _tag(e.ville, AppColors.goldLight, AppColors.gold),
                        ]),
                        const SizedBox(height: 14),
                        // Description
                        _sectionTitle('Description'),
                        const SizedBox(height: 6),
                        if (e.descriptionFr != null)
                          Text(e.descriptionFr!, style: GoogleFonts.sora(fontSize: 13, color: AppColors.muted, height: 1.7)),
                        if (e.conseils != null) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: AppColors.goldLight, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
                            child: Row(children: [
                              const Icon(Icons.lightbulb_outline, size: 16, color: AppColors.gold),
                              const SizedBox(width: 8),
                              Expanded(child: Text(e.conseils!, style: GoogleFonts.sora(fontSize: 11, color: AppColors.marketText, height: 1.5))),
                            ]),
                          ),
                        ],
                        const SizedBox(height: 16),
                        // Adresse
                        Row(children: [
                          const Icon(Icons.location_on_outlined, size: 16, color: AppColors.muted),
                          const SizedBox(width: 6),
                          Expanded(child: Text(e.adresse, style: GoogleFonts.sora(fontSize: 12, color: AppColors.muted))),
                        ]),
                        const SizedBox(height: 16),
                        // Transports
                        _sectionTitle('Accès & Transports'),
                        const SizedBox(height: 8),
                        ...e.transports.map((t) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: TransportCard(transport: t),
                        )),
                        const SizedBox(height: 8),
                        // Fournisseurs
                        _sectionTitle('Fournisseurs & Contacts'),
                        const SizedBox(height: 8),
                        ...e.fournisseurs.map((f) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: SupplierCard(supplier: f),
                        )),
                        const SizedBox(height: 16),
                        // Actions
                        Row(children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => setState(() => _isFav = !_isFav),
                              icon: Icon(_isFav ? Icons.favorite : Icons.favorite_border, size: 16),
                              label: Text(_isFav ? 'Sauvegardé' : 'Sauvegarder'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _isFav ? AppColors.success : AppColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(minimumSize: const Size(50, 50)),
                            child: const Icon(Icons.share_outlined, size: 18),
                          ),
                        ]),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t) => Text(t, style: GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.dark));

  Widget _tag(String label, Color bg, Color fg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
    child: Text(label, style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: fg)),
  );

  Color _bgColor(String type) {
    switch (type) {
      case 'Marché':     return AppColors.market;
      case 'Restaurant': return AppColors.restaurant;
      case 'Hôtel':      return AppColors.hotel;
      default:           return AppColors.supplier;
    }
  }
}
