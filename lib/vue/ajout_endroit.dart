import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/endroits_provider.dart';
import '../widgets/image_prise.dart';
import '../widgets/localisation_prise.dart';

// Formulaire d'ajout d'un endroit
// ConsumerStatefulWidget : un état local et l'accès aux providers
class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _imageSelectionnee;
  double? _latitude;
  double? _longitude;
  String? _adresse;

  @override
  void dispose() {
    // on libère le controller quand la page se ferme
    _nomController.dispose();
    super.dispose();
  }

  // appelée par ImagePrise
  void _surPhotoSelectionnee(File image) {
    setState(() => _imageSelectionnee = image);
  }

  // appelée par LocalisationPrise
  void _surLocalisationSelectionnee(double lat, double lng, String adresse) {
    setState(() {
      _latitude = lat;
      _longitude = lng;
      _adresse = adresse;
    });
  }

  void _afficherMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _enregistrerEndroit() {
    final nom = _nomController.text.trim();

    // le nom et la photo sont obligatoires
    if (nom.isEmpty) {
      _afficherMessage('Veuillez saisir un nom.');
      return;
    }
    if (_imageSelectionnee == null) {
      _afficherMessage('Veuillez prendre une photo.');
      return;
    }

    // on demande au provider d'ajouter l'endroit
    ref.read(endroitsProvider.notifier).ajouterEndroit(
          nom: nom,
          image: _imageSelectionnee!,
          latitude: _latitude,
          longitude: _longitude,
          adresse: _adresse,
        );

    Navigator.of(context).pop();
  }

  // Une partie du formulaire : une carte blanche avec un titre et une icône
  Widget _section(IconData icone, String titre, Widget contenu) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icone, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(titre, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            contenu,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajout d'un nouvel endroit")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nomController,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: "Nom de l'endroit",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            _section(
              Icons.photo_camera_outlined,
              'Photo',
              ImagePrise(onPhotoSelectionnee: _surPhotoSelectionnee),
            ),
            _section(
              Icons.map_outlined,
              'Localisation',
              LocalisationPrise(
                onLocalisationSelectionnee: _surLocalisationSelectionnee,
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _enregistrerEndroit,
              icon: const Icon(Icons.save),
              label: const Text("Enregistrer l'endroit"),
            ),
          ],
        ),
      ),
    );
  }
}
