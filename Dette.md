# Dette de traduction

Écarts aux règles de [`Conventions.md`](Conventions.md) dans les mods **déjà traduits** (`TranslationExtractTool\out\`), décisions et vérifications en attente, travaux prévus. Les nouvelles traductions doivent suivre les règles directement.

Ce fichier ne contient que **ce qui est ouvert** et les références durables. Ce qui est fait est dans [`Dette_historique.md`](Dette_historique.md) : corrections réappliquées, travaux d'outil terminés, vérifications en jeu. Les cas gardés volontairement sont dans [`Dette_gardes.csv`](Dette_gardes.csv).

Plan :
1. À reprendre (écarts restants)
2. Décisions en attente
3. À vérifier en jeu
4. Traductions et travaux prévus
5. Relevé et cas gardés volontairement
6. Vérifié dans le code

## 1. À reprendre

Aucun écart ouvert depuis les relectures des 22 et 24/11/2026 (`Dette_historique.md`) ; relevé complet relancé le 24/11 après les remplissages automatiques : 0 écart (973 mods, 70 543 entrées).

- **Harmoniser « mechanitor » en « méchanitor »** dans tous les mods. Forme officielle vérifiée le 30/11/2026 dans les archives françaises de Biotech : 130 « méchanitor » et 18 « méchanitors », 0 « mécanitor » (ma première lecture, « mécanitor », était fausse). Fray of the Fog, EBSG Framework, FSF Tweaks et Tweaks Galore l'utilisent déjà (corrigés) ; le glossaire est à jour. **Fait le 30/11/2026** : 351 entrées en anglais remplacées par « méchanitor » / « méchanitors » dans 47 mods (124 fichiers), « Exosuit mechanitor Praetor » devenu « Exosuit Praetor de méchanitor », « Mechanitor Genes » (sous-module EBSG) gardé ; règle ajoutée à `Audit-Dette.ps1` (flag « mechanitor » anglais et « mécanitor »). Les 69 entrées encore à `TODO` contenant « mechanitor » prendront la forme officielle à leur traduction.

## 2. Décisions en attente

- **Remplacer le message officiel des navettes** (mis de côté le 22/11/2026, décision de l'utilisateur). Nos 10 navettes de mods disent depuis le 22/11 « {0} peut de nouveau décoller. » (tournure neutre, Conventions §6, voir `Dette_historique.md`). L'officiel garde sa faute de genre sur sa propre navette (`PassengerShuttle`, Odyssey : « {0} est prêt à être lancé à nouveau. ») et sur le vaisseau gravitationnel (Keyed `GravshipReadyToLaunch`, nom choisi par le joueur). Remplacer l'officiel est possible : vérifié dans le code le 22/11/2026, pour une clé DefInjected comme pour une clé Keyed, le dernier fichier chargé l'emporte (`SetOrAdd`), et le pack est chargé après les DLC. Le jeu ajoute seulement une ligne « Duplicate … translation key » au rapport de traduction. Il faudrait un dossier du pack pour Odyssey (`ludeon.rimworld.odyssey`), qui n'existe pas encore dans `out\`.
- **Corriger les noms des armes uniques d'Odyssey** (relevé le 27/11/2026, mis de côté par l'utilisateur ; si c'est fait : dans `FrenchPack_Odyssey`). La traduction officielle du générateur `NamerUniqueWeapon` (`RulePacks_Namers_UniqueWeapons.xml`) écrit l'article en dur devant un nom dont le genre est inconnu : `[badass_concept] du [weapon_type]`, `Le [weapon_type] de [badass_concept]`, `[ANYPAWN_nameIndef] du [weapon_noun]` (contresens en plus : l'anglais dit « l'arme de X »), `Le [badass_concept] de [ANYPAWN_nameIndef]`. Résultats : « Douleur du arc à poulies » (VWE, vu en jeu), « Justice du carabine », « Le douleur de … ». Toutes les armes uniques sont touchées, vanilla comprises : `[weapon_type]` est un des `namerLabels` de l'arme, tiré au hasard (`CompUniqueWeapon`), et l'officiel en a des féminins (« carabine », « mitrailleuse », « arme de guerre »). Ses règles `badass_adjective_feminine` et `badass_noun_feminin` ne sont appelées par aucune règle. Contrairement aux navettes, **un fichier du pack ne peut pas remplacer cette traduction** (vérifié dans `DefInjectionPackage` le 27/11/2026) : `rulesStrings` est une liste traduite en entier, ajoutée par `Dictionary.Add`, et la traduction des DLC est chargée avant ; la nôtre lèverait une erreur de clé en double et le fichier serait abandonné. Les clés indexées sont refusées (« Replacing the whole list and individual elements… »), et un patch XML est écrasé par l'injection. Il faudrait du C# (sans Harmony) : au démarrage, en français, réécrire ces règles sans article : `[weapon_type] de [badass_concept]`, `[weapon_noun] de [ANYPAWN_nameIndef]`, `[badass_concept] de [ANYPAWN_nameIndef]`, en gardant `[weapon_noun] [weapon_adjective]`. Restent l'accord des adjectifs (« carabine maudit », déjà le cas dans l'officiel) et « de Alice » devant une voyelle. Les noms déjà générés sont enregistrés dans la sauvegarde et ne changent pas (Unique Weapons Unbound permet de renommer). À signaler aussi aux traducteurs de l'officiel.
- **Majuscule après « : » dans les textes générés** (236 règles : Alpha Memes 50, Ship HoloAI 35, Romance on the Rim 34…) : le jeu met une majuscule après `:` (`Conventions.md` §7). Reformuler la jonction ; méthode à proposer avant de traiter en masse. Alpha Books déjà corrigé.
- **Conflit Keyed Hospitality / Hospitality: Storefront** (`GuestBoughtItem`, `GuestTookFreeItem`, anglais différent) : la synchro ne règle ces conflits que pour les DefInjected. Étendre aux Keyed, ou désigner un gagnant dans `Inventaire\Priorites_cles.csv`.
- **Pick Up And Haul** : deux mods au même packageId `mehni.pickupandhaul` ; le jeu charge « Continued » (3829549663), l'inventaire pointe sur l'original. Extraire par chemin en attendant ; choix du dossier à régler dans l'inventaire.
- **Français embarqué de mauvaise qualité** (constat du 02/12, `Constats\Constats_FR_embarque_2026-12-02.md`, « Pistes ») : inclure dans le pack les 11 mods « mauvais » (275 textes) ; PR groupée chez Mlie (travail en cours dans `D:\Jeux\Rimworld\PR\`) ; RimPacts (signaler à l'auteur ou inclure) ; règle de qualité à ajouter à `Inventaire\README.md`.

## 3. À vérifier en jeu (utilisateur)

Liste par famille traduite, à cocher après déploiement (`Deploy-Mod.ps1`, action de l'utilisateur). Une vérification faite passe dans `Dette_historique.md` (« Historique des vérifications en jeu »). Contrôle de départ, pour toutes les familles : `TranslationReport.txt` après chargement (listes refusées, clés introuvables), puis survol des menus de chaque mod.

- **Restes des contrôles du 02 et du 03/12/2026** (détail : [`Constats\`](Constats/README.md)) :
  - EPOE Forked (réglages, conseils), VVE Secondary Weapons (arbre d'améliorations d'un véhicule), fiche d'un mécanoïde (stats EBSG « mécas × / + », lignes « Décalage par rapport au méchanitor » / « Facteur du méchanitor »), console et onglet Architecte de CeleTech ;
  - comps du rituel de lancement de vaisseau (GravTech, Compact Workbenches, VGE), « poing » des mains MSE2, noms des tonneaux de Brewery ;
  - noms des armes uniques et des armes conscientes ; quête « mendiants poursuivis » de Better Beggars ; interaction de Romance on the Rim (formes « ·e ») ;
  - `TranslationReport.txt` : pas d'erreur liée à `DFP_TextPatch`, pas de « Duplicate » nouveau.
- **« ancient » → « ancien » du 07/12/2026** (45 textes, [`Constats_ancient_ecartes_2026-12-07.md`](Constats/Constats_ancient_ecartes_2026-12-07.md)) : noms des scénarios « Bibliothèque ancienne » (Progression Scenarios), réglages de New Ritual Reward et de Landing Zone, style « Abri ancien » de VTE Variations.
- **Glossaire du 07/12/2026** (76 textes, [`Constats_glossaire_2026-12-07.md`](Constats/Constats_glossaire_2026-12-07.md)) : « toit anti-vide » (VGE, Complementary Odyssey) ; recruteur de Hospitality « se lier d'amitié avec les visiteurs » (libellé, verbe et forme en cours dans l'onglet Travail) ; lignes « Équipage / Carburant » colorées des descriptions RimThunder (UH-60, CH-53E, C-130) ; « capsules de largage » dans les lettres de VGE 2 ; zones de Giddy-Up.
- **Cohérence entre mods du 08/12/2026** (environ 105 textes, [`Constats_coherence_2026-12-08.md`](Constats/Constats_coherence_2026-12-08.md)) : gérondif « utilise » dans la barre d'info du colon (DMS, Fortifications, RimThunder, CeleTech) ; « boîte de transmission » dans les composants des véhicules DMS ; « Sûr » dans les réglages de patch de Vehicle Framework (Progression) ; recettes « cuisiner un ragoût » (VCE Stews) ; « pavement en béton » ; humeur « marqueurs d'enclos à proximité » (VME Memes).
- **« void » → « néant » du 08/12/2026** (11 textes, [`Constats_void_2026-12-08.md`](Constats/Constats_void_2026-12-08.md)) : notes d'étude de l'obélisque dénaturé (Better Distress Call, Void Universe) ; « Placement du monolithe du néant » à l'écran de chargement (Loading Progress) ; nom d'une arme unique au trait « inscriptions du néant » (VWE : « … du néant »).
- **Majuscules du 08/12/2026** ([`Constats_majuscules_2026-12-08.md`](Constats/Constats_majuscules_2026-12-08.md)) : compagnies de Fortified (DMS Ancient Corps, « Équipe antichar ») : vérifier qu'elles s'affichent telles quelles (majuscule gardée) ; sinon les passer en minuscule et retirer `Fortified.CompanyDef` de `$capsTypes`.
- **Derniers points de l'audit du 08/12/2026** ([`Constats_audit_restes_2026-12-08.md`](Constats/Constats_audit_restes_2026-12-08.md)) : bouton « travail des mécas » de WVC Work Modes (18 caractères), vérifier qu'il tient dans la barre du bas.
- **Textes périmés, lots 1 et 2 du 08/12/2026** ([`Constats_attention_2026-12-08.md`](Constats/Constats_attention_2026-12-08.md)) : invocations de VPE Horaxian devenues longues (« invoquer une horde d'horreurs métalliques », 41 car.), vérifier qu'elles tiennent dans l'infobulle du pouvoir ; « Tir d'efficacité. » des tourelles VVE.
- **Textes périmés, lots 3 à 5 du 08/12/2026** (constats `Constats_attention_*_2026-12-08.md`) : nouveaux noms des voies VPE sentinel (Anima, Biohazard, Luminis ; « éclipse photophage » en condition et en météo), noms d'armes d'Ancient Urban Ruins dans la fiche d'info et le journal de combat, messages de Vehicle Framework qui nomment le véhicule (`{0_labelShort}`), capacités renommées de Neurophage.
- **Alignement sur l'officiel du 07/12/2026** (583 textes, [`Constats_officiel_2026-12-07.md`](Constats/Constats_officiel_2026-12-07.md)) : jauges des tourelles (« Nombre de tirs avant le changement du canon », « Chemfuel »), onglet Santé des grands singes (secundus, tertius, quartus) et des grands lézards (griffes), messages de mort accordés (« taillad… », électrocution), titres d'historiques modifiés (cueilleur, garde, ambulancier).

- **Toutes familles : accord au genre dans la grammaire** (`RulePackDef`, `{RECIPIENT_gender ? … }`) : confirmé par le code (`GrammarResolver.ResolveAllFunctions`), pas encore vu en jeu. Interactions de Romance on the Rim (« est resté·e un instant silencieux·se », « s'est endormi·e », « touché·e », « lui/elle aussi ») et éveil des Nés de la spirale (« rassuré·e »), à confirmer quand ils se présentent.
- **Progression** (étape 1, 27/11/2026) : rien de particulier, non vu en jeu ; survol des recherches et des menus de ferny.
- **Aoba** (étape 1, 27/11/2026) : Ascension Megacorp, descriptions des quêtes « raid d'avant-poste » et prêt de colons (`slateRef` à bloc `<rulesStrings>` traduits à la main, forme officielle imbriquée) ; « sans douille » (Caseless) dans DMS Expedition et Cinders. Textes 1.7 (06/12/2026) : faction hostile renommée « Vestiges des pionniers » (noms des sites et des quêtes de stèle), lettres du groupe de boss (`DMS_Boss`, « Unité errante : [escortees0_label] »), quête de traitement de documents (`[docType]`, `[docReason]`), boutons de recharge des plaques (`refillVerbKey`, `{0}` laissé nu : vérifier le rendu), méchas nommés en minuscule dans les fiches (« arquebusier », « noctule »).
- **Biotech** (27/11/2026) :
  - Childhood Backstories : titres féminins ajoutés, descriptions accordées par `{PAWN_gender ? … }` (une colonne et un enfant de chaque sexe) ;
  - Orphanage and Daycare : longue description de la quête de garderie (règles réécrites, `{lodgers0_gender ? un : une}`, `{asker_gender ? … }`).
- **Construction** (27/11/2026) :
  - RimForge : réglages au format `Libellé :Description` (le code découpe sur `:` ; espace insécable en fin de libellé, sans effet visible attendu) ;
  - Aquariums : noms raccourcis des projets de recherche (« nourrisseur automatique », « thermorégulation d'aquarium ») et nom du mod sans espace avant « ! » ;
  - Repair Hubs : lettre de mutation (`{1}` retiré, « son corps ») ;
  - Museums : les 3 enseignes de nouveau traduites (une partie sauvegardée avec le libellé anglais perd une fois son choix d'enseigne).
- **Production** (27/11/2026) :
  - Talias Brewery avec Mushroom Beer : recette « faire fermenter du moût fongique en mushmost » (fût de fermentation) et « préparer du moût fongique » (brasserie) ;
  - Mushroom Beer sans Talias : « Boire du mushmost », fermentation au baril (Processor Framework) ;
  - Power Priority : textes sans tirets longs (« Gestion de l'énergie : », « Délestés (critique : …) ») ;
  - Marketable Craftsmanship : titres d'affiches encore en anglais, à traduire (§4, décision du 06/12/2026).
- **Factions** (27/11/2026) :
  - Research Commission : noms de recherche générés en français (onglet « Commandes » de la fenêtre de recherche, terminal, titres de quête « Contrat : … ») ; le jeu doit lire les listes ajoutées (`Fields_Masculine`, `Fields_Feminine`, `Prefixes_Feminine`) sans erreur au rapport ;
  - Better Beggars : quêtes de mendiants à un et à plusieurs personnages (symboles d'accord ajoutés `leLes`, `sPl`, `estSont`, `resterVerb`, `sesLeurs`, expressions `{PAWNSALIVECOUNT_multiple ? … }`), lettres de trahison, de mort et d'arrestation ;
  - Wander Joins Plus et Rescuee Joins Plus : lettres d'arrivée (tournures neutres, « Passions : ») ;
  - Better Traders Guild : libellés raccourcis (« navette des récupérateurs », « plateforme de contrebandiers ») et trait « incrusté d'argent » dans le nom des armes ;
  - Call A Trader : libellés de la console avec « Plateforme des marchands orbitaux » (4 à 5 caractères de plus que la limite) ;
  - Permits Reexamined : licences « appeler des médecins », « appeler un traumatologue ».
- **Colons** (27/11/2026) :
  - Intimacy (With Euterpe, With Rosaline, Socio Butterfly) : pensées accordées par `{PAWN_gender ? … }`, journal de séduction (« Émoustillé·e »), lettres de ponte et d'éclosion, réglages ; statistiques longues (« multiplicateur de fréquence des amourettes ») ;
  - Way Better Romance : bouton raccourci « Aventure », traits féminins (« hétérosexuelle », « asexuelle (hétéro) »), infobulles d'orientation accordées par `{0_gender ? … }` ; `--check` signale `{0_objective}` retiré dans `WBR.Repulsion08`, voulu ;
  - Dignified Departure : lettres de voyage reformulées sans accord (« a trouvé la mort », « {1} a accueilli {0} ») ;
  - Strides : noms des jalons et lettre du jalon ultime ;
  - Better Pyromania : paliers du besoin « feu » et description du trait ;
  - coiffures d'Erin (« Erin's - coupe au bol », noms propres gardés) et tatouages en minuscules comme l'officiel ;
  - Dubs Bad Hygiene Expanded : « ancienne baignoire » ;
  - Simple Sidearms : titre du gizmo raccourci en « Armes » (affiché sur deux lignes avant).
- **Biomes** (27/11/2026) :
  - Anima Wood : meubles et murs nommés « … en bois d'anima » (adjectif de matériau distinct du bois) ; idem Fortress Industrial (famille Aoba) : « … en béton armé », « … en béton préfabriqué » ;
  - LandingZone : fenêtres de recherche, préréglages, favoris, réglages (textes longs ; libellés de boutons à surveiller) ;
  - Outland - Toxic Forest : noms et pluriels des animaux (« oiseaux-chevaux », « écureuils-renards »), plantes « toxi… », plats détox, scénario « Clan nausicaen » ;
  - Animal Tab : filtres et colonne « dresseur » ; Map Expander : fenêtre « Taille de la carte » ;
  - Caravan Item Selection Enhanced : boutons des réglages d'onglets (quelques dépassements de 1 à 5 caractères).
- **Ideologie** (28/11/2026) :
  - Breeding Ritual : bouton « Se réunir pour la procréation », lettres de fin de rituel, réglages (textes très longs) ;
  - New Ritual Reward et More Ritual Rewards : lettres des récompenses ; Waymakers : cérémonies « première pierre » et « inauguration de la ligne » (nom du rituel inséré entre guillemets) ;
  - générateurs de noms de rôles réécrits dans l'ordre français (Genomist : « [secondPart] [firstPart] », « Moissonneur de gènes ») ;
  - pensées de pollution (Mort's Ideology) et paliers de laboratoire ; styles en minuscules (« astronomie », « nautien », « érotique ») ; onglet « rituels » de Do The Rituals Yourselves.
- **Anomaly** (28/11/2026) :
  - Obelisk Control : boutons « Stabiliser... » / « Détruire... », compteur « Balises à fragment reliées : x/4 », délai de réactivation ;
  - Cosmic Monoliths : boutons « arrêter / activer l'autotéléportation » de la ceinture de téléportation (raccourcis, à voir sur deux lignes) ;
  - Void Universe : dialogues de fin (supra-esprit collectif mécanoïde, chef du culte), fenêtre de la console (échanges contre du plastacier), réglages ; textes traduits d'après le chinois d'origine (anglais approximatif) ;
  - Genderbending Corrupted Obelisk : interactions entre clones (accords `{INITIATOR_gender ? : e}`), réglages ;
  - Protocol Anomaly : rangs du syndicat (« exécuteur », « lieutenant des opérations »…), noms de quêtes réordonnés (« Signal de l'avant-poste », « Menace : les fanatiques »), lettres des quêtes d'invité ;
  - Integrated Creepjoiners : lettres d'arrivée (« Un adolescent / Une adolescente approche »), noms sans article (« homme aux lames », « être aux crocs »).
- **Equipement** (28/11/2026) :
  - More Persona Traits : phrase composée des effets à l'impact (« À l'impact, l'arme Bladelink a {0} de chance de {1} {2}{3}. », morceaux « augmenter … chez », « le porteur / la cible ») ; noms d'armes Bladelink générés (règles officielles reprises, ajouts du mod en « [verber] de [noun] ») ;
  - Hacking Expansion : boutons « Choisir le résultat de l'extraction », « Désigner pour extraction » (raccourcis), statistiques de la cybercapsule, lettres de raid et de satellite ;
  - Sunset Technology 3 : panneau des modules de tourelle, réglages ; noms internes des armes de tourelle (`Gun_XYH155_cy`…) laissés tels quels ;
  - Wall-mounted Turrets : descriptions sur deux paragraphes (corrigées à la main dans `out\`, l'import ne gardait que le premier) ;
  - Spacer Pack 2 : couleurs `<color>` des descriptions de sacs, blessure « arrachement » (skipwound, raccourci).
- **Interface** (28/11/2026) :
  - Allow Tool : raccourcis et désignateurs « Transporter en urgence », « Achever » (colonne de travail « Achever », « exécuteur »), « Couper le mildiou » ;
  - Bed Ownership Tools : lits communs, épinglage (« Épingler », raccourci), groupes d'attribution, repos de la mort automatique ;
  - Celsius : conseils officiels du jeu recopiés aux index `tips.58` à `tips.88`, stat « seuil d'inflammation » (raccourci) ;
  - emplois du temps (Preset Work Schedules, Sleek Work Schedule Tab) : heures « {0}:00 » (l'espace insécable ajoutée par `Fix-Typography.ps1` devant « :00 » a été retirée à la main ; à refaire si la typographie est relancée) ;
  - Loading Progress, Modern Notifications, Pawn Editor : textes longs des réglages et fenêtres.
- **Vehicules** (28/11/2026) :
  - VVE : mèmes (récits de fondation au passé simple, adjectifs avec forme féminine `memeAdjective_Fem` ajoutée comme l'officiel), préceptes et pensées (« rage au volant », « aérophilie », « appel de la mer »), libellés de niveaux harmonisés au masculin ;
  - VVE Secondary Weapons : trois descriptions (mitrailleuses latérales) citaient des paroles de chanson ; la citation a été retirée, seule la description technique est traduite ;
  - raccourcis : Vehicle Auto Parking (« Mémoriser », « Enregistrer la place. »), Sling Framework (« site d'héliportage »), Spacer Vehicles (« char Superchief (bêta) »), VVE Raid (« RimThunder : reconstitution 39-45 ») ;
  - Sling Framework, VVE Raid : textes longs des réglages et étapes d'héliportage.
- **Psycasts** (28/11/2026) :
  - VPE : noms des voies traduits (empathe, chronopathe…), « portail » (skipdoor), golems (constructs) ; descriptions officielles de Royalty, Ideology et Anomaly reprises quand VPE les recopie ;
  - Psycasts² (astryl) : paliers Éveillé / Éclairé / Illuminé / Transcendant, cartes d'éveil, fenêtres de réglages et d'équilibrage (titres raccourcis) ;
  - Mechanitor Sentinel : 90 invocations de mechs générées sur une même phrase (« Pirate une lointaine usine mécanoïde… »), noms officiels de Biotech, noms de mods tiers gardés ;
  - libellés de capacités : beaucoup dépassent 22 caractères (limite du bouton), raccourcis seulement pour les plus longs ; à vérifier à l'affichage ;
  - Better Autocasting : les mots-clés de noms de stockage (« enchant », « mend », « thrall », « construct ») restent en anglais, le code les cherche tels quels.
  - VPE Arknights, Oripathy, Ragnarok Online (30/11/2026, voies inactives de la série) : noms d'opérateurs et compétences latines de RO gardés, préfixes « Talent 1 : » et « Passif : » ; libellés de capacités longs gardés comme les autres voies (« Talent : restructuration non destructrice », « monde des ténèbres : oripathie ressuscitante ») ; vérifier l'affichage des statistiques abrégées (ATQ, VIT. ATQ, DÉF, PV).
- **Médecine** (ex-Implants, 29/11/2026) :
  - Medical Expansion - Vaccines : maladies inventées réglées le 29/11/2026 (Kindred-Dick, Hansen-Kampff, Voight-Bernstein = nom propre seul ; « fièvre de New Resch », « oripathie » ; necroa inchangé) ; objets « vaccin (X) », « nanovaccin (X) », « archovaccin (X) » ; recettes « fabriquer 5 … » et « par lots » ; noms provisoires des recherches (« immunologie de base »…) ; ordre de `TargetA` / `TargetB` dans l'ordre d'administration ; trait « antivax » dont la description utilise `{PAWN_gender ? Il : Elle}` ;
  - Pregnancy Attitude : « Avoir un bébé : {0} % » (30 caractères pour 26) ; Letter Permanent Injury : ordre `{2} de {0} {1}` de la lettre ;
  - Integrated Implants : accords « (gauche) / (droit) » et « (droite) » au féminin ; messages de mise à niveau modulaire (trois formulations dans trois mods) ;
  - Visible Cybernetics et Integrated Implants : l'anglais d'origine répète « An installed crafter appendage… » / « An installed extra Hellclaw Arm… » dans des descriptions d'autres objets, traduit fidèlement ;
  - More Useful Injection : noms « potentiel : … » en minuscules.
- **Réextractions du 27/11/2026** : `labelSocial` des pensées d'opinion accordés au genre (quand ils seront traduits).

- **Odyssey** (29/11/2026) :
  - noms de vaisseaux ennemis, de stations pirates, de lieux (VGE2) et de rôles d'idéologie (Space Services) : générateurs de noms réordonnés pour le français (nom avant l'adjectif, « de » devant `[subject]`, deux règles `ship_prefix` vides) ; accord des adjectifs et élision (« de Alice ») non garantis, à relire en jeu ;
  - Vanilla Landmarks Expanded : 50 noms de points de repère et mots du générateur `terrain_word` choisis par les agents ;
  - Holo-IA (Ship HoloAI) : développés des sigles laissés en anglais dans les descriptions, dialogues à la voix de chaque persona ;
  - Vaccins et mécanismes : formes « {0} » sans accord (« est en vol », « fait l'objet d'un remplacement automatique ») ;
  - textes anglais fautifs repris tels quels : label identique pour VGE_ShatteredAsteroid et VGE_GiantAsteroid, descriptions copiées (VGE_MechanoidInformationSpire), « board the gravjumper » traduit « aborder le vaisseau ennemi » ;
  - 65 `structureLayouts.N.pattern` de VGE2 (identifiants de cartes) exclus de l'extraction par `neverTranslate` (implicit-rules.json), VGE2 réextrait le 29/11 : plus que 1 151 entrées, toutes traduites ;

## 4. Traductions et travaux prévus

Les comptes rendus des familles terminées (jusqu'au 02/12/2026) sont dans `Dette_historique.md` §5 ; les constats et relais datés, dans [`Constats\`](Constats/README.md). Ne restent ici que les points ouverts qu'ils citent.

### Points ouverts des familles traduites

- **Termes choisis sans validation de l'utilisateur** (pas encore au glossaire) : Médecine (comptes rendus du 29/11 : « fiole », « nanorobots », « fournée », « vanométrique », noms de recherche de Vaccines, Hellsaw / Helldrill / Hellclaw en anglais) ; Odyssey (29/11) ; MMMM (« argilite », « vaccolithe », « acier céleste », « santé mentale », « haut-thrall ») ; Tweaks Galore (« lueur sombre », « souillé », « chasse à l'homme », « aplanir », « délai de réassort »…) ; FSF Tweaks (« ajustement », « chute du ciel », « initiative amoureuse », « gravats »…). Détail : `Dette_historique.md` §5.
- **Termes provisoires à confirmer avec la famille Vanilla Expanded** (insectes de VFE Insectoids 2 et « cuir durci » validés avec le lot B le 03/12) : « oculien » (VRE ; « phytokin » validé avec le lot C le 03/12) ; « créature de chair » (fleshling) et « renseignements » (intel) ; passions de Vanilla Skills Expanded fixées avec Alpha (à reprendre telles quelles) ; niveaux de préceptes d'Alpha Memes à recouper avec l'officiel d'Ideology.
- **`TODO` de mods traduits, à reprendre avec la traduction de leur mod** : formes féminines de traits (86, dont 53 dans Vanilla Traits Expanded) ; `scenario.name` / `description` (40, `--fill-tm` les remplit à la traduction du libellé) ; `labelSocial` des pensées d'opinion (accord au genre comme l'officiel) ; textes de quête profonds. Mods signalés à part : `chrisb.craftablegravcoremechhips` (34 `TODO` antérieurs), `sunsetmoderteam.sunsettechnology3` (`cooldownEndedMessage` à « true », à vérifier). État par mod : `Status-Translations.ps1 -Detail`.
- **Titres d'affiches de Marketable Craftsmanship à traduire** (décision de l'utilisateur du 06/12/2026, qui revient sur celle du 27/11 : les laisser en anglais) : les deux générateurs `TlenoArtUtility_Utility` et `TlenoArtDescription_ArtPoster` (`DefInjected\RulePackDef\RulePacks_ArtNewTleno.xml`, listes `TlenoArt_Ut_*` / `TlenoArt_ArtPoster_*`). Mots, suffixes et jeux de mots anglais : réécrire la grammaire en français (accords, place de l'adjectif) plutôt que traduire mot à mot ; proposer la forme à l'utilisateur avant la traduction complète. Les titres sont figés dans la sauvegarde (titre d'œuvre d'art) : `Priorite-Traductions.ps1` les classe en « Noms et textes générés ».
- **Lot des priorités du 06/12/2026** (feuille `TranslationExtractTool\feuilles\todo_lot_20261206_rempli.txt`, 900 entrées importées dans 65 mods) : 20 petits mods traduits en entier, reprises de 20 entrées au plus, et seulement les textes figés dans la sauvegarde de Beasts, Aoba Framework, Shadow Slave Psycasts et Vanilla Ranching Expanded (le reste de ces quatre mods est encore à `TODO`). Restes :
  - Control Spine (`riko.controlspine`) : les 8 archives (32 entrées) laissées de côté, décision de l'utilisateur du 06/12/2026 ;
  - termes choisis sans validation (pas au glossaire) : missiles de l'Aoba Framework (« radar de conduite de tir », « radar de veille », « centre de commandement de frappe », « miroir acoustique », « rampe de lancement », « plateforme maritime », « solution de tir », « brouilleur ») ; Beasts (« têtard claqueur », « crapelet » pour froglet, « scarabée cercueil-de-fer », « goldiloxes ») ; Ranching (« crise de colère animale », « combat de dominance ») ; noms d'opérations de `FFF_NamerStrikeMission` réécrits en « Opération [nom] [complément] » (compléments invariables : « de fer », « pourpre », « du tonnerre »…) ;
  - anglais fautif : `VTE.HasDestroyedItem` écrit `{PAWN_pronon}` (faute du mod, notre texte utilise `{PAWN_pronoun}`, `--check` le signale) ; `DMS_AMO_Beast.description` vaut « TODO » en anglais ;
  - outil : les champs de Fortified lus par `ReadinessUtility.KeyOrText` / `HuntdownDef.TextOrKey` contiennent une clé Keyed (`DMSAC_CompanyRaid`…) ; `FieldUsage.cs` ne les reconnaît pas et les extrait comme du texte. Remplis avec la clé elle-même (66 entrées d'Ancient Corps) ; à exclure de l'extraction.
- **Laissés à `TODO` à dessein** (ne pas compter comme dette ; liste lue par `Priorite-Traductions.ps1` : `Inventaire\Textes_gardes.csv`) : noms réels d'Ultimate Colonist Name Generator, 2 entrées sans anglais de Celsius / CorpseInfo, noms inventés des Délaissés et de The Gilded Spiral ; noms propres des fichiers de mots de VFE Classical (noms, villes), VFE Medieval 2 (noms médiévaux et nordiques) et VFE Pirates (noms des Junkers).
- **Textes encore en anglais qui attendent un autre travail** (constat du 03/12, point D ; VTE Variations traduit avec le lot H le 05/12/2026, voir `Dette_historique.md`) : cycles aging / beauty / immunity / tough / voice de BioSculptingPlus (`mlie.biosculptingplus`), extrait par une autre session, pas encore dans le pack.

### Passage du pack en 1.7 (après la famille Vanilla Expanded)

**En cours depuis le 06/12/2026.** Décision de l'utilisateur : le pack déclare 1.6 et 1.7, la traduction 1.6 reste telle qu'elle était. Fait : `T` déplacé dans `<famille>\1.6\T` (bloc `<v1.6>` figé), synchro adaptée (`$GameVersion = '1.7'`, sortie `<famille>\1.7\T`), synchro complète (copie de départ de la 1.7 = état 1.6 de `out\`). Inventaire 1.7 fait le 06/12/2026 (scanner et `New-Inventaire.ps1` lisent la version dans `Version.txt` ; mesures 1.6 gardées dans `work\mesures_1.6`) : 23 mods ajoutés à `Families.json` (familles validées par l'utilisateur dans `Choix_familles.csv` : Apex Mechanoids → Biotech, Floor-Mounted Fuel Tanks → Odyssey, Vanilla Ranching Expanded → VanillaExpanded…), 4 anciens VFE (1.4/1.5) exclus, Go Explore! inclus (français embarqué 1.7 relu, pas de dépôt pour une PR). Reste : réextraction de tous les mods de `out\` en 1.7 (sans `--fresh`), `New-Officiel.ps1` et nouveau relevé `--calibrate` en 1.7, tri des `ATTENTION` / `TODO` / `OBSOLETE` par lots de famille, nouveaux mods et Taktikmagier ci-dessous. **À vérifier en jeu** : chargement du pack en 1.7 (bloc `<v1.7>`) ; en 1.6 si l'utilisateur la réinstalle.

Décision de l'utilisateur du 06/12/2026 : finir VE en 1.6 (extractions de `out\` faites en 1.6 le 05/12), puis passer le pack en 1.7. Le jeu installé est de nouveau en 1.7.5028 depuis le 05/12 10:24 : une réextraction lancée avant le passage lirait les dossiers 1.7 (à éviter, ou réinstaller la 1.6).

- **Nouveaux mods actifs hors inventaire** (relevé du 06/12, liste de jeu du 05/12) : 14 mods, presque tous 1.7 seulement. À intégrer au passage par `New-Inventaire.ps1` (scan complet). À traduire : DMS Synthriada (`cephalopod.deadmanswitch.synthriada`, environ 800 textes, famille Aoba), Mechanoid Hive Style (culture « serial number » et générateur de noms : lettres grecques et noms de modèles, à garder tels quels ?), Giddy-Up 2: Take Flight, Huge/Small Mech Charger (français embarqué, à mesurer), et les Keyed de Auto Resource Permit, Pawn Depth Order, Universal Mech Analysis, Dynamic Weapon Cooldown (`pixelbirb.dwc`, remplace Configurable Dynamic Weapon Cooldown), No One Left Bleeding, Mech Group Rename & Caravan List. Remplacement : Enemy Mobile Dragoon Restored [1.7] (`rhodacordex.enemy.mobiledragoon.restored17`) au lieu de la version 1.6 (même contenu). Rien à traduire : Synthetic Gravship Crew, Fortifications Industrial Fix, Noble and Psycaster Furniture Styles Morbid. Aucun n'a de fichier de mots.
- 19 mods inventoriés ne sont plus actifs (Talias Brewery, Vanilla Genetics Expanded, Gravship Fleet, Progression: Genetics…) : gardés dans les packs (publiés).

### Images et fichiers de mots

Relevé du 21/11/2026, `Inventaire\Traductions_tierces_modifications.csv`.

- **N° 1, images traduites** : traduire les 52 panneaux muraux (`DecalWord*`) de Vanilla Furniture Expanded - Props and Decor. Synchro prête depuis le 21/11/2026 : `out\<packageId>\Textures\` est copié au même chemin dans `T\<code>\Textures\` (dossier déjà chargé par `IfModActive`), `-Only <packageId>` pour un seul mod. **Fichiers d'essai en place** : les 52 images d'origine sont dans `out\vanillaexpanded.vfepropsanddecor\Textures\Things\Building\Decals\` (donc dans le pack), à remplacer par les images traduites. Autres images à texte des mods actifs : liste de candidats produite par `TextureTextScan\` (OCR, à relire). Revue de l'utilisateur du 21/11/2026 sur les 280 candidats : à traduire en plus, l'enseigne de bibliothèque d'Alpha Books (`sarg.alphabooks`, `Textures/Things/Building/ABooks_LibrarySign/`, `Graphic_Random` : 5 variantes sur 6 portent le mot, A « library », C, E, F « LIBRARY », D « Town Library » ; B n'a que des livres). Le reste est du bruit ou acceptable en anglais (logos, marquages, titres, captures d'aide).
- **N° 6, fichiers de mots** : **outil et synchro prêts le 21/11/2026** (README de l'outil, « Fichiers de mots »). Les `.txt` sont extraits dans `out\<packageId>\Languages\French\Strings\` (`TODO // EN: mot`), `rulesFiles` est extrait pré-rempli avec l'anglais, la synchro copie les `.txt` sans `TODO` au même chemin. Tous extraits au 27/11/2026 : 17 mods dans `out\` (VBE, Fer'Liebor, VE Social Interactions, VFE Medieval 2, VFE Classical, VFE Pirates, VQE…, Research Commission). Research Commission (`mrk.researchcommission`, 306 mots : préfixes, mots centraux, domaines des noms de recherche générés) : l'ordre anglais « [rc_prefix] [rc_core] [rc_field] » est à réordonner dans ses `rulesStrings` (encore à `TODO`) et les listes à découper pour l'accord, termes à proposer. Pas de traduction : `hol.ultcolnames` (prénoms, noms de famille et surnoms réels par pays, 182 500 lignes, Conventions §1 ; fichiers retirés de `out\`, une réextraction les recrée : les supprimer à nouveau) ; VFE Empire et VFE Core n'ont pas de fichiers de mots en 1.6. VBE réglé le 04/12/2026 (voir `Dette_historique.md`) : listes de compétences et règles de titres inutilisées en 1.6, anglais recopié.

## 5. Relevé et cas gardés volontairement

**Relevé** : `Audit-Dette.ps1` (lecture seule de `out`, écrit `Inventaire\work\Dette_releve.csv`, Claude peut le lancer). Il relève sur toutes les entrées traduites :
- syntaxe : raccourcis non développés (`§`, `}P{`), `{X_gender ? …}` sans `:`, accolades et crochets non appariés, `S'[X_pronoun]`, `[X_objective] a`, `TODO` dans un texte ;
- termes : « vie-morte », « stellique », « cataphractaire », « pion », « méca(s) », « méchanitor », « mécha » hors famille Aoba, message des navettes au masculin, tiret long ;
- majuscule initiale d'un `label` (hors types affichés tels quels, Conventions §2) ;
- descriptions de recherche à l'infinitif, `jobString` au nom ;
- accord au genre : participe après un symbole de colon sans `{X_gender ? …}` ;
- PawnKind : pluriel identique au singulier, féminin identique au masculin ;
- scénarios (07/12/2026, après des erreurs vues en jeu) : nom en minuscule (`label`, `scenario.name` : la liste les affiche tels quels, officiel « Atterrissage forcé ») ; `scenario.name` différent de `label` ;
- termes lus dans l'anglais (commentaire `EN:`) : « void » traduit « vide » (officiel Anomaly : « néant » ; le vide spatial reste « vide » : anglais qui parle de l'espace et symboles de gènes ignorés depuis le 08/12) ; « méca » non signalé dans un mod où le glossaire le valide (neurofibre méca, EBSG) ;
- glossaire (07/12/2026) : un terme de plusieurs mots de `Glossaire.csv` (validé ou officiel) apparaît dans l'anglais, mais son terme français manque dans la traduction (comparaison par radical, pluriel et féminin admis). Une ligne ne vaut que pour les mods de sa colonne `mods` ; Core, DLC ou colonne vide : partout. Les termes d'un seul mot (« layer », « tile », « make ») sont écartés : trop de sens selon le mod (826 pistes sur 4 mods à l'essai). Cas d'origine : « The Debt Squad » validé « L'Escouade endettée » le 27/11 mais traduit « L'Escouade de la dette », « void touched » traduit « touché par le vide ». Les noms de la colonne `mods` introuvables dans `Families.json` sont listés en fin de relevé : ces lignes ne sont pas contrôlées. Lignes contrôlées partout : colonne `portee` = `générique` (noms forgés de matériaux et ressources que d'autres mods reprennent : deepchem, astrofuel, vaccolithe, plastabéton… ; 21 lignes au 07/12, un seul mot admis ; pas les mots courants comme glass, sewage, prefab, faux positifs dans les descriptions) et lignes dont le français est égal à la colonne `officiel` ; pour elles un seul de leurs mots suffit (« capsules de récompense » pour *drop pods*), et une expression officielle plus longue traduite sans le terme est admise (*chemfuel powered generator* → « groupe électrogène »). Listes « a / de b » non appariables, `labelFemale*` (« brebis ») et alternatives « x ou y » traités à part ;
- ancient (07/12/2026, demande de l'utilisateur après « mercenaires antiques ») : « ancient » traduit « antique » ; « ancien » attendu (l'officiel dit « ancien » ~170 fois, « antique » ~20), sauf Antiquité (« grec antique », « Grèce antique », « à l'antique », culture antique), religions (« judaïsme antique ») et noms que l'officiel donne en « antique » (« Danger antique », « mercenaires antiques », « réverbère antique », lieux d'Odyssey : lus dans `Officiel.csv`) ; relevé traité le 07/12 (`Constats_ancient_ecartes_2026-12-07.md`) ;
- terme écarté (07/12/2026) : terme refusé dans une remarque du glossaire (« pas « … » », « jamais « … » », « « … » écarté »), relevé quand l'anglais contient le terme de la ligne ; un mot isolé seulement dans les textes courts ; pas dans les mods où une autre ligne valide ce mot (« mécha » de la série Aoba) ;
- officiel (07/12/2026) : même anglais court (≤ 60 caractères), même type et même champ qu'un texte d'`Officiel.csv` à une seule traduction, traduit autrement (accord et pluriel admis ; exclusions de `Remplissage_exclusions.csv`, choix du glossaire, conventions du pack : « mécha » Aoba, message des navettes, `debugLabel`, `ingest*String`, « Fuel ») ;
- cohérence entre mods (07/12/2026) : même libellé anglais court (≤ 40 caractères ; `label`, `labelShort`, `verb`, `gerund`…, sans texte officiel) du même type et du même champ, traduit autrement que dans la majorité des mods (au moins 2) ; « sans majorité » : variantes à égalité, toutes listées. Des sens différents restent possibles (« calandre » d'un véhicule, « patte » d'un robot) : à garder dans `Dette_gardes.csv`.

Relevé complet du 07/12/2026 après ces réglages : Officiel 654 (environ 250 textes distincts, dont 79 « Nombre de tirs avant le changement du canon », 24 « Choisissez qui doit l'analyser. », 20 `fuelLabel` « Carburant » au lieu de « Chemfuel », 18 « tailladé » sans accord, doigts des `BodyDef`), Glossaire 195, cohérence 13 + 151 sans majorité (52 groupes), Termes 97 (ancient 55, void 33), terme écarté 6 (2 « pion » d'échecs et 2 « Tout en… » : faux positifs à garder). Pistes à relire, rien n'est corrigé.

`Glossaire.csv` (07/12/2026) : 127 champs contenant « ; » (français, contexte, remarque) mis entre guillemets ; jusque-là leurs colonnes étaient décalées à la lecture (`Import-Csv`, `Csv.Split` de l'extracteur : 28 traductions tronquées pour `--fill-official`). Colonne `portee` ajoutée en fin de ligne.

Usage : `-Only '<packageId>,<Famille>'` après un lot (Methode.md, étape 6), relevé complet après un changement de règle ; `-IncludeKept` montre aussi les cas gardés ; `-AddToKept -KeptReason '…'` ajoute le relevé aux cas gardés (après relecture complète) ; `-PruneKept` retire les cas gardés qui ne sont plus relevés.

**Cas gardés** : [`Dette_gardes.csv`](Dette_gardes.csv) (`;`, UTF-8 BOM : point, décision, packageId, type, clé, valeur), ignorés par le relevé. Il remplace `Dette_mods.csv` (comptes par mod du 19/11, tous repris). Au 22/11/2026, 582 entrées, et le relevé complet ne remonte **aucun écart** :

| Point | Entrées | Raison |
|---|---|---|
| Formes des PawnKind | 402 | mécanoïdes et drones sans genre (relus le 21/11 avec la race de chaque PawnKind), épicènes (« mercenaire », « espadon », « bandit »), collectifs et pluriels invariables (« troupes de choc », « bernard-l'ermite », « artillerie »), races et animaux inventés |
| Majuscules des libellés | 149 | noms propres et de modèles (unités DMS, « Exosuit Praetor », « Rim of War »…), types affichés tels quels vérifiés dans le code (munitions d'Ancient Corps, approche de grossesse de VEF), affichage non vérifié (`AmmoSetDef` de CE, `MVCF.ModDef`, catégories de VFE Props, gravships de départ de VGE, tables de Stats, libellés d'interactions de Romance on the Rim). Les types affichés tels quels connus sont ignorés d'office par le script. |
| Accord au genre du colon | 15 | genre inconnu du texte (« Mon asservi est parti »), participe accordé à un autre nom, ou accord juste (« s'est demandé ») |
| Termes | 12 | « mécas » dans les noms de recherche de ProgressionLESS: Robotics : « mécanoïdes » dépasserait la limite de 26 caractères (règle Conventions §1) |
| Tiret long | 3 | « — » de tableau (Infocard+), modèle anglais de Fortified |
| Descriptions de recherche | 1 | infinitif sujet de la phrase (« Installer des tourelles… offre ») |

Détail des majuscules gardées avant le 22/11 et relecture globale : `Dette_historique.md`, point 4.

## 6. Vérifié dans le code (décompilation)

- `JobDef.reportString` (19/11/2026) : le jeu met la majuscule (`Pawn.GetJobReport()` et la file d'attente appellent `CapitalizeFirst()`). Les minuscules sont correctes.
- Libellés des interfaces propres aux mods (19/11/2026) : résultats dans Conventions §2, « Interfaces des mods ». À vérifier de la même façon pour tout nouveau type de def propre à un mod, avant de changer sa casse.
- `{X_gender ? … }` (22/11/2026) : résolu dans les textes formatés et dans les textes de grammaire quand le mod fournit les constantes du colon (`GrammarResolver.ResolveAllFunctions`, `RulesForPawn`).
- Clé en double (22/11/2026) : DefInjected et Keyed, le dernier fichier chargé l'emporte (`SetOrAdd`), avec une ligne « Duplicate » dans le rapport ; pour une liste entière, le fichier est abandonné.
- defName à point (22/11/2026) : la clé DefInjected est coupée au premier point (`path.Split('.')[0]` dans `DefInjectionPackage`), `<rep><path>` compris. Menus XML Extensions : chaque élément accepte `tKey`, `tKeyTip`, `tKeyMessage` et affiche le Keyed de la langue active s'il existe ; autres types : seul un patch qui remplace l'anglais est possible.
- defName commençant par un chiffre : clé écrite comme balise XML invalide, tout le fichier est rejeté ; l'outil écrit `<rep>` depuis le 24/11/2026. Essayé seulement hors du jeu (`matathias.empire`) : aucun mod de `out\` n'en a besoin.
- TKey des quêtes (24/11/2026) : `TKeySystem.BuildMappings` n'utilise que `TKeySystemHardcodedMapping` (Core et DLC) ; les attributs `TKey` des mods sont ignorés.
- Handles de liste (24/11/2026) : `TranslationHandleUtility.NormalizedHandle` met `_` devant une valeur toute en chiffres ; une clé `stages.1` est lue comme un rang.
- Traits au féminin (27/11/2026) : `TraitDegreeData.GetLabelFor(Gender)` renvoie `labelFemale` pour une colonne s'il est renseigné, sinon `label` (`labelMale` existe aussi, inutile : `label` est au masculin).
- Scénarios (27/11/2026) : `ScenarioDef.PostLoad` copie `label` et `description` dans `scenario.name` / `scenario.description` avant l'injection ; la liste des scénarios affiche ces champs, une traduction de `label` seule n'y apparaît pas. Même schéma pour `SkillDef.label` (copie de `skillLabel`).
- Defs générées (27/11/2026) : `PlayDataLoader` injecte les traductions (`InjectIntoData_BeforeImpliedDefs`) avant `GenerateImpliedDefs_PreResolve` ; recettes `Make_*`, terrains de roche, catégories de touches sont composés avec le Keyed et les libellés déjà traduits, sans clé à fournir.
- `TradeRequest.LetterTextFavorReceiver` (24/11/2026) : « Qui doit recevoir la faveur [asker_faction_royalFavorLabel]… » est la phrase officielle ; gardée telle quelle dans Trader Ships, Better Traders Guild et Alpha Crafts (décision de l'utilisateur).
- Worksites Expanded (`godsfathermixtape.worksitesexpanded`, 30/11/2026, signalé en jeu) : des textes sont écrits en dur dans `MiningOutpost.dll`, sans clé de traduction ni `Translate()`, et restent en anglais. Exemples : la description de faction des quêtes de sites (`QuestNode_GetMiningFaction`, `storeCorporateDescAs` → `[factionDescriptor]` : « … are widely considered consistently autonomous. They sell information… »), « {0} turrets remaining », « Caravan arrived at {0}… ». Gardé en anglais par décision de l'utilisateur ; signalé à l'auteur le 30/11/2026. Si le mod ajoute des clés, réextraire et traduire.

## Suivi

Quand un point est repris, le déplacer dans `Dette_historique.md` (« Déjà réappliqué ») avec la date ; une vérification en jeu faite va dans son « Historique des vérifications en jeu ». Ajouter au point 1 tout nouvel écart découvert sur l'existant après un changement de règle.
