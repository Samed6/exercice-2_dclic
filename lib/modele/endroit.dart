import 'dart:io';

import 'package:uuid/uuid.dart';

// Un seul générateur d'identifiants pour toute l'application
const uuid = Uuid();

// Modèle : un endroit favori
class Endroit {
  // L'id est créé tout seul avec uuid.v4(), on ne le passe pas au constructeur
  Endroit({
    required this.nom,
    required this.image,
    this.latitude,
    this.longitude,
    this.adresse,
  }) : id = uuid.v4();

  final String id;
  final String nom;
  final File image; // la photo prise avec la caméra
  final double? latitude; // la localisation est facultative
  final double? longitude;
  final String? adresse;

  // vrai si on connaît la latitude et la longitude
  bool get aLocalisation => latitude != null && longitude != null;
}
