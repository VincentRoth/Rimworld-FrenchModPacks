# Constats du 08/12/2026 : termes choisis sans validation

Selon `Dette.md` §4, des termes de plusieurs traductions n'étaient pas validés et pas encore au glossaire :
- Médecine, Odyssey, MMMM, Tweaks Galore et FSF Tweaks ;
- le lot des priorités du 06/12 : Aoba, Beasts, Ranching ;
- les termes provisoires de Vanilla Expanded.

Pour chaque terme, j'ai relevé comment l'anglais est traduit dans tout `out` (index de 193 000 entrées). J'ai ensuite comparé avec `Officiel.csv` et `Glossaire.csv`.

**Constat principal : `Dette.md` était périmé.** La plupart de ces termes ont été validés et inscrits au glossaire les 29 et 30/11 (voir A). Il reste trois sortes de points :
- des termes validés mais mal appliqués (B) ;
- quelques conflits avec l'officiel (C) ;
- les termes vraiment nouveaux du lot du 06/12 (D).

## A. Déjà validés au glossaire (rien à faire, sauf la ligne de `Dette.md`)

- **Médecine** (29/11) :
  - *vial / nanobots / batch* : « fiole / nanorobots / fournée ».
- **MMMM** (30/11) :
  - *mudstone / sky steel / sanity* : « argilite / acier céleste / santé mentale » ;
  - *highthrall* : « haut-thrall ».
  - *Sky steel* est une ressource d'**Alpha Animals** (`AA_SkySteel`). MMMM, VFE Factory et FSF Tweaks la réutilisent, et elle est traduite « acier céleste » partout. Je propose de corriger la colonne « mods » du glossaire en « Alpha Animals, MMMM, VFE Factory ».
- **Tweaks Galore** (30/11) :
  - *gloomlight / darklight* : « lueur sombre / lumière tamisée » ;
  - « vêtements souillés », « aplanir », « faveur », « méditation digne », « réassort » (ce dernier pose question, voir C).
- **FSF Tweaks** (30/11) :
  - « ajustement », « initiative amoureuse », « gémellité » ;
  - « chute du ciel » (*skyfaller*) ;
  - « éléments reliables », « bavarder en com », « coût de passage ».
- **Autres** :
  - « (système de) conduite de tir » (DMS, Cinders, CeleTech) ;
  - « renseignements » (carte de renseignements, Ancient Urban Ruins) ;
  - « schémas techniques » (More Multi-Analyzers).

## B. Validés mais pas appliqués partout

**1. *vial* → « fiole » (validé)**
- Vaccines garde pourtant « flacon » dans 201 textes, contre 124 « fiole » ; Progression Drugs dit aussi « flacons de vaccin » (9 textes).
- Proposition : appliquer « fiole » partout.

**2. *nanobots* → « nanorobots » (validé)**
- Restent en « nanobot » : Flooring Floors (85), Sunset Technology (15), Character Development (2), ProgressionLess Bionics (2).
- Pour Flooring Floors, il suffit de changer une ligne de `label-materials.csv` puis de lancer `--fill-labels --relabel`.

**3. *linkables* : deux lignes du glossaire se contredisent**
- « annexes » (Better Architect, 19/11) contre « éléments reliables » (FSF Tweaks, 30/11). On trouve aussi « structures liables » (Relevant Stats).
- Proposition : « annexes » partout, et corriger la ligne de FSF Tweaks.

**4. *skyfaller* → « chute du ciel » (validé)**
- 3 messages d'erreur de CeleTech Shuttle Expansion disent encore « skyfaller ».

**5. Bras de LTS (*Hellsaw*, *Helldrill*, *Hellclaw*)**
- Les noms sont gardés en anglais, mais 12 recettes disent « Installe **le** bras… » et les autres « Installe **un** bras… ».
- Proposition : « un » partout.

## C. Conflits avec l'officiel

