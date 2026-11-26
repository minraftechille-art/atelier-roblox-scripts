# 🧍 Personnages (Rigs)

Liste de ce que porte chaque personnage du jeu, avec les IDs pour pouvoir les remettre.
Ces objets sont des créations d'autres joueurs de la boutique Roblox : on garde seulement leurs IDs et leurs liens, pas les fichiers.

Relevé dans Studio (place « projet final SNK ») le 2026-11-26.

## Tenue commune aux 4 personnages

| Objet | Nom | ID à coller | Où le coller | Créateur |
|---|---|---|---|---|
| Chemise | aot uniform scout eren mikasa odm marley levi snk | [`108648092210915`](https://www.roblox.com/library/108648092210915) | `Shirt` → **ShirtTemplate** | Oberlin's Central |
| Pantalon | cosplay Mikasa SNK | [`8668872053`](https://www.roblox.com/library/8668872053) | `Pants` → **PantsTemplate** | juanIthori |
| Visage | visage réfléchi | [`981618411`](https://www.roblox.com/library/981618411) | `Head > face` → **Texture** | ObliviousHD |
| Équipement ODM (taille) | Équipement d'attaque ODM sur les titans | [`93456479639648`](https://www.roblox.com/catalog/93456479639648) | commande [ajouter un accessoire](../scripts/outils/ajouter-accessoire.lua) | UGC DEITY |

Les IDs de la chemise, du pantalon et du visage sont ceux des **images** : ils se collent tels quels dans la propriété indiquée.

## Coiffure de chaque personnage

| Personnage | Cheveux | ID boutique | Créateur |
|---|---|---|---|
| **lenin** | Cheveux désordonnés | [`110306212461071`](https://www.roblox.com/catalog/110306212461071) | sаcred |
| **blanche** | White Girl Hair | inconnu (texture `107041413747484`) | Auraor16 |
| **erren** | Hal Jordan / Lanterne verte | [`107434410860552`](https://www.roblox.com/catalog/107434410860552) | VISCERA. |
| **miquassa** | femmes cheveux noirs | [`94681209431193`](https://www.roblox.com/catalog/94681209431193) | MODA UGC |

Pour remettre une coiffure : sélectionne le personnage et utilise la commande [ajouter un accessoire](../scripts/outils/ajouter-accessoire.lua) avec l'ID boutique. Pour enlever les cheveux : [enlever les accessoires de la tête](../scripts/outils/enlever-accessoires-tete.lua).

## Têtes

Les 4 personnages ont une **tête Roblox classique** (et non une tête dynamique), pour que le visage 2D s'affiche.
