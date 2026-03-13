// lib/models/models.dart
// Tous les modèles de données DIABA GUIDES

class UserModel {
  final String id;
  final String nom;
  final String email;
  final String? telephone;
  final String paysOrigine;
  final String? photoUrl;
  final String role; // user / contributor / admin
  final String languePreferee;
  final bool estActif;
  final bool estVerifie;
  final DateTime dateCreation;

  UserModel({
    required this.id,
    required this.nom,
    required this.email,
    this.telephone,
    required this.paysOrigine,
    this.photoUrl,
    this.role = 'user',
    this.languePreferee = 'fr',
    this.estActif = true,
    this.estVerifie = false,
    required this.dateCreation,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    id: map['id'] ?? '',
    nom: map['nom'] ?? '',
    email: map['email'] ?? '',
    telephone: map['telephone'],
    paysOrigine: map['pays_origine'] ?? '',
    photoUrl: map['photo_url'],
    role: map['role'] ?? 'user',
    languePreferee: map['langue_preferee'] ?? 'fr',
    estActif: map['est_actif'] ?? true,
    estVerifie: map['est_verifie'] ?? false,
    dateCreation: DateTime.tryParse(map['date_creation'] ?? '') ?? DateTime.now(),
  );

  Map<String, dynamic> toMap() => {
    'id': id, 'nom': nom, 'email': email,
    'telephone': telephone, 'pays_origine': paysOrigine,
    'photo_url': photoUrl, 'role': role,
    'langue_preferee': languePreferee, 'est_actif': estActif,
    'est_verifie': estVerifie, 'date_creation': dateCreation.toIso8601String(),
  };
}

class EmplacementModel {
  final String id;
  final String nomFr;
  final String? nomLocal;
  final String? descriptionFr;
  final String? conseils;
  final String adresse;
  final String ville;
  final String pays;
  final String typeNom;
  final String typeIcone;
  final double latitude;
  final double longitude;
  final List<String> photos;
  final List<TransportModel> transports;
  final List<FournisseurModel> fournisseurs;
  final int nbFavoris;
  final String statut;

  EmplacementModel({
    required this.id,
    required this.nomFr,
    this.nomLocal,
    this.descriptionFr,
    this.conseils,
    required this.adresse,
    required this.ville,
    required this.pays,
    required this.typeNom,
    required this.typeIcone,
    required this.latitude,
    required this.longitude,
    this.photos = const [],
    this.transports = const [],
    this.fournisseurs = const [],
    this.nbFavoris = 0,
    this.statut = 'approved',
  });

  factory EmplacementModel.fromMap(Map<String, dynamic> map) => EmplacementModel(
    id: map['id'] ?? '',
    nomFr: map['nom_fr'] ?? '',
    nomLocal: map['nom_local'],
    descriptionFr: map['description_fr'],
    conseils: map['conseils'],
    adresse: map['adresse'] ?? '',
    ville: map['ville'] ?? '',
    pays: map['pays'] ?? '',
    typeNom: map['type_nom'] ?? '',
    typeIcone: map['type_icone'] ?? '📍',
    latitude: (map['latitude'] ?? 0).toDouble(),
    longitude: (map['longitude'] ?? 0).toDouble(),
    photos: List<String>.from(map['photos'] ?? []),
    transports: (map['transports'] as List?)
        ?.map((t) => TransportModel.fromMap(t))
        .toList() ?? [],
    fournisseurs: (map['fournisseurs'] as List?)
        ?.map((f) => FournisseurModel.fromMap(f))
        .toList() ?? [],
    nbFavoris: map['nb_favoris'] ?? 0,
    statut: map['statut'] ?? 'approved',
  );
}

class TransportModel {
  final String type; // metro / bus
  final String ligne;
  final String nomStation;
  final String? sortie;
  final int? distanceMetres;
  final String? instructions;

  TransportModel({
    required this.type,
    required this.ligne,
    required this.nomStation,
    this.sortie,
    this.distanceMetres,
    this.instructions,
  });

