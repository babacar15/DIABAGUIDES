import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

// ===== CHAMP DE FORMULAIRE =====
class DGField extends StatelessWidget {
  final String label, hint;
  final TextEditingController controller;
  final bool obscure;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  const DGField({
    super.key, required this.label, required this.hint, required this.controller,
    this.obscure = false, this.suffixIcon, this.keyboardType, this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.muted, letterSpacing: 0.5)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          onChanged: onChanged,
          decoration: InputDecoration(hintText: hint, suffixIcon: suffixIcon),
        ),
      ],
    );
  }
}

// ===== BOUTON PRINCIPAL =====
class DGButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color? color;

  const DGButton({super.key, required this.label, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(backgroundColor: color ?? AppColors.primary),
        child: Text(label),
      ),
    );
  }
}

// ===== CARTE D'EMPLACEMENT =====
class PlaceCard extends StatelessWidget {
  final EmplacementModel place;
  final VoidCallback onTap;

  const PlaceCard({super.key, required this.place, required this.onTap});

  Color get _bgColor {
    switch (place.typeNom) {
      case 'Marché':     return AppColors.market;
      case 'Restaurant': return AppColors.restaurant;
      case 'Hôtel':      return AppColors.hotel;
      default:           return AppColors.supplier;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image / emoji placeholder
            Stack(
              children: [
                Container(
                  width: double.infinity, height: 100,
                  color: _bgColor,
                  child: Center(child: Text(place.typeIcone, style: const TextStyle(fontSize: 38))),
                ),
                Positioned(
                  top: 8, right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(place.ville, style: GoogleFonts.sora(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(place.nomFr, style: GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.dark)),
                  if (place.nomLocal != null)
                    Text(place.nomLocal!, style: GoogleFonts.sora(fontSize: 11, color: AppColors.muted)),
                  const SizedBox(height: 8),
                  Row(children: [
                    _TypeTag(label: place.typeNom, type: place.typeNom),
                    const SizedBox(width: 8),
                    if (place.transports.isNotEmpty) ...[
                      Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary)),
                      const SizedBox(width: 4),
                      Text(place.transports.first.ligne, style: GoogleFonts.sora(fontSize: 10, color: AppColors.muted)),
                    ],
                    const Spacer(),
                    Row(children: [
                      const Icon(Icons.favorite, size: 12, color: AppColors.error),
                      const SizedBox(width: 3),
                      Text('${place.nbFavoris}', style: GoogleFonts.sora(fontSize: 10, color: AppColors.muted)),
                    ]),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeTag extends StatelessWidget {
  final String label, type;
  const _TypeTag({required this.label, required this.type});

  @override
  Widget build(BuildContext context) {
    Color bg, fg;
    switch (type) {
      case 'Marché':     bg = AppColors.market;     fg = AppColors.marketText;     break;
      case 'Restaurant': bg = AppColors.restaurant; fg = AppColors.restaurantText; break;
      case 'Hôtel':      bg = AppColors.hotel;      fg = AppColors.hotelText;      break;
      default:           bg = AppColors.supplier;   fg = AppColors.supplierText;   break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: GoogleFonts.sora(fontSize: 10, fontWeight: FontWeight.w600, color: fg)),
    );
  }
}

// ===== CARTE FOURNISSEUR =====
class SupplierCard extends StatelessWidget {
  final FournisseurModel supplier;
  const SupplierCard({super.key, required this.supplier});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 42, height: 42,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.goldLight),
            child: Center(
              child: Text(supplier.initiales, style: GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.marketText)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(supplier.nom, style: GoogleFonts.sora(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.dark)),
                  if (supplier.estVerifie) ...[
                    const SizedBox(width: 4),
                    const Icon(Icons.verified, size: 14, color: AppColors.primary),
                  ],
                ]),
                if (supplier.typeProduit != null)
                  Text(supplier.typeProduit!, style: GoogleFonts.sora(fontSize: 11, color: AppColors.muted)),
                if (supplier.languesParlees != null)
                  Text(supplier.languesParlees!, style: GoogleFonts.sora(fontSize: 10, color: AppColors.subtle)),
                const SizedBox(height: 7),
                Row(children: [
                  if (supplier.wechatId != null) _ContactChip(label: 'WeChat', color: AppColors.successLight, textColor: AppColors.success),
                  if (supplier.telephone != null) ...[
                    const SizedBox(width: 6),
                    _ContactChip(label: 'Appeler', color: AppColors.primaryLight, textColor: AppColors.primary),
                  ],
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactChip extends StatelessWidget {
  final String label;
  final Color color, textColor;
  const _ContactChip({required this.label, required this.color, required this.textColor});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: GoogleFonts.sora(fontSize: 10, fontWeight: FontWeight.w600, color: textColor)),
    );
  }
}

// ===== CARTE TRANSPORT =====
class TransportCard extends StatelessWidget {
  final TransportModel transport;
  const TransportCard({super.key, required this.transport});

  @override
  Widget build(BuildContext context) {
    final isMetro = transport.type == 'metro';
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isMetro ? AppColors.primary : AppColors.primaryDark,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(isMetro ? 'MÉTRO' : 'BUS', style: GoogleFonts.sora(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.5)),
            ),
            const SizedBox(width: 8),
            Text(transport.ligne, style: GoogleFonts.sora(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.dark)),
            if (transport.sortie != null) ...[
              const SizedBox(width: 8),
              Text('Sortie ${transport.sortie}', style: GoogleFonts.sora(fontSize: 11, color: AppColors.muted)),
            ],
          ]),
          if (transport.instructions != null) ...[
            const SizedBox(height: 5),
            Text(transport.instructions!, style: GoogleFonts.sora(fontSize: 11, color: AppColors.muted, height: 1.5)),
          ],
          if (transport.distanceMetres != null && transport.distanceMetres! > 0) ...[
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.directions_walk, size: 12, color: AppColors.subtle),
              const SizedBox(width: 3),
              Text('${transport.distanceMetres} m à pied', style: GoogleFonts.sora(fontSize: 10, color: AppColors.subtle)),
            ]),
          ],
        ],
      ),
    );
  }
}
