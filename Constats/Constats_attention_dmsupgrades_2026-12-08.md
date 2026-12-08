# Constats du 08/12/2026 : DMS Upgrades, textes périmés (lot 3)

Suite de [`Constats_attention_2026-12-08.md`](Constats_attention_2026-12-08.md), lot 3.

Mod : `ntm.deadmanswitch.upgrades` (DMS Upgrades, famille Aoba). Il compte 90 entrées, dont 60 marquées `ATTENTION`. Ces entrées sont réparties en deux fichiers au contenu identique : les objets (`ThingDef`) et les états de santé qu'ils ajoutent (`HediffDef`).

## Ce qui a changé

Le mod est écrit en chinois et fournit son anglais à part ; notre français avait été fait sur le chinois. J'ai relu tout l'anglais actuel. Le sens est le même pour la plupart des textes, avec trois écarts :

1. **L'unité visée.** L'anglais parle d'*automatroid* (5 fois), de *mechanical body*, *robot*, *mecha* et *machine*. La description du mod dit « More modifications for DMS automatroids ». Notre français dit « mécha » partout (40 fois).
2. **Deux améliorations décrites autrement** : le viseur et le chargeur automatique (voir plus bas).
3. **Petites nuances** : « fortement » n'est plus dans l'anglais de l'extension de charge renforcée, et les batteries compensent les « autres » améliorations.

## A. Terme à décider : « mécha » → « automatroïde »

Le glossaire (ligne *mech (série Aoba)*) donne :

- « mécha » pour les robots de guerre de DMS ;
- « automatroïde » pour *automatroid*.

DMS Core, en 1.7, emploie *automatroid* 128 fois, et nous le traduisons « automatroïde ». Ce mod vise explicitement les automatroïdes de DMS.

Proposition : **« automatroïde » dans tout le mod**, y compris là où l'anglais dit *mechanical body*, *robot* ou *machine*. Ces mots génériques désignent la même unité ; les garder tels quels ferait trois noms pour une seule chose. Les « mécaniciens » (les colons qui entretiennent) restent inchangés.

Les formes changent avec le nom : « du mécha » → « de l'automatroïde », « le mécha » → « l'automatroïde », « au mécha » → « à l'automatroïde ».

## B. Textes à retraduire (anglais différent du chinois)

| Clé (objet et état de santé) | Anglais actuel | Français proposé |
|---|---|---|
| `DMSMU_AIMINGUPGRADE.label` | Thermal-Night Vision Optical Mount | viseur thermique et de vision nocturne (actuel : « amélioration de visée thermique et vision nocturne ») |
| `DMSMU_AIMINGUPGRADE.description` | The automatroid's optical and imaging components are replaced with more advanced and precise thermal imaging night vision modules, greatly enhancing the automatroid's sighting and night combat search capabilities. | Les composants optiques et d'imagerie de l'automatroïde sont remplacés par des modules d'imagerie thermique et de vision nocturne plus avancés et plus précis, ce qui renforce fortement ses capacités de visée et de repérage au combat de nuit. |
| `DMSMU_Autoloader.description` | A heavy autoloader is installed on the automatroid's main weapon mounting, increasing the speed at which it can reload greatly. However, due to the bulk and weight of the system, the Automatroid's movement is hindered. | Un chargeur automatique lourd est installé sur le support de l'arme principale de l'automatroïde, ce qui accélère fortement le rechargement. Cependant, l'encombrement et le poids du système gênent ses déplacements. |
| `DMSMU_ZZZN.description` | … overclocking can increase the load capacity. | « d'augmenter fortement la capacité de charge » → « d'augmenter la capacité de charge » |
| `DMSMU_Battery{L,R,M}.description` | … alleviating the increased power consumption from other upgrades. | « due aux améliorations » → « due aux autres améliorations » |

Le texte actuel du viseur décrit l'ancienne version chinoise (composants « installés sur la tête », module « ENVG à fusion thermique »). Celui de l'autoloader décrit l'arme « du bras droit » et le « bras d'ingénierie ». L'anglais n'a plus ces détails.

`labelNoun`, la forme du nom employée dans les phrases, ne figure pas dans l'anglais du mod : le jeu affiche le chinois en anglais. Nos traductions reprennent les libellés et ne changent pas, sauf celle du viseur, alignée sur le nouveau libellé : « Viseur thermique et de vision nocturne ».

## C. À garder (fidèles à l'anglais actuel)

Les autres textes ne changent pas, hormis « mécha » :

- libellés des châssis de transport, des extensions de charge, du refroidissement, des niveaux de puissance et des batteries ;
- descriptions des châssis de transport : leur ancien anglais contenait déjà l'anglais, suivi du chinois ;
- descriptions des extensions de charge, du refroidissement et des niveaux de puissance.

Pour ces textes, seules les marques `ATTENTION` sont retirées.

## Suite

Après validation :

1. remplacer « mécha » par « automatroïde », avec les accords, dans les deux fichiers ;
2. appliquer les retraductions du B et retirer les 60 marques ;
3. ajouter au glossaire la portée de « automatroïde » pour ce mod ;
4. lancer la typographie et l'audit `-Only` ;
5. synchroniser ce mod (`-Only`) ;
6. commiter dans `out`.

## Fait le 08/12/2026 (propositions validées par l'utilisateur)

- « mécha » devient « automatroïde » dans les deux fichiers, avec les accords. Il ne reste aucun « mécha » ; 19 occurrences de « automatroïde » par fichier.
- Le viseur (libellé, `labelNoun`, description) et le chargeur automatique sont retraduits ; les deux nuances sont appliquées.
- Les 60 marques `ATTENTION` sont retirées.
- Glossaire : ligne *automatroid / mechanical body / robot (DMS Upgrades)* → « automatroïde ».
- Typographie, audit `-Only` (aucun écart) et synchronisation `-Only` faits. Commit `7060752b` dans `out`.
