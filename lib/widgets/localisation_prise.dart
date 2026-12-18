import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

// Widget qui trouve la position GPS et l'affiche sur une petite carte
class LocalisationPrise extends StatefulWidget {
  const LocalisationPrise({super.key, required this.onLocalisationSelectionnee});

  // fonction appelée quand la position est trouvée
  final void Function(double lat, double lng, String adresse)
      onLocalisationSelectionnee;

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;
  bool _chargement = false; // vrai pendant la recherche du GPS

  void _afficherMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Transforme les coordonnées en adresse lisible
  Future<String> _trouverAdresse(double lat, double lng) async {
    try {
      final lieux = await Geocoding().placemarkFromCoordinates(lat, lng);
      if (lieux.isNotEmpty) {
        final lieu = lieux.first;
        // on garde seulement les parties qui existent
        final parties = [lieu.street, lieu.locality, lieu.country]
            .where((partie) => partie != null && partie.isNotEmpty);
        if (parties.isNotEmpty) return parties.join(', ');
      }
    } catch (_) {
      // pas d'adresse trouvée : on affichera les coordonnées
    }
    return '${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}';
  }

  Future<void> _obtenirLocalisation() async {
    setState(() => _chargement = true);

    try {
      // le GPS du téléphone doit être allumé
      final gpsActif = await Geolocator.isLocationServiceEnabled();
      if (!gpsActif) {
        _afficherMessage('Activez le GPS du téléphone.');
        return;
      }

      // on vérifie la permission, et on la demande si besoin
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _afficherMessage('Permission de localisation refusée.');
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 30),
        ),
      );

      final adresse = await _trouverAdresse(
        position.latitude,
        position.longitude,
      );

      // la page a pu être fermée pendant l'attente
      if (!mounted) return;

      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _adresse = adresse;
      });

      // on prévient le formulaire
      widget.onLocalisationSelectionnee(
        position.latitude,
        position.longitude,
        adresse,
      );
    } catch (_) {
      if (mounted) _afficherMessage('Position introuvable, réessayez.');
    } finally {
      if (mounted) setState(() => _chargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // recherche en cours
    if (_chargement) {
      return const Center(child: CircularProgressIndicator());
    }

    // position trouvée : mini-carte avec un marqueur, puis l'adresse
    if (_latitude != null && _longitude != null) {
      final position = LatLng(_latitude!, _longitude!);

      return Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12), // coins arrondis
            child: SizedBox(
              height: 160,
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: position,
                  zoom: 14,
                ),
                markers: {
                  Marker(
                    markerId: const MarkerId('endroit'),
                    position: position,
                  ),
                },
                zoomControlsEnabled: false,
                myLocationButtonEnabled: false,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _adresse ?? '',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      );
    }

    // pas encore de position : un bouton
    return TextButton.icon(
      onPressed: _obtenirLocalisation,
      icon: const Icon(Icons.location_on),
      label: const Text('Obtenir ma localisation'),
    );
  }
}
