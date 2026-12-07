# Constats du 07/12/2026 : textes officiels traduits autrement

Source : `Audit-Dette.ps1`, point « Officiel » : 654 entrées, 237 textes distincts. Une entrée est relevée quand son anglais (≤ 60 caractères), son type de def et son champ sont ceux d'un texte d'`Officiel.csv` qui n'a qu'une traduction, et que la nôtre est différente (accord et pluriel admis). Rien n'est corrigé : ce document classe les cas pour décision.

Classement proposé :
- **A. Corriger** : aligner sur l'officiel. C'est le même objet ou le même mécanisme que le jeu de base, ou notre texte est fautif.
- **B. Garder** : l'objet n'est pas le même (même mot anglais, autre sens), ou bien une convention du pack l'emporte. À ajouter à `Dette_gardes.csv`.
- **C. À décider** : les deux se défendent.

## A. Corriger (≈ 520 entrées)

### A1. Jauges, messages et commandes (≈ 200)

| Anglais | Nb | Nous | Officiel |
|---|---|---|---|
| Shots until barrel change (`fuelLabel`) | 79 | Tirs avant changement de canon | Nombre de tirs avant le changement du canon |
| Shots until rearm | 7 | Tirs avant réarmement | Nombre de tirs avant un réarmement |
| Chemfuel (`fuelLabel`) | 20 | Carburant | Chemfuel |
| Uranium slugs / No slugs | 4 | Balles d'uranium / Plus de balles | Obus en uranium / Pas d'obus |
| Missing rockets | 4 | Roquettes manquantes | Manque de roquettes |
| Choose who should analyze this | 24 | Choisir qui doit l'analyser (ceci) | Choisissez qui doit l'analyser. |
| Off for plant resting period | 7 | Éteint(e) pendant le repos des plantes | Éteint(e) pendant la période de repos des plantes (accord gardé) |
| Burnout in | 2 | Épuisement dans | Épuisé dans |
| Smash {0_label} / Smash... | 6 | Briser… | Détruire… |
| Obélisque dénaturé (Better Distress Call : activation, téléportation, recharge, « prêt ») | 14 | « active l'obélisque », « Délai de recharge… » | « activation de l'obélisque », « Téléportation en cours de recharge »… |
| Activate the obelisk. | 1 | Activer l'obélisque. | Activez l'obélisque. |
| cooling off | 2 | refroidissement | refroidit |
| Summon diabolus threat | 1 | Attirer une menace de diabolus | Invoque une menace diabolus |
| deploy turret | 1 | déployer une tourelle | déployer la tourelle |
| Quest completed / Received {TITLE} title | 3 | Quête accomplie / titre de {TITLE} reçu | Quête terminée / A reçu le titre de {TITLE} |

### A2. Dégâts, morts et outils de combat (≈ 75)