| Anglais | Notre texte | Officiel | Proposition | Textes |
|---|---|---|---|---|
| *fleshbeast* | « bête de chair » | « abomination de chair » | « abomination de chair » | 4 : Alpha Animals `AA_MatureFleshbeast`, VPE Fleshshaper `FleshmassHiveSMNSTNL` (mon erreur de ce matin), Dreadheart de Progression Bionics et ProgressionLess Bionics |
| *restock* | « réassort » (validé le 30/11) | « réapprovisionnement » (« Prochain réapprovisionnement : {0} jours ») | passer à « délai de réapprovisionnement », et corriger le glossaire | 4 (Tweaks Galore, Trading Options) |
| *techprints* | « techprints » gardé dans Tweaks Galore | « schémas techniques » | « schémas techniques », comme dans le glossaire | 1 |
| *chunks* | « gravats » (FSF Tweaks, Gravtech : « gravats de vaccolithe ») | « morceaux » (« morceaux de vaccolithe ») | « morceaux » | 2 environ |
| *nuzzle* | « câliner » / « se blottir » dans tous nos mods (VFE Core, Alpha Animals, Character Development, Tweaks Galore, VGE) | « renifler » pour l'interaction, « caressé » pour la pensée | **à décider** : garder « câliner » (naturel et cohérent chez nous) ou s'aligner sur « renifler » | une vingtaine |

## D. Vraiment non validés (lot des priorités du 06/12, provisoires VE)

**Aoba (DMS Expedition, Aoba Framework)**
- « radar de veille » ;
- « centre de commandement des frappes » ;
- « radar acoustique passif » : `Dette.md` disait « miroir acoustique », mais ce terme n'existe pas dans `out` ;
- « rampe de lancement » ;
- « plateforme de lancement en mer » et « plateforme maritime » ;
- « solutions de tir » ;
- noms d'opérations « Opération [nom] [complément] », avec des compléments invariables (« de fer », « pourpre », « du tonnerre »…).

**Beasts**
- « têtard claqueur » ;
- « crapelet » (*froglet*) ;
- « scarabée cercueil-de-fer » ;
- « goldiloxes » : nom gardé.

**Ranching**
- « crise de colère animale » : l'officiel dit « crise de colère » pour *tantrum*. VFE Core dit « crise animale » (1 texte à aligner).
- « combat de dominance ».

**Vanilla Expanded**
- *fleshling* : « avorton de chair » dans VGE (la créature), mais « créature de chair » et « monstruosité de chair » dans Vanilla Aspirations.
  - Proposition : « avorton de chair » partout, si l'aspiration vise bien la créature de VGE. Je le vérifierai avant d'appliquer.
- « oculien » (*ocularkin*, Alpha Genes) : le glossaire le note « gardé, à reprendre avec VRE Phytokin ». « Phytokin » a été validé le 03/12. Je propose de valider « oculien ».

**Médecine**
- « vanométrique » : 45 textes dans 9 mods, constant. Il n'est au glossaire que dans une expression (« dissipateur vanométrique »). Je propose de l'inscrire seul.

## E. Non repris

- **Odyssey** : la liste du 29/11 n'a jamais été écrite dans un fichier. Les termes harmonisés ce jour-là sont dans `Dette_historique.md`. Il faudrait les relire avec l'audit « même libellé traduit différemment ».
- **Passions de Vanilla Skills Expanded** (fixées avec Alpha) et **niveaux de préceptes d'Alpha Memes** : à faire avec la famille Alpha.

## Suite

Après ta validation (B, C avec le choix pour *nuzzle*, D) :

1. corriger le glossaire :
   - colonne « mods » de *sky steel* ;
   - « réassort » ;
   - « éléments reliables » ;
   - ajouter les termes de D ;
2. appliquer B et C dans `out` ;
3. lancer la typographie, l'audit `-Only` et la synchro `-Only` ;
4. commiter dans `out` ;
5. mettre à jour `Dette.md` §4.

## Fait le 08/12/2026

Validé par l'utilisateur, avec « câliner » gardé pour *nuzzle*. Commit `b2bc941e` dans `out` (406 remplacements, 60 fichiers, hors commentaires `EN:`).

