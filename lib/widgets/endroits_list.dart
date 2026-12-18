import 'package:flutter/material.dart';

import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

// Affiche la liste des endroits (elle ne garde aucun état)
class EndroitsList extends StatelessWidget {
  const EndroitsList({super.key, required this.endroits});

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final textes = Theme.of(context).textTheme;

    // liste vide : un message au milieu de l'écran
    if (endroits.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: couleurs.primaryContainer,
              child: Icon(
                Icons.location_on_outlined,
                size: 48,
                color: couleurs.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Aucun endroit favori pour le moment.',
              style: textes.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Appuyez sur + pour en ajouter un.',
              style: textes.bodyMedium?.copyWith(
                color: couleurs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    // sinon une carte par endroit
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];

        return Card(
          color: Colors.white,
          elevation: 1,
          margin: const EdgeInsets.only(bottom: 12),
          clipBehavior: Clip.antiAlias, // l'effet au clic reste dans la carte
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            // Hero : la photo glisse vers la page de détails
            leading: Hero(
              tag: endroit.id,
              child: CircleAvatar(
                radius: 28,
                backgroundImage: FileImage(endroit.image),
              ),
            ),
            title: Text(
              endroit.nom,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            // l'adresse est affichée seulement si on l'a
            subtitle: endroit.adresse != null
                ? Text(
                    endroit.adresse!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  )
                : null,
            trailing: Icon(Icons.chevron_right, color: couleurs.primary),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => EndroitDetail(endroit: endroit),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
