# Endroits favoris (Activité 2)

Application Flutter pour garder ses endroits préférés : un nom, une photo
prise avec la caméra et la position GPS affichée sur une carte Google Maps.

Packages : `flutter_riverpod`, `uuid`, `image_picker`, `google_maps_flutter`,
`geolocator`, `geocoding`.

## Répartition des rôles (MVC)

| Rôle | Dossier | Contenu |
|---|---|---|
| Modèle | `lib/modele` | `Endroit` : les données d'un endroit |
| Contrôleur | `lib/providers` | `EndroitsNotifier` et `endroitsProvider` : la liste et ses modifications |
| Vue | `lib/vue`, `lib/widgets` | les écrans et les widgets d'affichage |

```
lib/
  main.dart
  modele/endroit.dart
  providers/endroits_provider.dart
  vue/
    endroits_interface.dart   écran principal
    ajout_endroit.dart        formulaire d'ajout
    endroit_detail.dart       détails d'un endroit
  widgets/
    endroits_list.dart        la liste
    image_prise.dart          prise de photo
    localisation_prise.dart   GPS et mini-carte
```

Quand on enregistre un endroit : `AjoutEndroit` appelle
`ajouterEndroit()` du provider, la liste change, et `EndroitsInterface`
se reconstruit toute seule grâce à `ref.watch`.

## Configurer la clé Google Maps

1. Sur console.cloud.google.com, créer un projet.
2. Dans APIs & Services, Library, activer **Maps SDK for Android**.
3. Dans Credentials, créer une clé API.
4. Dans `android/app/src/main/AndroidManifest.xml`, remplacer
   `VOTRE_CLE_API_ICI` par la clé.

Sans clé valide, la carte reste grise. Ne publiez pas votre clé sur GitHub.

## Lancer l'application

Utiliser un vrai téléphone Android (caméra et GPS), ou un émulateur avec une
position simulée (Extended Controls, Location).

```
flutter pub get
flutter clean
flutter run
```

## Tester

```
flutter test
```

Les tests vérifient le modèle, le provider et l'écran d'accueil. À la main :

1. Appuyer sur +, saisir un nom, prendre une photo, obtenir la localisation.
2. Enregistrer : l'endroit apparaît dans la liste.
3. Appuyer sur l'endroit : la photo, l'adresse et la carte s'affichent.
4. Enregistrer sans nom ou sans photo : un message d'erreur apparaît.