- **Glossaire** : *sky steel* rattaché à Alpha Animals ; « réassort » → « réapprovisionnement » et *techprints* = « schémas techniques » (ligne Tweaks Galore) ; « éléments reliables » → « annexes » (ligne FSF Tweaks). Ajouts : termes Aoba, Beasts et Ranching de D, « avorton de chair », « oculien », « vanométrique » (portée générique), « abomination de chair », *nuzzle* = « câliner » (écart voulu à l'officiel), *chunk*.
- **B1** : « flacon » → « fiole » dans Vaccines et Progression Drugs, avec les accords (« Une fiole conçue par… »).
- **B2** : « nanobots » → « nanorobots » dans Sunset Technology, Flooring Floors (descriptions), Character Development, ProgressionLess Bionics.
- **B3** : « annexes » dans FSF Tweaks (texte par patch, accord « placées ») et Relevant Stats. Relevant Stats embarque son français à 100 % et n'est dans aucune famille : la correction reste dans `out`, sans effet sur le pack.
- **B4** : 7 messages de CeleTech Shuttle Expansion en « chute du ciel ».
- **B5** : 53 `jobString` de LTS en « Installe un bras… », forme officielle. Une vingtaine d'autres mods gardent « Installe le bras… » (EPOE, MSE2, Alpha Implants, DMS…) : noté dans `Dette.md`.
- **C** :
  - « abominations de chair » dans VPE Fleshshaper et le Dreadheart des deux Progression Bionics. Alpha Animals disait déjà « abominations ».
  - « réapprovisionnement » dans Trading Options (3) et Tweaks Galore (1).
  - « schémas techniques » dans Tweaks Galore (11 textes).
  - *chunks* : **rien à changer**. L'officiel nomme les morceaux de pierre « gravats en granite » ; « morceaux » ne vaut que pour la catégorie. « gravats de vaccolithe » est donc conforme.
- **D** : VFE Core « crise de colère animale » ; Vanilla Aspirations « câliner l'avorton de chair » (la créature `GR_Fleshling` de VGE). « Créature de chair » d'Alpha Books et de Resplice traduit *flesh creature* et reste.
- Typographie, `Audit-Dette -Only` (aucun écart) et synchro `-Only` des 15 mods en famille.
- **Suite (même jour, demande de l'utilisateur)** : les 13 « Installe le bras… » hors LTS (EPOE, EPOE Royalty, MSE2, compat CB) passés en « Installe un bras… », commit `4940ca1a`. Environ 300 autres `jobString` gardent l'article défini pour d'autres pièces (prothèse, main…) : noté dans `Dette.md`.
- **Suite 2 (même jour, demande de l'utilisateur)** : les 297 autres `jobString` « Installe le/la/l'/les X » passés à l'article indéfini, comme l'officiel (« Installe un/une/des X » ; féminins élidés : IA, armure, isolation, oreille), dans LTS, MSE2, EPOE, Psychic Implant, EPOE Royalty, CeleTech MkIII, compat EPOE et VRE Android. Commit `b3f98e48`. Plus aucun `jobString` d'installation à l'article défini dans `out`.
- **Suite 3 (demande de l'utilisateur)** : retraits et installations alignés de la même façon : 481 libellés, descriptions et `jobString` de recettes dans 22 mods (« retirer un/une X », « Retire un/une X »), féminins élidés vérifiés (IA, armure, isolation, écorce, implantation, interface). Commit `e152746c`.
  - `Conventions.md` §4 disait « Installe la prothèse d'orteil. », ce qui n'est pas la forme officielle (« Installe un » 33, « une » 18, « Retire un » 17, « une » 6 ; article défini seulement pour quelques retraits récents). Exemple corrigé.
  - Nouvelle règle d'`Audit-Dette.ps1` : « Article des opérations ». 8 cas voulus gardés (cicatrices, tissu stérilisé, grossesse, couche d'aramide, DIU de Rosaline qui patche l'officiel).
  - Au passage : encodage cassé réparé (Alpha Implants « tripointes Ã  distance », Improved Need Indicator « dÃ©tail ») ; deux écarts au glossaire signalés par l'audit complet corrigés (Fray « composants vanométriques », DMS Expedition « plateforme de lancement en mer ») ; MCX / Rattler gardés (noms propres à chaque mod).
  - Audit complet : aucun écart.
