import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modele/endroit.dart';

// Contrôleur : il garde la liste des endroits et la modifie
class EndroitsNotifier extends Notifier<List<Endroit>> {
  // build() donne l'état de départ : une liste vide
  @override
  List<Endroit> build() => [];

  // Ajoute le nouvel endroit au début de la liste
  void ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );

    // on crée une nouvelle liste, sinon Riverpod ne voit pas le changement
    state = [nouvelEndroit, ...state];
  }

  // Garde tous les endroits sauf celui qui a cet id
  void supprimerEndroit(String id) {
    state = state.where((endroit) => endroit.id != id).toList();
  }
}

// Le provider que les écrans utilisent pour lire la liste
final endroitsProvider = NotifierProvider<EndroitsNotifier, List<Endroit>>(
  EndroitsNotifier.new,
);
