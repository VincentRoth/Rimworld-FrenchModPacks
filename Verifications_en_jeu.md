# Vérifications en jeu

Ce qui demande l'affichage réel : débordements, rendu des menus, accords qui dépendent du colon, textes générés. Les contrôles sont rangés **par écran du jeu**, pour tout passer en une ou deux sessions. Le test est fait par l'utilisateur, après déploiement (`Deploy-Mod.ps1`).

- Cocher `[x]` ce qui est vu et correct. Une fois la ligne cochée, la déplacer dans `Dette_historique.md` §3 (« Historique des vérifications en jeu »), avec la date.
- Un défaut vu en jeu : le noter sous la ligne, puis l'ouvrir dans `Dette.md` (§1 ou §2) ou dans un constat.
- Entre parenthèses : famille ou constat d'origine, et date de la traduction ou de la correction. Détail des corrections : [`Constats\`](Constats/README.md). Constats cités par un nom court :
  - « contrôles du 02-03/12 » : [`Constats_2026-12-02.md`](Constats/Constats_2026-12-02.md) et ses relais ;
  - « ancient 07/12 » (« ancient » → « ancien ») : [`Constats_ancient_ecartes_2026-12-07.md`](Constats/Constats_ancient_ecartes_2026-12-07.md) ;
  - « glossaire 07/12 » : [`Constats_glossaire_2026-12-07.md`](Constats/Constats_glossaire_2026-12-07.md) ;
  - « officiel 07/12 » : [`Constats_officiel_2026-12-07.md`](Constats/Constats_officiel_2026-12-07.md) ;
  - « cohérence 08/12 » : [`Constats_coherence_2026-12-08.md`](Constats/Constats_coherence_2026-12-08.md) ;
  - « void 08/12 » (« void » → « néant ») : [`Constats_void_2026-12-08.md`](Constats/Constats_void_2026-12-08.md) ;
  - « majuscules 08/12 » : [`Constats_majuscules_2026-12-08.md`](Constats/Constats_majuscules_2026-12-08.md) ;
  - « audit 08/12 » : [`Constats_audit_restes_2026-12-08.md`](Constats/Constats_audit_restes_2026-12-08.md) ;
  - « textes périmés, lots 1-2 » : [`Constats_attention_2026-12-08.md`](Constats/Constats_attention_2026-12-08.md) ; « lots 3 à 5 » : `Constats_attention_*_2026-12-08.md` (vpesentinel, wallmounted, aur, lot5) ;
  - « opérations à l'article indéfini », « termes 08/12 », « encodage réparé » : [`Constats_termes_a_valider_2026-12-08.md`](Constats/Constats_termes_a_valider_2026-12-08.md).
- Nouvelle vérification (fin de lot, `Methode.md` étape 7) : l'ajouter ici, dans l'écran où elle se voit.

Repris de `Dette.md` §3 le 09/12/2026 (liste par famille du 27/11 au 08/12).

## 1. Chargement et rapport de traduction

- [ ] Chargement du pack en 1.7 (bloc `<v1.7>` de `LoadFolders.xml`) ; en 1.6 si elle est réinstallée (passage en 1.7, 06/12).
- [ ] `TranslationReport.txt` après chargement : listes refusées, clés introuvables ; pas d'erreur liée à `DFP_TextPatch`, pas de « Duplicate » nouveau (contrôles du 02-03/12).
- [ ] Écran de chargement : conseils officiels recopiés par Celsius (`tips.58` à `tips.88`) ; « Placement du monolithe du néant » de Loading Progress (Interface, 28/11 ; void, 08/12).

## 2. Démarrage d'une partie, scénarios, carte du monde

