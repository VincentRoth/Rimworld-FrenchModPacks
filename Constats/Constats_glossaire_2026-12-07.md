# Constats du 07/12/2026 : termes du glossaire absents de la traduction

Source : `Audit-Dette.ps1`, point « Glossaire ». Le relevé signale un terme de `Glossaire.csv` présent dans l'anglais dont le terme français validé manque dans la traduction. Rien n'est corrigé : ce document classe les cas pour décision.

Réglages de l'audit faits pendant la relecture : un nom de mod laissé en anglais (« Repair Hubs », « Defensive Positions », « Trader Ships »…) n'est plus signalé, ni les formes au masculin ou au féminin (`labelMale`, `leaderTitleFemale` : « bélier diabledeau », « grande dame de guerre »), ni une ligne du glossaire « gardé en anglais ». Le relevé passe de 175 à 155 pistes.

## A. Corriger (≈ 60 entrées)

| Mod | Nb | Nous | Proposé |
|---|---|---|---|
| VFE Factory (recette) | 2 | fabriquer de l'astrocarburant avec du chemfuel | fabriquer de l'astrofuel avec du chemfuel |
| VFE Props (`VFEPD_DeepchemTank`) | 1 | … stocker la chimie profonde … canalisations de chimie profonde | deepchem (terme générique validé) |
| DMS Ancient Corps (`DMSAC_BossCaller`), Vanilla Deconstructable Vehicles (charge minière) | 2 | carburant chimique | chemfuel |
| VFE Settlers (`VFES_InsertFirstItemDesc`) | 1 | Carburant | Chemfuel |
| RimThunder Flying Chariot (UH-60, CH-53E, C-130 et leurs plans) | 6 | lignes « Crew / Fuel » absentes (anglais complété depuis la traduction) | ajouter « Équipage : pilote x2, passager x8 (x10, x16) / Carburant : chemfuel » avec les balises `<color>` |
| VGE 2 (lettres d'attaque orbitale, brouilleur) | 8 | nacelles de transport | capsules de largage (et « Un ensemble sophistiqué » au lieu de « Un sophistiqué ensemble ») |
| Tweaks Galore | 1 | Désactiver les raids par nacelles | Désactiver les raids par capsules de largage |
| Eternal Pawns | 1 | Le Vide a touché cette personne | Le néant a touché cette personne |
| DMS Upgrades (`DMSAU_Applique`) | 1 | (battle friend) | (ami de bataille) |
| Medical Expansion – Vaccines (`jobString` ×4) | 4 | … en lot. | … par lots. |
| Aquariums (thermorégulation) | 3 | contrôle de température (compact) d'aquarium ; thermorégulation avancée | thermorégulation (compacte) d'aquarium ; thermorégulation avancée d'aquarium |
| Vehicle Framework | 2 | caravane de véhicules ; Reformer la caravane avec… | caravane motorisée ; Reformer la caravane motorisée avec… |
| Hospitality (recruteur) | 2 | recruter les visiteurs et les prisonniers ; recruter | se lier d'amitié avec les visiteurs ; se lier d'amitié |
| Ancient Urban Ruins | 2 | carte confidentielle | carte de renseignements confidentielle |
| Giddy-Up (zone interdite aux montures, zone d'attache) | 3 | Effacer l'interdiction de monter ; Étendre la zone sans monture ; Effacer la zone (visiteurs) | Effacer / Étendre la zone interdite aux montures ; Effacer la zone d'attache (visiteurs) |
| Nightmare Core (réglage) | 1 | Désactiver TOUTES les vérifications | Désactiver TOUTES les vérifications des objets exposables |
| VFE Props (`VFE_Prop_Ancient_46`) | 1 | restes d'araignée | restes d'araignée de guerre |
| Walls Are Solid (réglage) | 1 | Explosion contre solide | Explosion contre les murs |
| Permits Reexamined | 2 | appeler un traumatologue ; appeler des médecins | appeler un chirurgien traumatologue ; appeler une équipe médicale |
| Better Traders Guild | 1 | plateforme de contrebandiers | plateforme du repaire de contrebandiers |
| RimForge (`RF_PowerPoleMetals`) | 1 | matériau des câbles électriques | matériau des câbles des poteaux électriques |
| FSF Tweaks (`FSFMeditationFocus`) | 1 | point de focalisation | foyer de méditation |
| Hardleather and Concrete | 1 | bouilloire à cuir électrique | marmite à cuir électrique |
| VGE Genetics (vitesse de l'établi) | 1 | Vitesse à la table d'augmentation par implants | Vitesse de l'augmentateur d'implants |
| CeleTech Shuttle Extension | 1 | Emplacement d'habitat | Emplacement de module d'habitat |
| DMS Expedition (`DMSE_RadarBasis`) | 1 | alerte précoce et tir manuel | alerte précoce et conduite de tir manuelle |
| Vanilla Christmas Expanded | 1 | table de festin festive | table du festin des fêtes |
| **Textes périmés** (`ATTENTION : texte EN modifié`) : Progression Furniture `Ferny_Tables`, VPE Neurophage `PsychicMimicry` | 2 | traduction de l'ancien anglais | traduire le nouveau texte (tables, chaises, tabourets…, lits pour animaux ; amélioration passive de l'échauffement neuronal) |

## B. Garder (≈ 80 entrées)

Le terme est rendu autrement, de façon juste dans son contexte :
- grand marquage → « grande ligne de marquage » (17, VFE Props) ;
- « distributeur médiéval / réfrigéré » (11 : le glossaire le prévoit) ;
- « sol en granite poli » (5) ;
- « entraîneur génétique boom » (5) ;
- « grilles » (4) ;
- « seconde main » (3) ;
- « prendre l'initiative de faire l'amour » (3) ;
- « passer du temps avec moi » (3) ;
- « sonde d'alimentation » (3) ;
- « nid noir » (3 : le glossaire le donne pour la structure) ;
- « réchauffer une ration B » (2 : verbe de recette) ;
- « Retirer l'objet exposé » ;
- descriptions qui n'ont pas besoin du terme : résurrecteur (2), pompe de ravitaillement, apprentissage au musée, afflux de blessés, campement, évier (jeu de mots), roue de hamster, lits d'invités, dandy, portail en branches ;
- « bétonnière » (objet portable, pas le bâtiment automatique) ;
- « un lieu où atterrir » (VFE Pirates).

Groupes électrogènes (citadelle, VFE Props, VTE Variations, Alpha Prefabs) : « groupe électrogène » est la traduction officielle de *chemfuel powered generator*.

## C. À décider

1. **« toit hermétique »** (13 entrées, VGE et Complementary Odyssey) pour *vac barrier roof*. L'officiel traduit *vac barrier* « barrière anti-vide » (le bâtiment d'Odyssey). Proposition : « toit anti-vide », plus proche de l'officiel ; « hermétique » se comprend mais coupe le lien avec la barrière.
2. **« battle frame » dans DMS** (5 entrées). Le glossaire distingue la série *battle frame* (« châssis de combat ») et le nom de l'unité *battle friend* (« ami de bataille »). Ces textes parlent de l'automatroïde lui-même (« Gestate a Battle Frame Automatroid », « conversion of the battle frame ») et nous écrivons « ami de bataille ». Proposition : garder « ami de bataille » là où c'est l'unité, et mettre « châssis de combat » dans les deux descriptions de plaques (« pylônes du châssis de combat »).
3. **« explosion acide / cryogénique / venimeuse / étourdissante »** (4, VGE Genetics, *detonate acidic chemfuel*…). Ce sont des capacités ; notre libellé tait le chemfuel. Proposition : garder (court, sens clair).

## Suite

Après validation : correction dans `out\` (clés listées), puis `Fix-Typography.ps1`, `Audit-Dette.ps1 -Only`, ajout des cas B et C gardés à `Dette_gardes.csv`, `Sync-Translations.ps1 -Only` sur les mods touchés et commit dans `out\`.

À part : les entrées `ATTENTION : texte EN modifié` (traduction de l'ancien anglais) ne sont repérées ici que par hasard ; `Priorite-Traductions.ps1` les compte. Elles méritent un lot à elles.

## Fait le 07/12/2026 (classement validé par l'utilisateur, propositions C retenues)

- **A** : 76 textes corrigés dans 32 mods, dont 10 textes périmés (`ATTENTION : texte EN modifié`) retraduits sur le nouvel anglais : Hospitality (« se lier d'amitié avec les visiteurs », « se lier d'amitié avec », « se lie d'amitié avec »), Progression Furniture `Ferny_Tables`, VPE Neurophage `PsychicMimicry`, descriptions RimThunder (lignes « Équipage / Carburant »). Commit `c1be173d` dans `out\`.
- **C1** : « toit anti-vide » (VGE, Complementary Odyssey). **C2** : « pylônes / capacité de charge du châssis de combat » dans les deux descriptions de plaques DMS ; « ami de bataille » gardé pour l'unité. **C3** : explosions de VGE Genetics gardées.
- Écarts à la proposition : `DMSE_RadarBasis` gardé (limite stricte de 26 caractères) ; RimForge `RF_PowerPoleMetals` → « câbles des poteaux électriques » (plus court que la proposition).
- **B** et cas C gardés : 87 lignes ajoutées à `Dette_gardes.csv`. Le point « Glossaire » de `Audit-Dette.ps1` ne relève plus rien.
- Typographie relancée (7 textes), `Sync-Translations.ps1 -Only` sur les 34 mods touchés. Contrôle en jeu : `Dette.md` §3.
- Reste à part : le lot des textes périmés (`ATTENTION`, 852 entrées dans 193 fichiers avant ce lot).