  factory TransportModel.fromMap(Map<String, dynamic> map) => TransportModel(
    type: map['type'] ?? 'metro',
    ligne: map['ligne'] ?? '',
    nomStation: map['nom_station'] ?? '',
    sortie: map['sortie'],
    distanceMetres: map['distance_metres'],
    instructions: map['instructions'],
  );
}

class FournisseurModel {
  final String id;
  final String nom;
  final String? photoUrl;
  final String? telephone;
  final String? wechatId;
  final String? whatsapp;
  final String typeContact;
  final String? typeProduit;
  final String? description;
  final String? languesParlees;
  final bool estVerifie;

  FournisseurModel({
    required this.id,
    required this.nom,
    this.photoUrl,
    this.telephone,
    this.wechatId,
    this.whatsapp,
    this.typeContact = 'fournisseur',
    this.typeProduit,
    this.description,
    this.languesParlees,
    this.estVerifie = false,
  });

  factory FournisseurModel.fromMap(Map<String, dynamic> map) => FournisseurModel(
    id: map['id'] ?? '',
    nom: map['nom'] ?? '',
    photoUrl: map['photo_url'],
    telephone: map['telephone'],
    wechatId: map['wechat_id'],
    whatsapp: map['whatsapp'],
    typeContact: map['type_contact'] ?? 'fournisseur',
    typeProduit: map['type_produit'],
    description: map['description'],
    languesParlees: map['langues_parlees'],
    estVerifie: map['est_verifie'] ?? false,
  );

  String get initiales {
    final parts = nom.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return nom.substring(0, 2).toUpperCase();
  }
}

class VilleModel {
  final int id;
  final String nomFr;
  final String? nomLocal;
  final String paysCode;
  final String? emojiFlagPays;
  final double latitude;
  final double longitude;

  VilleModel({
    required this.id,
    required this.nomFr,
    this.nomLocal,
    required this.paysCode,
    this.emojiFlagPays,
    required this.latitude,
    required this.longitude,
  });
}

// Données de démonstration
class DemoData {
  static final List<VilleModel> villes = [
    VilleModel(id: 1, nomFr: 'Guangzhou', nomLocal: '广州', paysCode: 'CN', emojiFlagPays: '🇨🇳', latitude: 23.1291, longitude: 113.2644),
    VilleModel(id: 2, nomFr: 'Yiwu',      nomLocal: '义乌', paysCode: 'CN', emojiFlagPays: '🇨🇳', latitude: 29.3061, longitude: 120.0750),
    VilleModel(id: 3, nomFr: 'Shenzhen',  nomLocal: '深圳', paysCode: 'CN', emojiFlagPays: '🇨🇳', latitude: 22.5431, longitude: 114.0579),
    VilleModel(id: 4, nomFr: 'Shanghai',  nomLocal: '上海', paysCode: 'CN', emojiFlagPays: '🇨🇳', latitude: 31.2304, longitude: 121.4737),
    VilleModel(id: 5, nomFr: 'Beijing',   nomLocal: '北京', paysCode: 'CN', emojiFlagPays: '🇨🇳', latitude: 39.9042, longitude: 116.4074),
  ];