- [ ] Liste des scénarios : « Bibliothèque ancienne » (Progression Scenarios, ancient 07/12) ; « Clan nausicaen » (Outland - Toxic Forest, Biomes 27/11).
- [ ] LandingZone : fenêtres de recherche, préréglages, favoris (textes longs, boutons) ; Map Expander : fenêtre « Taille de la carte » (Biomes, 27/11).
- [ ] Carte du monde : 50 noms de points de repère de Vanilla Landmarks Expanded et mots `terrain_word` ; noms générés des vaisseaux ennemis, stations pirates et lieux de VGE2 (générateurs réordonnés pour le français : nom avant l'adjectif, « de » devant `[subject]`, deux règles `ship_prefix` vides ; accord des adjectifs et élision « de Alice » non garantis) (Odyssey, 29/11).
- [ ] Sites et quêtes de stèle de la faction « Vestiges des pionniers » (Aoba, textes 1.7, 06/12).
- [ ] Better Traders Guild : « navette des récupérateurs », « plateforme de contrebandiers » (Factions, 27/11).

## 3. Menu Architecte et bâtiments

- [ ] CeleTech : console et onglet Architecte (contrôles du 02-03/12).
- [ ] Anima Wood : meubles et murs « … en bois d'anima » ; Fortress Industrial : « … en béton armé », « … en béton préfabriqué » (Biomes, 27/11).
- [ ] « toit anti-vide » (VGE, Complementary Odyssey) ; « pavement en béton » ; Dubs Bad Hygiene Expanded « ancienne baignoire » (glossaire 07/12, cohérence 08/12, Colons 27/11).
- [ ] Museums : les 3 enseignes de nouveau traduites ; une partie sauvegardée avec le libellé anglais perd une fois son choix d'enseigne (Construction, 27/11).
- [ ] Noms des tonneaux de Brewery (contrôles du 02-03/12).
- [ ] [JPT] Open The Windows : noms des fenêtres (« baie vitrée ») et boutons « Ouvrir ou fermer », « Lumière », « Air », « Aération automatique » ; état « Fermée », « , mais aérée. » collé après « Fermée » (inclus le 09/12).
- [ ] Images traduites (09/12) : panneaux muraux de VFE Props and Decor (petit et grand marquage, ex. « ARMURERIE », « CAFÉTÉRIA », « QUAI », lisibilité des mots tassés comme « CLIMATISATION ») ; enseigne de bibliothèque en ruine d'Alpha Books (6 variantes au hasard, aucune ne doit rester en anglais : si une variante anglaise apparaît encore, le jeu mélange les dossiers de `Graphic_Random`).

## 4. Établis et recettes

- [ ] Talias Brewery avec Mushroom Beer : « faire fermenter du moût fongique en mushmost » (fût de fermentation), « préparer du moût fongique » (brasserie) ; sans Talias : « Boire du mushmost », fermentation au baril (Processor Framework) (Production, 27/11).
- [ ] VCE Stews : recettes « cuisiner un ragoût » (cohérence 08/12).
- [ ] Medical Expansion - Vaccines : recettes « fabriquer 5 … » et « par lots », « fiole » (Médecine 29/11, termes 08/12).

## 5. Onglet Santé et opérations

- [ ] Liste des opérations et barre de tâche du chirurgien : « installer un… », « retirer une… », « Installe un… », « Retire une… » ; féminins élidés (« une IA auxiliaire », « une armure sous-cutanée », « une oreille ») ; Alpha Implants « tripointes à distance » (opérations à l'article indéfini, 08/12).
- [ ] Grands singes (secundus, tertius, quartus) et grands lézards (griffes) (officiel, 07/12).
- [ ] « poing » des mains MSE2 (contrôles du 02-03/12) ; Integrated Implants : « (gauche) / (droit) » et « (droite) » au féminin (Médecine, 29/11).
- [ ] Vaccines : maladies inventées (Kindred-Dick, Hansen-Kampff, Voight-Bernstein = nom propre seul ; « fièvre de New Resch », « oripathie » ; necroa inchangé) ; objets « vaccin (X) », « nanovaccin (X) », « archovaccin (X) » ; ordre de `TargetA` / `TargetB` dans l'ordre d'administration ; noms provisoires des recherches (« immunologie de base »…) (Médecine, 29/11).
- [ ] More Useful Injection : noms « potentiel : … » en minuscules (Médecine, 29/11).
- [ ] Spacer Pack 2 : blessure « arrachement » (skipwound, raccourci) (Équipement, 28/11).

## 6. Fiches d'information (objets, créatures, armes, véhicules)

- [ ] Fiche d'un mécanoïde : stats EBSG « mécas × / + », lignes « Décalage par rapport au méchanitor » / « Facteur du méchanitor » (contrôles du 02-03/12).
- [ ] Jauges des tourelles : « Nombre de tirs avant le changement du canon », « Chemfuel » (officiel, 07/12) ; Sunset Technology 3 : panneau des modules de tourelle, noms internes des armes de tourelle (`Gun_XYH155_cy`…) laissés tels quels (Équipement, 28/11).
- [ ] Noms d'armes d'Ancient Urban Ruins dans la fiche et le journal de combat (textes périmés, lot 4, 08/12) ; « sans douille » (Caseless) dans DMS Expedition et Cinders (Aoba, 27/11).
- [ ] Noms des armes uniques et des armes conscientes (contrôles du 02-03/12) ; arme unique au trait « inscriptions du néant » (VWE : « … du néant ») (void, 08/12) ; Better Traders Guild : trait « incrusté d'argent » dans le nom des armes (Factions, 27/11).
- [ ] More Persona Traits : phrase des effets à l'impact (« À l'impact, l'arme Bladelink a {0} de chance de {1} {2}{3}. », morceaux « augmenter … chez », « le porteur / la cible ») ; noms d'armes Bladelink générés (règles officielles reprises, ajouts du mod en « [verber] de [noun] ») (Équipement, 28/11).
- [ ] Méchas DMS nommés en minuscule dans les fiches (« arquebusier », « noctule ») (Aoba, textes 1.7, 06/12).
- [ ] Descriptions sur deux paragraphes de Wall-mounted Turrets ; couleurs `<color>` des descriptions de sacs de Spacer Pack 2 ; lignes « Équipage / Carburant » colorées des descriptions RimThunder (UH-60, CH-53E, C-130) (Équipement 28/11, glossaire 07/12).
- [ ] Outland - Toxic Forest : noms et pluriels des animaux (« oiseaux-chevaux », « écureuils-renards »), plantes « toxi… », plats détox (Biomes, 27/11).
- [ ] Hacking Expansion : statistiques de la cybercapsule (Équipement, 28/11) ; Celsius : stat « seuil d'inflammation » (raccourci) (Interface, 28/11).
- [ ] Véhicules : « boîte de transmission » dans les composants des véhicules DMS (cohérence 08/12) ; VVE Secondary Weapons : arbre d'améliorations d'un véhicule (contrôles du 02-03/12), trois descriptions de mitrailleuses latérales sans la citation de chanson (Véhicules, 28/11).

## 7. Boutons, gizmos et infobulles

- [ ] WVC Work Modes : bouton « travail des mécas » (18 caractères) dans la barre du bas (audit, 08/12).
- [ ] Capacités psychiques : libellés de plus de 22 caractères (limite du bouton) ; invocations de VPE Horaxian (« invoquer une horde d'horreurs métalliques », 41 car.) dans l'infobulle du pouvoir ; voies VPE sentinel renommées (Anima, Biohazard, Luminis ; « éclipse photophage » en condition et en météo) ; capacités renommées de Neurophage (Psycasts 28/11, textes périmés 08/12).
- [ ] VPE Arknights, Oripathy, Ragnarok Online : noms d'opérateurs et compétences latines de RO gardés ; préfixes « Talent 1 : », « Passif : » ; libellés de capacités longs gardés comme les autres voies (« Talent : restructuration non destructrice », « monde des ténèbres : oripathie ressuscitante ») ; statistiques abrégées (ATQ, VIT. ATQ, DÉF, PV) (Psycasts, 30/11).
- [ ] « Tir d'efficacité. » des tourelles VVE (textes périmés, lots 1-2, 08/12).
- [ ] Gérondif « utilise » dans la barre d'info du colon (DMS, Fortifications, RimThunder, CeleTech) (cohérence 08/12).
- [ ] Obelisk Control : boutons « Stabiliser... » / « Détruire... », compteur « Balises à fragment reliées : x/4 », délai de réactivation ; Cosmic Monoliths : « arrêter / activer l'autotéléportation » (sur deux lignes ?) (Anomaly, 28/11).
- [ ] Hacking Expansion : « Choisir le résultat de l'extraction », « Désigner pour extraction » (Équipement, 28/11).
- [ ] Allow Tool : « Transporter en urgence », « Achever », « Couper le mildiou » ; Bed Ownership Tools : lits communs, « Épingler », groupes d'attribution, repos de la mort automatique (Interface, 28/11).
- [ ] Simple Sidearms : gizmo « Armes » (sur deux lignes avant) ; Way Better Romance : bouton « Aventure » (Colons, 27/11).
- [ ] Aoba : boutons de recharge des plaques (`refillVerbKey`, `{0}` laissé nu : vérifier le rendu) (textes 1.7, 06/12).
- [ ] Véhicules : Vehicle Auto Parking (« Mémoriser », « Enregistrer la place. »), Sling Framework (« site d'héliportage », étapes d'héliportage), Spacer Vehicles (« char Superchief (bêta) ») (Véhicules, 28/11).
- [ ] Call A Trader : libellés de la console avec « Plateforme des marchands orbitaux » (4 à 5 caractères de plus que la limite) (Factions, 27/11).
- [ ] Breeding Ritual : bouton « Se réunir pour la procréation » (Idéologie, 28/11).
- [ ] Permits Reexamined : licences « appeler des médecins », « appeler un traumatologue » (Factions, 27/11).
- [ ] VPE : noms des voies (empathe, chronopathe…), « portail » (skipdoor), golems (constructs), descriptions officielles de Royalty, Ideology et Anomaly reprises quand VPE les recopie (Psycasts, 28/11).
- [ ] We Are United : menu « Proposer de rejoindre la colonie / les siens », bulles « Réussite / Échec\n{0} de chance » sur deux lignes ; Use Bedrolls : « Remballer le lit » (inclus le 09/12).

## 8. Onglets Travail, Recherche, Animaux, Emploi du temps

- [ ] Onglet Travail : recruteur de Hospitality « se lier d'amitié avec les visiteurs » (libellé, verbe, forme en cours) (glossaire 07/12) ; Allow Tool : colonne « Achever », « exécuteur » (Interface, 28/11).
- [ ] Onglet Recherche : recherches de ferny (Progression, 27/11) ; Aquariums : « nourrisseur automatique », « thermorégulation d'aquarium », nom du mod sans espace avant « ! » (Construction, 27/11).
- [ ] Research Commission : noms de recherche générés en français (onglet « Commandes », terminal, titres de quête « Contrat : … »), listes ajoutées (`Fields_Masculine`, `Fields_Feminine`, `Prefixes_Feminine`) lues sans erreur au rapport (Factions, 27/11).
- [ ] Animal Tab : filtres et colonne « dresseur » (Biomes, 27/11).
- [ ] Emplois du temps (Preset Work Schedules, Sleek Work Schedule Tab) : heures « {0}:00 » ; l'espace insécable devant « :00 » a été retirée à la main, à refaire si la typographie est relancée (Interface, 28/11).

## 9. Idéologie et rituels

- [ ] Rôles générés dans l'ordre français (Genomist : « [secondPart] [firstPart] », « Moissonneur de gènes ») ; rôles d'idéologie de Space Services (Idéologie 28/11, Odyssey 29/11).
- [ ] VVE : mèmes (récits au passé simple, `memeAdjective_Fem`), préceptes et pensées (« rage au volant », « aérophilie », « appel de la mer »), niveaux au masculin (Véhicules, 28/11).
- [ ] Styles en minuscules (« astronomie », « nautien », « érotique ») ; style « Abri ancien » de VTE Variations ; tatouages en minuscules (Idéologie 28/11, ancient 07/12, Colons 27/11).
- [ ] Onglet « rituels » de Do The Rituals Yourselves ; Waymakers : cérémonies « première pierre », « inauguration de la ligne » (nom du rituel entre guillemets) ; Breeding Ritual : lettres de fin de rituel (Idéologie, 28/11).

## 10. Fiche du colon, humeur et relations

- [ ] Childhood Backstories : titres féminins, descriptions accordées par `{PAWN_gender ? … }` (une colonie et un enfant de chaque sexe) (Biotech, 27/11) ; titres d'historiques modifiés (cueilleur, garde, ambulancier) (officiel, 07/12).
- [ ] Intimacy (With Euterpe, With Rosaline, Socio Butterfly) : pensées accordées, statistiques longues (« multiplicateur de fréquence des amourettes ») (Colons, 27/11).
- [ ] Way Better Romance : traits féminins (« hétérosexuelle », « asexuelle (hétéro) »), infobulles d'orientation accordées par `{0_gender ? … }` ; `WBR.Repulsion08` sans `{0_objective}`, voulu (Colons, 27/11).
- [ ] Better Pyromania : paliers du besoin « feu », description du trait ; Strides : noms des jalons et lettre du jalon ultime (Colons, 27/11).
- [ ] Trait « antivax » (`{PAWN_gender ? Il : Elle}`) (Médecine, 29/11) ; Pregnancy Attitude : « Avoir un bébé : {0} % » (30 caractères pour 26) (Médecine, 29/11).
- [ ] Humeur : « marqueurs d'enclos à proximité » (VME Memes) (cohérence 08/12) ; pensées de pollution de Mort's Ideology et paliers de laboratoire (Idéologie, 28/11).
- [ ] Coiffures d'Erin (« Erin's - coupe au bol », noms propres gardés) (Colons, 27/11).
- [ ] Improved Need Indicator : raccourci « afficher le détail… » (« afficher le détail du besoin au survol de sa jauge ») (Options > Commandes) (encodage réparé, 08/12).

## 11. Lettres, messages, quêtes et journal

- [ ] Achat d'un invité avec Hospitality et Storefront actifs : message « {colon} ({faction}) a acheté … pour … d'argent » (texte de Storefront, comme en anglais) ; sans Storefront : « Un membre de … a acheté … » (synchro des Keyed, 09/12).
- [ ] **Accord au genre dans la grammaire** (`RulePackDef`, `{RECIPIENT_gender ? … }`, confirmé par le code : `GrammarResolver.ResolveAllFunctions`, pas encore vu en jeu) : interactions de Romance on the Rim (« est resté·e un instant silencieux·se », « s'est endormi·e », « touché·e », « lui/elle aussi », formes « ·e »), éveil des Nés de la spirale (« rassuré·e »), interactions entre clones de Genderbending Corrupted Obelisk (`{INITIATOR_gender ? : e}`), journal de séduction d'Intimacy (« Émoustillé·e ») (toutes familles).
- [ ] Messages de mort accordés (« taillad… », électrocution) (officiel, 07/12).
- [ ] Quêtes : Better Beggars (à un et à plusieurs personnages, symboles `leLes`, `sPl`, `estSont`, `resterVerb`, `sesLeurs`, `{PAWNSALIVECOUNT_multiple ? … }` ; « mendiants poursuivis » ; lettres de trahison, de mort, d'arrestation) (Factions 27/11, contrôles 02-03/12).
- [ ] Quêtes Aoba : Ascension Megacorp, « raid d'avant-poste », prêt de colons (`slateRef` traduits à la main) ; lettres du groupe de boss (`DMS_Boss`, « Unité errante : [escortees0_label] ») ; traitement de documents (`[docType]`, `[docReason]`) (Aoba 27/11, textes 1.7 06/12).
- [ ] Orphanage and Daycare : longue description de la quête de garderie (`{lodgers0_gender ? un : une}`, `{asker_gender ? … }`) (Biotech, 27/11).
- [ ] Protocol Anomaly : rangs du syndicat (« exécuteur », « lieutenant des opérations »…), noms de quêtes réordonnés (« Signal de l'avant-poste », « Menace : les fanatiques »), lettres des quêtes d'invité ; Integrated Creepjoiners : lettres d'arrivée (« Un adolescent / Une adolescente approche »), noms sans article (« homme aux lames », « être aux crocs ») (Anomaly, 28/11).
- [ ] Void Universe : dialogues de fin, fenêtre de la console (échanges contre du plastacier) ; notes d'étude de l'obélisque dénaturé (Better Distress Call, Void Universe) (Anomaly 28/11, void 08/12).
- [ ] Lettres d'arrivée de Wander Joins Plus et Rescuee Joins Plus (« Passions : ») ; Dignified Departure (« a trouvé la mort », « {1} a accueilli {0} ») ; Intimacy : lettres de ponte et d'éclosion (Colons, 27/11).
- [ ] Repair Hubs : lettre de mutation (`{1}` retiré, « son corps ») (Construction, 27/11) ; Letter Permanent Injury : ordre `{2} de {0} {1}` (Médecine, 29/11).
- [ ] Récompenses de rituel : lettres de New Ritual Reward et More Ritual Rewards (Idéologie, 28/11).
- [ ] « capsules de largage » dans les lettres de VGE 2 ; messages de Vehicle Framework qui nomment le véhicule (`{0_labelShort}`) (glossaire 07/12, textes périmés 08/12).
- [ ] Odyssey : Holo-IA (sigles développés laissés en anglais, voix de chaque persona) ; formes « {0} » sans accord (« est en vol », « fait l'objet d'un remplacement automatique ») ; anglais fautif repris tel quel (label identique pour VGE_ShatteredAsteroid et VGE_GiantAsteroid, descriptions copiées de VGE_MechanoidInformationSpire, « board the gravjumper » traduit « aborder le vaisseau ennemi ») (Odyssey, 29/11).
- [ ] Comps du rituel de lancement de vaisseau (GravTech, Compact Workbenches, VGE) (contrôles du 02-03/12).
- [ ] Psycasts : 90 invocations de mechs de Mechanitor Sentinel (« Pirate une lointaine usine mécanoïde… ») (Psycasts, 28/11).

## 12. Réglages des mods (Options > Réglages des mods)

- [ ] EPOE Forked : réglages et conseils (contrôles du 02-03/12).
- [ ] Vehicle Framework (Progression) : « Sûr » dans les réglages de patch (cohérence 08/12).
- [ ] New Ritual Reward, Landing Zone (ancient 07/12) ; Caravan Item Selection Enhanced : boutons des réglages d'onglets (dépassements de 1 à 5 caractères) (Biomes, 27/11).
- [ ] RimForge : format `Libellé :Description` découpé sur `:` (espace insécable en fin de libellé) (Construction, 27/11) ; Power Priority : sans tirets longs (« Gestion de l'énergie : », « Délestés (critique : …) ») (Production, 27/11).
- [ ] Textes longs : Loading Progress, Modern Notifications, Pawn Editor (Interface) ; Sling Framework, VVE Raid (« RimThunder : reconstitution 39-45 ») (Véhicules) ; Psycasts² (paliers Éveillé / Éclairé / Illuminé / Transcendant, cartes d'éveil, fenêtres raccourcies) (Psycasts) ; Breeding Ritual, Genderbending Corrupted Obelisk, Void Universe, Intimacy (28/11).
- [ ] Fortified : compagnies de DMS Ancient Corps (« Équipe antichar ») affichées telles quelles, majuscule gardée ; sinon les passer en minuscule et retirer `Fortified.CompanyDef` de `$capsTypes` dans `Audit-Dette.ps1` (majuscules, 08/12).
- [ ] Giddy-Up : zones (glossaire, 07/12).
- [ ] Better Autocasting : mots-clés de noms de stockage (« enchant », « mend », « thrall », « construct ») gardés en anglais, le code les cherche tels quels (Psycasts, 28/11).
- [ ] RimSaves (fenêtre de sauvegarde : tri, aperçu, « Supprimer la sélection »), No Job Authors, Use Bedrolls, Raids For Me, Best Mix, Tending Takes Time : réglages traduits ; « {0} sélectionnées {1} » de RimSaves, sens de {1} non vérifié (inclus le 09/12).

## 13. Sans écran précis (à voir quand ça se présente)

- [ ] Progression : survol des recherches et des menus de ferny, rien de particulier (27/11).
- [ ] Visible Cybernetics et Integrated Implants : « An installed crafter appendage… » / « An installed extra Hellclaw Arm… » répétés par l'anglais dans des descriptions d'autres objets, traduit fidèlement (Médecine, 29/11) ; messages de mise à niveau modulaire (trois formulations dans trois mods).
- [ ] Marketable Craftsmanship : titres d'affiches encore en anglais, à traduire (`Dette.md` §4, décision du 06/12).
