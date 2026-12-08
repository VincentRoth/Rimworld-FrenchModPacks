# Constats du 08/12/2026 : textes périmés (`ATTENTION`)

Source : marques `<!-- ATTENTION : texte EN modifié depuis la traduction. Ancien EN: … -->` dans `TranslationExtractTool\out\`. Ce relevé couvre 837 entrées dans 67 mods. Il n'y a rien d'autre : les 84 autres « ATTENTION » de `out\` sont des notes « traduction déjà fournie » ou du texte de jeu.

Rien n'est corrigé : ce document mesure le lot et propose une méthode. Données de travail (scratchpad, non durables) : `attn_cls.csv` (une ligne par entrée), `attn_mods.csv` (par mod).

## Origine

La plupart viennent de deux causes :

- **Anglais de `English\DefInjected` ignoré avant le 02/12** (`Dette.md` §1). Le mod est écrit en russe ou en chinois et fournit son anglais à part ; nous avions donc traduit depuis le texte d'origine ou depuis une version ancienne. C'est le cas de CeleTech Arsenal Expanded (russe) et de DMS Upgrades (chinois).
- **Mises à jour des mods**, notamment avec le passage en 1.7 : renommages, fonctions remaniées, textes réécrits.

## Classement automatique (comparaison mot à mot de l'ancien et du nouvel anglais)

| Nature du changement | Entrées | Effet probable sur le français |
|---|---|---|
| Ponctuation ou casse seulement | 222 | Aucun : la marque peut être retirée |
| Retouche de 1 ou 2 mots | 188 | Souvent aucun (« Select Target » → « Select a target ») ; parfois un mot de sens |
| Texte ajouté | 46 | Phrase à ajouter au français |
| Texte retiré | 40 | Phrase à retirer du français |
| Réécrit | 341 | À retraduire, ou au moins à relire |

## Ton intuition : relire les mods, pas seulement les entrées

Je suis d'accord, pour une partie des mods. Quand le changement est profond, le **contexte** a pu changer aussi : le sens d'une entrée non marquée voisine, le vocabulaire du mod, l'objet visé. Trois exemples :

- **DMS Upgrades** (60 entrées sur 90, chinois → anglais) : le nouvel anglais de l'autoloader parle d'un *automatroid* et de son « arme principale », là où notre français (fait sur le chinois) dit « mécha » et « bras droit ». La traduction de tout le mod est à reprendre sur l'anglais actuel, termes Aoba compris (mécha / automatroïde).
- **Gravship Voyage** (62 sur 345) : l'interface des personas a été refaite (« Persona: none », « Persona: {0} (chip loose) ») ; nos « Aucune IA liée », « {0} : pas à bord » décrivent l'ancienne logique. Les écrans voisins ont probablement changé aussi.
- **Ancient Urban Ruins** (51 sur 1448) : des armes génériques sont devenues des modèles réels (« short assault rifle » → « M4A1 CQB », « wave rifle » → « ASVAL »). C'est une décision de termes, pas une simple relecture.

Ailleurs, le changement est local (une retouche dans un gros mod) : une relecture entrée par entrée suffit.

## Proposition de méthode, par lots

### Lot 1 : retrait mécanique (222 entrées)

Ponctuation ou casse seulement : retirer la marque sans toucher au français.

- J'écarte d'abord les entrées dont le nombre de `\n` ou de `{…}` a changé : il faut alors reporter un saut de ligne ou une balise dans le français.
- Il ne reste presque que DMS Motorized (83), Flying Chariot (25), VPE Oripathy (24) et quelques autres.

### Lot 2 : retouches (188 entrées)

Je relis chaque entrée. Je corrige le français seulement si le mot changé porte un sens (exemple : « back passenger » → « Rear passenger seating »). Sinon, je retire la marque. Les cas douteux vont dans le constat du lot.

### Lot 3 : mods à relire en entier (8 mods, environ 310 entrées marquées)

Ce sont les mods où plus de 20 % des entrées sont marquées, ou dont la langue source a changé. Pour chacun :

- relire l'anglais actuel du mod entier ;
- retraduire les entrées marquées ;
- vérifier les entrées voisines ;
- proposer les termes nouveaux avant de traduire (`Conventions.md` §0).

| Mod | Marquées / entrées | Remarque |
|---|---|---|
| CeleTech Arsenal Expanded | 82 / 153 | russe → anglais |
| DMS Upgrades | 60 / 90 | chinois → anglais ; mécha / automatroïde |
| Gravship Voyage | 62 / 345 | interface des personas refaite |
| VPE Anima (sentinel) | 31 / 54 | |
| Wall-mounted function furniture | 8 / 21 | |
| VPE Fleshshaper, Biohazard, Umbra, Luminis (sentinel) | 21 à 27 % | Fleshshaper a aussi 25 `TODO` |

### Lot 4 : Ancient Urban Ruins (51 entrées)

C'est une décision de termes, à faire avant de traduire ces entrées. Les armes portent maintenant leur désignation réelle (M4A1 CQB, M4A1 Sopmod II, ASVAL…).

Je propose de les garder telles quelles, comme les noms de modèles de DMS. La graphie usuelle est retenue seulement si l'anglais la déforme, par exemple « AS Val » pour « ASVAL ». Le reste du mod se relit entrée par entrée.

### Lot 5 : le reste (environ 65 entrées dans une quarantaine de mods)

Relecture entrée par entrée. Ce sont surtout des retouches de VVE, Alpha Vehicles et Dubs Bad Hygiene, plus une à cinq réécritures par mod.

Pour chaque lot, la suite est la même que d'habitude :

1. constat ;
2. validation par l'utilisateur ;
3. corrections et retrait des marques ;
4. typographie et audit `-Only` ;
5. synchronisation `-Only` ;
6. commit dans `out` ;
7. clôture.

## Points à décider

1. Retrait mécanique du lot 1 sans relecture entrée par entrée (avec l'exception `\n` / balises) : je le recommande.
2. Lot 3 : relire ces 8 mods en entier, et pas seulement leurs entrées marquées.
3. Ordre des lots : 1 et 2 d'abord (rapides, environ la moitié du volume), puis 3 mod par mod en commençant par DMS Upgrades et CeleTech, puis 4 et 5.

## Lots 1 et 2 faits le 08/12/2026 (méthode validée par l'utilisateur)

Commit `17e499cb` dans `out`. 52 mods ont été synchronisés (`-Only`) ; la typographie et l'audit `-Only` ne relèvent rien. Il reste 436 marques, pour les lots 3 à 5.

- **Lot 1** : 222 marques retirées, français inchangé. Aucune entrée écartée : aucun `\n` ni aucune balise n'avait changé.
- **Lot 2** : 179 retouches relues.
  - 137 textes ont été corrigés quand le mot changé portait un sens. Les principaux :
    - « Tir d'efficacité. » : 81 textes de véhicules VVE et Alpha Vehicles, plus des textes non marqués de même anglais ;
    - DMS : le propulseur des Dragoon passe de « petit » à « lourd », « comparables », « sa réserve interne », « plusieurs projectiles » ;
    - Exosuit : « module de châssis ambulant » (*walker*), « pile à combustible » ;
    - Citadel : « four à arc », « bunker à lance-flammes », « cuisiner des plats simples ×8 » (officiel) ;
    - capsules de mécha : la taille est retirée, comme dans l'anglais ;
    - Dubs : « fûts », « 7 000 unités », « un gène ou un trait » ;
    - Hospitality / Therapy : « diplomate », « attendre la thérapie » ;
    - VGE : « lait indicible » (terme du mod) ;
    - VPE Biohazard : « obus tox » (officiel), « mine tox », « pluie toxique », « proto-pompe à pollution » ;
    - VPE Horaxian : les invocations deviennent des groupes (« invoquer un essaim de noctols », « une meute de chimères », « une horde d'horreurs métalliques »…) ;
    - VPE Luminis : « apocalypsis luminis » (renommé ensuite, voir le constat VPE sentinel) ;
    - Work Tab : `modName` = « Work Tab (Dev) », comme l'anglais.
  - Les autres marques ont été retirées sans changement.
- **Gardées pour la suite** :
  - Gravship Voyage (6 retouches) : lot 3 ;
  - Ancient Urban Ruins `AM_Makarov`, `AM_Hunter`, `AM_R11A` (noms d'armes) : lot 4.

## Clos le 08/12/2026

Tous les lots sont faits : plus aucune marque `ATTENTION` dans `out`. Chaque lot a son constat, avec la liste des textes et le commit :

- lot 3 :
  - [`Constats_attention_dmsupgrades_2026-12-08.md`](Constats_attention_dmsupgrades_2026-12-08.md) ;
  - [`Constats_attention_celetech_2026-12-08.md`](Constats_attention_celetech_2026-12-08.md) ;
  - [`Constats_attention_gravshipvoyage_2026-12-08.md`](Constats_attention_gravshipvoyage_2026-12-08.md) ;
  - [`Constats_attention_vpesentinel_2026-12-08.md`](Constats_attention_vpesentinel_2026-12-08.md) ;
  - [`Constats_attention_wallmounted_2026-12-08.md`](Constats_attention_wallmounted_2026-12-08.md) ;
- lot 4 : [`Constats_attention_aur_2026-12-08.md`](Constats_attention_aur_2026-12-08.md) ;
- lot 5 : [`Constats_attention_lot5_2026-12-08.md`](Constats_attention_lot5_2026-12-08.md).

Le relais est passé dans `Dette_historique.md` (§2). Les vérifications en jeu restantes sont listées dans chaque constat.
