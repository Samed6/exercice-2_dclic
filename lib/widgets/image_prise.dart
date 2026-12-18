import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// Widget qui ouvre la caméra et montre la photo prise
class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key, required this.onPhotoSelectionnee});

  // fonction appelée quand une photo est prise, pour prévenir le parent
  final void Function(File image) onPhotoSelectionnee;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  // null tant qu'aucune photo n'a été prise
  File? _photoSelectionnee;

  Future<void> _prendrePhoto() async {
    final photoPrise = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 600, // on réduit la taille de l'image
    );

    // l'utilisateur a annulé
    if (photoPrise == null) return;

    final fichier = File(photoPrise.path);

    setState(() {
      _photoSelectionnee = fichier;
    });
    widget.onPhotoSelectionnee(fichier);
  }

  @override
  Widget build(BuildContext context) {
    // pas encore de photo : un bouton dans un cadre
    if (_photoSelectionnee == null) {
      return Container(
        height: 140,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        child: Center(
          child: TextButton.icon(
            onPressed: _prendrePhoto,
            icon: const Icon(Icons.camera_alt),
            label: const Text('Prendre une photo'),
          ),
        ),
      );
    }

    // photo prise : on l'affiche, un appui permet d'en reprendre une
    return GestureDetector(
      onTap: _prendrePhoto,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.file(
          _photoSelectionnee!,
          width: double.infinity,
          height: 200,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