  static final List<EmplacementModel> emplacements = [
    EmplacementModel(
      id: '1', nomFr: 'Marché de Xiguan', nomLocal: '西关商贸区',
      descriptionFr: 'Le plus grand marché de gros de Guangzhou pour les produits africains. Vêtements, chaussures, accessoires à prix grossiste direct usine.',
      conseils: 'Venez tôt le matin pour les meilleures offres. Apportez des yuans en espèces.',
      adresse: 'Xiguan, Liwan District, Guangzhou',
      ville: 'Guangzhou', pays: 'Chine',
      typeNom: 'Marché', typeIcone: '🏪',
      latitude: 23.1256, longitude: 113.2480, nbFavoris: 142,
      photos: ['https://picsum.photos/400/200?random=1'],
      transports: [
        TransportModel(type: 'metro', ligne: 'Ligne 1', nomStation: 'Changshou Lu', sortie: 'C', distanceMetres: 300, instructions: 'Sortie C, marchez 5 min vers le nord'),
        TransportModel(type: 'bus', ligne: 'Bus 204', nomStation: 'Xiguan Dadao', distanceMetres: 150, instructions: 'Arrêt Xiguan Dadao, direction Centre Ville'),
      ],
      fournisseurs: [
        FournisseurModel(id: 'f1', nom: 'Li Chen', telephone: '+86 139 0000 0001', wechatId: 'li-chen-gz', typeProduit: 'Chaussures en cuir', languesParlees: 'FR, ZH', estVerifie: true),
        FournisseurModel(id: 'f2', nom: 'Wang Fang', telephone: '+86 138 0000 0002', wechatId: 'wangfang-fashion', typeProduit: 'Vêtements femme', languesParlees: 'EN, ZH'),
      ],
    ),
    EmplacementModel(
      id: '2', nomFr: 'Centre Électronique Huaqiangbei', nomLocal: '华强北电子市场',
      descriptionFr: 'La plus grande place mondiale pour l\'électronique. Téléphones, composants, accessoires high-tech.',
      conseils: 'Négociez toujours le prix. Les prix baissent si vous achetez en gros.',
      adresse: 'Huaqiangbei, Futian District, Shenzhen',
      ville: 'Shenzhen', pays: 'Chine',
      typeNom: 'Marché', typeIcone: '📱',
      latitude: 22.5490, longitude: 114.0854, nbFavoris: 98,
      photos: ['https://picsum.photos/400/200?random=2'],
      transports: [
        TransportModel(type: 'metro', ligne: 'Ligne 1', nomStation: 'Huaqiangbei', sortie: 'A', distanceMetres: 0, instructions: 'Sortie A, direct au marché'),
      ],
      fournisseurs: [
        FournisseurModel(id: 'f3', nom: 'Zhang Wei', wechatId: 'zhangwei-hqb', typeProduit: 'Accessoires téléphones', languesParlees: 'EN, ZH', estVerifie: true),
      ],
    ),
    EmplacementModel(
      id: '3', nomFr: 'Restaurant Chez Mamadou', nomLocal: '非洲餐厅',
      descriptionFr: 'Cuisine africaine authentique au cœur de Guangzhou. Thiéboudienne, yassa poulet, attiéké. Lieu de rencontre des commerçants.',
      conseils: 'Ouvert de 11h à 22h. Réservation conseillée le week-end. WiFi gratuit.',
      adresse: '12 Renmin Lu, Yuexiu District, Guangzhou',
      ville: 'Guangzhou', pays: 'Chine',
      typeNom: 'Restaurant', typeIcone: '🍽️',
      latitude: 23.1302, longitude: 113.2592, nbFavoris: 67,
      photos: ['https://picsum.photos/400/200?random=3'],
      transports: [
        TransportModel(type: 'metro', ligne: 'Ligne 6', nomStation: 'Cultural Park', sortie: 'B', distanceMetres: 500, instructions: 'Sortie B, 8 min à pied vers le sud'),
      ],
      fournisseurs: [
        FournisseurModel(id: 'f4', nom: 'Mamadou Diallo', telephone: '+86 137 0000 0004', wechatId: 'mamadou-gz', typeProduit: 'Restauration africaine', languesParlees: 'FR, WOL, ZH', estVerifie: true),
      ],
    ),
    EmplacementModel(
      id: '4', nomFr: 'Fortune Hotel Guangzhou', nomLocal: '幸运酒店广州',
      descriptionFr: 'Hôtel confortable prisé des commerçants africains. Personnel francophone. Service de traduction, salle de réunion, navette aéroport.',
      conseils: 'Demandez la chambre côté jardin. Petit déjeuner inclus jusqu\'à 10h.',
      adresse: '88 Jiangnan Dadao, Haizhu District, Guangzhou',
      ville: 'Guangzhou', pays: 'Chine',
      typeNom: 'Hôtel', typeIcone: '🏨',
      latitude: 23.0950, longitude: 113.2710, nbFavoris: 54,
      photos: ['https://picsum.photos/400/200?random=4'],
      transports: [
        TransportModel(type: 'metro', ligne: 'Ligne 2', nomStation: 'Jiangnan Xi', sortie: 'D', distanceMetres: 400, instructions: 'Sortie D, 5 min à pied'),
      ],
      fournisseurs: [
        FournisseurModel(id: 'f5', nom: 'Aminata Koné', telephone: '+86 136 0000 0005', wechatId: 'aminata-guide', typeProduit: 'Guide & Traductrice FR/ZH', languesParlees: 'FR, EN, ZH', estVerifie: true),
      ],
    ),
  ];
}
