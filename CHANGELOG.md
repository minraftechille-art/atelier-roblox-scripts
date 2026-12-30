# Journal du projet

Toutes les étapes importantes du jeu, de la plus récente à la plus ancienne.

## 2026-12-30
- **Kit de ville médiévale** (Blender) sur la map collaborative : 19 pièces à assembler sur une grille de 32 studs (remparts, tours, porte, rues, maisons, forge, taverne, église, fontaine, marché) dans `Workspace.KitVille`, plus un exemple de quartier fortifié 6 x 6 dans `Workspace.QuartierExemple`. Pour assembler : déplacement 16 studs, rotation 90°.

## 2026-12-21
- **Animations des titans** : respiration, marche, attaque, écrasement, « attraper et manger », cri et regard ([script](scripts/gameplay/animations-titans.lua)).
- **Camp d'entraînement** (style SNK) créé dans Blender et importé sur la map collaborative (`Workspace.Camp_SNK`, 214 pièces) : palissade, porte, 3 tours de guet, 2 dortoirs, réfectoire, écurie, 5 portiques d'équilibre, 4 faux titans, zone de combat. Le script Blender est gardé sur le PC du projet (dossier Camp_SNK).

## 2026-11-26
- Liste des tenues des personnages (lenin, blanche, erren, miquassa) avec les IDs de la boutique : [docs/PERSONNAGES.md](docs/PERSONNAGES.md).
- Deux commandes Studio pour habiller les personnages : [ajouter un accessoire](scripts/outils/ajouter-accessoire.lua) (cheveux, chapeau, ceinture…) sur le Rig sélectionné, et [enlever les accessoires de la tête](scripts/outils/enlever-accessoires-tete.lua).

## 2026-11-17
- Réorganisation du dépôt : page d'accueil « Par où commencer ? », sommaire [docs/](docs/README.md), carte du monde [docs/MONDE.md](docs/MONDE.md), index des [scripts](scripts/README.md), dossiers `interface/` et `systemes/` prêts.
- Nouveaux formulaires d'issues : **bug** et **idée**. Étiquettes par membre : `claude`, `lucas`, `joris`.
- Organisation de l'équipe (Claude, Lucas, Joris) : [docs/EQUIPE.md](docs/EQUIPE.md) + feuille de route interactive modifiable par toute l'équipe.

## 2026-11-16
- Mise en place du système de **demandes via les issues GitHub** (voir [docs/DEMANDES.md](docs/DEMANDES.md)).
- Réorganisation du dépôt : les scripts sont aussi disponibles en fichiers `.lua` dans [`scripts/`](scripts/).

## 2026-11-13
- **Anti-lag** : les maisons et les arbres sont fusionnés par groupe de matériaux. L'île passe de 25 451 à 8 768 pièces.
- **Île géante v3** : cité fortifiée 2,4 fois plus grande (mur de 700 studs de rayon et 160 de haut, 4 portes, 8 avenues, 842 maisons), pas de plage, bords en falaise.
- **Île géante v2** : cité fortifiée dans le style SNK (maisons à colombages, église avec clocher), forêt d'arbres géants, champs, fermes, volcan. Pas d'eau ni d'herbe 3D.
- **Île géante v1** : plage, forêt, lac, village, volcan, port et îlot du phare. Remplacée depuis.
- Création de la bibliothèque de scripts, lue par l'app Canva « Atelier Roblox ».
