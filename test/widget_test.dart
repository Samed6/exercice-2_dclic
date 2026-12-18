import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:activite2/main.dart';
import 'package:activite2/modele/endroit.dart';
import 'package:activite2/providers/endroits_provider.dart';

void main() {
  test('un endroit a un id unique et sait s\'il a une localisation', () {
    final sans = Endroit(nom: 'Parc', image: File('photo.jpg'));
    final avec = Endroit(
      nom: 'Maison',
      image: File('photo.jpg'),
      latitude: 48.85,
      longitude: 2.35,
    );

    expect(sans.id, isNot(avec.id));
    expect(sans.aLocalisation, false);
    expect(avec.aLocalisation, true);
  });

  test('le provider ajoute en tête de liste et supprime par id', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(endroitsProvider.notifier);

    expect(container.read(endroitsProvider), isEmpty);

    notifier.ajouterEndroit(nom: 'Premier', image: File('a.jpg'));
    notifier.ajouterEndroit(nom: 'Second', image: File('b.jpg'));

    final liste = container.read(endroitsProvider);
    expect(liste.length, 2);
    expect(liste.first.nom, 'Second');

    notifier.supprimerEndroit(liste.first.id);
    expect(container.read(endroitsProvider).single.nom, 'Premier');
  });

  testWidgets('accueil vide puis formulaire d\'ajout', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MonApplication()));

    expect(find.text('Mes endroits préférés'), findsOneWidget);
    expect(find.text('Aucun endroit favori pour le moment.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text("Ajout d'un nouvel endroit"), findsOneWidget);

    // sans nom, l'enregistrement est refusé
    // on fait défiler jusqu'au bouton avant d'appuyer
    await tester.ensureVisible(find.text("Enregistrer l'endroit"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Enregistrer l'endroit"));
    await tester.pump();
    expect(find.text('Veuillez saisir un nom.'), findsOneWidget);
  });
}
