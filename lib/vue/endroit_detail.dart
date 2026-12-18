import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../modele/endroit.dart';

// Page de détails d'un endroit
class EndroitDetail extends StatelessWidget {
  const EndroitDetail({super.key, required this.endroit});

  final Endroit endroit;

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final textes = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(endroit.nom)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // la photo sur toute la largeur
          Hero(
            tag: endroit.id,
            child: Image.file(endroit.image, height: 250, fit: BoxFit.cover),
          ),

          // le nom, puis l'adresse si on l'a
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  endroit.nom,
                  style: textes.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (endroit.adresse != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: couleurs.primary),
                      const SizedBox(width: 8),
                      // Expanded : une longue adresse passe à la ligne
                      Expanded(
                        child: Text(endroit.adresse!, style: textes.bodyLarge),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // la carte, seulement si l'endroit a une localisation
          if (endroit.aLocalisation)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: LatLng(endroit.latitude!, endroit.longitude!),
                      zoom: 14,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId('endroit'),
                        position: LatLng(
                          endroit.latitude!,
                          endroit.longitude!,
                        ),
                        infoWindow: InfoWindow(title: endroit.nom),
                      ),
                    },
                    zoomControlsEnabled: true,
                    myLocationButtonEnabled: false,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