| Anglais | Nb | Nous | Officiel |
|---|---|---|---|
| bomb (`DamageDef`) | 28 | bombe | explosion |
| {0} has been cut to death. | 18 | {0} a été tailladé à mort. | {0} a été taillad{PAWN_gender ? é : ée : é(e)} à mort. |
| … killed by nerve shock / shocked to death | 2 | sans accord, ou `{0_gender}` (non reconnu par l'officiel) | forme `{PAWN_gender ? … }` |
| cut (`DamageDef` / `ToolCapacityDef`) | 8 | coupure | taillade / coupant |
| stab (`ToolCapacityDef`) | 2 | estoc | perçant |
| edge / knuckle / drill (outils) | 19 | lame / jointure / foreuse | tranchant / poing / foret |
| beam / power beam | 4 | rayon (d'énergie) | faisceau (d'énergie) |
| high-explosive shell, autocannon shell / turret, smoke / EMP launcher shell, rocket, heavy charge blaster, LMG | 19 | obus à haut pouvoir explosif, canon auto, obus de lance-fumigène, roquette en essaim, FM… | obus hautement explosif, obus d'autocanon, tourelle autocanon, obus pour lanceur de fumigène, roquette, blaster lourd, mitrailleuse |
| Torn off (`destroyedLabel`) | 1 | Arraché | Déchiré(e) |

### A3. Corps et santé (≈ 75)

| Anglais | Nb | Nous | Officiel |
|---|---|---|---|
| second / middle / fourth toe (gauche, droit) | 36 | deuxième orteil, orteil du milieu, quatrième orteil | secundus, tertius, quartus (noms du corps humain du jeu) |
| front / rear leg first… claw | 12 | 1re griffe, patte avant gauche | première griffe de la patte avant gauche |
| deficiency / deficiency coma | 10 | manque / coma de manque | carence / coma de carence |
| warm (étape d'ivresse, VBE gin) | 6 | chaud | gai |
| sight sensor, EMP resistance, Severe | 3 | capteur visuel, résistance aux IEM, grave | capteur optique, Résistance IEM, sévère |
| confusion, darkness | 2 | confusion, obscurité | désorientation, dans le noir |

### A4. Objets, plantes, bâtiments, recherches (≈ 60)

| Anglais | Nb | Nous | Officiel |
|---|---|---|---|
| People eat off tables… (description) | 11 | Les gens mangent à table quand… | Les gens s'en servent pour manger lorsque… |
| ancient stockpile entrance | 5 | entrée de dépôt ancien | ancienne entrée d'entrepôt |
| dining chair, animal bed, end table | 8 | chaise de salle à manger, lit pour animal, table de chevet | chaise, lit pour animaux, table de nuit |
| tall grass (+ description), Grass, dirt | 6 | herbes hautes, herbe, terre | hautes herbes, herbe folle, saleté |
| A soft, thick cap… | 3 | Un bonnet doux et épais… | Un bonnet de laine, parfait pour… |
| spiked shell section | 2 | section de carapace à pointes | section de coque à pointes |
| Metal tile (groupe de sols) | 1 | plaque métallique | sols métalliques |
| Bionic replacements, Recurve bow, gun turrets, flatscreen / tube television (+ description), Anomaly research projects | 9 | remplacements bioniques, arc recourbé, tourelles à armes à feu, téléviseur…, Projets de recherche Anomalie | prothèses bioniques, arc à double courbure, tourelles automatisées, télévision…, Projets de recherche sur l'Anomalie |
| Install a bionic arm. (MSE2, EPOE : descriptions des recettes du jeu) | 9 | Installe un bras bionique. | Installer un bras bionique sur un patient. |
| Installing power claw. / Butchering. | 6 | Installe la griffe énergétique. / Dépèce. | Greffe une griffe énergétique. / Dépèce une créature. |

### A5. Tâches, rapports, compétences, gènes, factions (≈ 110)

| Anglais | Nb | Nous | Officiel |
|---|---|---|---|
| work (`verb`), clean, empty, drill (`verb`) | 15 | travailler, propre, vide / vider les distributeurs, foreuse | travailler à, nettoyer, vider, effectuer un forage |
| scanning at, extracting genes from, researching at, cooking at, sculpting at, emptying (`gerund`) | 13 | scanne, extraction de gènes de, fait des recherches à, cuisine à, sculpte à, vide le distributeur | analyse, extrait des gènes de, recherche, cuisine, sculpte, vide |
| do research, harvest crops, sow crops, repair damaged things (`WorkGiverDef.label`) | 5 | faire des recherches, récolter, semer, réparer les objets… | rechercher, récolter les plantations, semer des cultures, réparation des articles endommagés |
| equipping / wearing / carrying / deconstructing TargetA, Patrolling., Laying egg., researching. | 12 | équipe TargetA., enfile TargetA., porte TargetA vers TargetB., déconstruit TargetA., En patrouille., pond un œuf. | s'équipe d'un(e) TargetA., enfile un(e) TargetA., porte TargetA à TargetB., démonte TargetA., Patrouille., en train de pondre des œufs. |
| got some lovin' | 7 | a eu des ébats | a eu des amourettes |
| gauranlen connection, good / lackluster Funeral, I am what I hate… | 4 | connexion au Gauranlen, bonnes funérailles, funérailles ternes, … je hais | Connexion Gauranlen, funérailles agréables, funérailles médiocres, … je déteste |
| Good, Boring (résultats de rituel) | 9 | Bonne, Ennuyeux | Bon, Ennuyant |
| wanderer join (quête) | 5 | arrivée d'un vagabond | un vagabond vous rejoint |
| Friendlies (`letterLabelFriendly`) | 4 | Alliés | Amicaux |
| cold / heat tolerant, immune, draining (gènes) | 5 | tolérant au froid…, immun, drainant | tolérance au froid…, immunité, drain |
| Painism, torturistic, sufferer (mème de la douleur, Alpha Memes) | 3 | Dolorisme, tortionnaire, souffrant | Doulourisme, torturique, souffrique |
| twisted (coiffure) | 1 | tordu | difforme |
| resurrect, resurrect mech, jump, shape flesh, transmute steel, unnatural healing (capacités) | 7 | résurrection, ressusciter un mécanoïde, sauter, façonnage de chair, transmutation de l'acier, guérison contre nature | ressusciter, ressusciter mécanoïde, saut, sculpte-chair, transmutation d'acier, soins surnaturels |
| extended magazine, hollow-point rounds, lightweight, rangefinder, shoddy sights, unwieldy… (traits d'arme, Cinders) | 6 | chargeur allongé, munitions à pointe creuse, légère… | chargeur agrandi, munitions à tête creuse, léger… |
| shield max energy, shield recharge rate (VEF) | 2 | énergie max. du bouclier, vitesse de recharge du bouclier | Énergie maximale du bouclier, Taux de régénération du bouclier |
| Call Aerodrone Salvo / Strike, Call Transport Shuttle, Call for a drop of 20 packaged survival meals, Call a salvo… (permis DMS, Protocol Anomaly) | 6 | salve d'aérodrones, appeler une frappe…, Demande un largage de 20 rations… | demander une salve aérienne, demander un bombardement aérien, Demander une livraison de 20 paquets de rations de survie… |
| member (`pawnSingular`), gravship crew, crew (`spectatorGerund`), trader, space (carte), baseliner, thrall | 9 | colon, équipage de vaisseau, équipier, marchand, spatial, humain de référence, asservi | membre, équipage du vaisseau, équipage, commerçant, espace, humain, serviteur |
| pirate gunner, scavenger gunner / thrasher, boss(es), scrapper (`PawnKindDef`) | 7 | pirate tireur, récupérateur tireur / cogneur, chef(s), ferrailleur | pirate, pillard, provocateur, capitaine(s), démolisseur |
| Auto repair, Flashstorm, Carriers of this gene have cat-like ears., Officer Cadet | 5 | réparation auto, tempête d'éclairs, … ont des oreilles de chat, Élève officier | réparation automatique, orage, … ont comme des oreilles de chat, élève-officier |

## B. Garder (≈ 30 entrées)

| Anglais | Nous | Officiel | Raison |
|---|---|---|---|
| Badger (véhicule VVE) | Badger | blaireau | nom propre d'un véhicule |
| calf (Synthetion, Regrowth) | faon | veau | petit d'un cervidé |
| drum (Neat Storage) | fût | tambour | rangement, pas un instrument |
| Spine (Remove All Body Parts, os du Cannibal) | colonne vertébrale | épine | os, pas une épine |
| body (Vehicle Framework) | carrosserie | corps | véhicule |
| left / right claw (théropode) | griffe | pince | dinosaure, pas un crabe |
| venom fangs (outil, implants) | crocs à venin | pointe | nom de l'implant |
| willow tree (saule blanc, Regrowth) | saule | saule pleureur | une autre espèce |
| wooden (bois d'anima) | bois d'anima | bois | règle du glossaire (27/11) |
| hermit crab (DMS) | bernard-l'ermite | bernard l'ermite | orthographe correcte |
| Entering TargetA. (chargement d'un véhicule, RimThunder) | monte dans TargetA. | entre dans TargetA. | véhicule |
| Smelting apparel. (module d'exosquelette) | Fond un module. | Recycle de l'équipement. | objet propre au mod |
| The worst of the toxic fallout has settled. | Le plus gros des retombées est passé. | Le plus gros de la pluie… | retombées nucléaires, pas une pluie |
| Ancient soldiers are attacking. | Des soldats anciens attaquent. | Les {0} de {1} attaquent vos {2}. | texte du mod sans variables |
| [lodgersLabelSingOrPlural] arrived | Arrivée : [lodgersLabelSingOrPlural] | autre variable | variable absente du mod |
| Trigger {0_label} | Déclencher : {0_label} | Déclencher l'{0_label} | l'élision casse devant une consonne (« l'lanceur ») |
| Prisoner enslaved: …, Scaria: …, The pain purifies me… !, {0}s | espace avant « : », « ! » et « s » | sans espace | typographie du pack (Conventions) |
| Installing bionic arm. (article des `jobString`) | Installe le bras bionique. | Installe un bras bionique. | Conventions : « Installe la prothèse d'orteil. » |
| Removing painstopper. | Retire l'implant analgésique. | Retire un implant… | même convention |
| high / extreme / beautiful (niveaux de précepte VVE, Alpha Memes) | élevé, extrême, belle | important, extrêmement important, de toute beauté | niveaux accordés au sujet (glossaire « precept levels ») |

## C. À décider (≈ 45 entrées)

1. **Épaules mécaniques** (16 entrées : Alpha Animals, DMS…). L'officiel écrit « épaule droite mécanique », nous « épaule mécanique droite ». Notre ordre est plus naturel ; l'officiel est cohérent avec l'onglet Santé des mécanoïdes du jeu. Proposition : aligner sur l'officiel, par cohérence dans l'onglet Santé.
2. **Titres d'historiques** (≈ 25 entrées : VFE Medieval 2, Vanilla Backstories Expanded, USAC, Cinders, Deadlife). Même mot anglais, mais l'historique est autre. Proposition :
   - aligner les vrais doublons de sens :
     - gatherer → cueilleur (nous : collecteur) ;
     - guard → garde (nous : gardien) ;
     - Paramedic → ambulancier (nous : « médiktoïde », fautif) ;
     - officer cadet → élève-officier ;
     - activist → activiste ?
   - garder ceux que le contexte justifie :
     - Collector → Percepteur (percepteur d'impôts) ;
     - Clone ;
     - Psychic ;
     - Techie → Technophile ;
     - Manager → Gestionnaire ;
     - Cultist → Sectateur ;
     - Caretaker → Protecteur ;
     - Royalty → Souverain ;
     - Student → Élève ;
     - scholar → érudit ;
     - outcast → paria ;
     - wanderer → rôdeur ;
     - dodger → fuyard ;
     - enforcer → sbire ;
     - smuggler → contrebandier ;
     - herbalist → herboriste ;
     - noble ward → pupille noble ;
     - war child → enfant de guerre ;
     - Shelter Child → Enfant des abris.
3. **Draft** (colonne de VQE Drone Factory) : l'officiel dit « recrutement », nous « Mobiliser » (le terme du jeu pour l'ordre).
4. **LMG** (CeleTech) : « FM » est court, mais le jeu dit « mitrailleuse ». Le texte est classé en A2 ; c'est à confirmer si la place manque.

## Suite

Après validation : correction dans `out\` (fichiers `Languages\French` des mods concernés, seulement les clés listées), puis `Fix-Typography.ps1`, `Audit-Dette.ps1 -Only` sur ces mods, ajout des cas B (et C gardés) à `Dette_gardes.csv`, `Sync-Translations.ps1 -Only` sur ces mods, et commit dans `out\`.

## Fait le 07/12/2026 (classement validé par l'utilisateur, propositions C retenues)

- A corrigé dans `out\` : 583 textes de 146 mods (commit `f2a0beb5` de `out`). C1 : épaules alignées sur l'officiel (« épaule droite mécanique »). C2 : gatherer → cueilleur, guard → garde, Paramedic → ambulancier, officer cadet → élève-officier, activist → activiste ; les autres titres d'historiques gardés. C3 : « Mobiliser » gardé. C4 : LMG → mitrailleuse. Mort par électrocution : forme officielle avec `{PAWN_gender ? … }` (le `{0_gender}` du mod n'est pas celui de l'officiel).
- B et le reste de C : 72 entrées ajoutées à `Dette_gardes.csv` (point « Officiel », décision datée du 07/12 avec la raison).
- `Fix-Typography.ps1` sur les mods touchés : rien à changer. `Sync-Translations.ps1 -Only` sur les 144 mods du pack concernés (les 2 autres, `sarg.magicalmenagerie` et `daria40k.mightypersonabondforgepatch`, ne sont dans aucune famille). Relevé complet : plus aucune piste « Officiel » hors cas gardés.
- Reste : contrôle en jeu (jauges, onglet Santé des grands singes et des lézards, journal de combat).
