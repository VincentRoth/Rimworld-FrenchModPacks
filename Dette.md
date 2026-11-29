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

## 2. Décisions en attente

- **Remplacer le message officiel des navettes** (mis de côté le 22/11/2026, décision de l'utilisateur). Nos 10 navettes de mods disent depuis le 22/11 « {0} peut de nouveau décoller. » (tournure neutre, Conventions §6, voir `Dette_historique.md`). L'officiel garde sa faute de genre sur sa propre navette (`PassengerShuttle`, Odyssey : « {0} est prêt à être lancé à nouveau. ») et sur le vaisseau gravitationnel (Keyed `GravshipReadyToLaunch`, nom choisi par le joueur). Remplacer l'officiel est possible : vérifié dans le code le 22/11/2026, pour une clé DefInjected comme pour une clé Keyed, le dernier fichier chargé l'emporte (`SetOrAdd`), et le pack est chargé après les DLC. Le jeu ajoute seulement une ligne « Duplicate … translation key » au rapport de traduction. Il faudrait un dossier du pack pour Odyssey (`ludeon.rimworld.odyssey`), qui n'existe pas encore dans `out\`.
- **Corriger les noms des armes uniques d'Odyssey** (relevé le 27/11/2026, mis de côté par l'utilisateur ; si c'est fait : dans `FrenchPack_Odyssey`). La traduction officielle du générateur `NamerUniqueWeapon` (`RulePacks_Namers_UniqueWeapons.xml`) écrit l'article en dur devant un nom dont le genre est inconnu : `[badass_concept] du [weapon_type]`, `Le [weapon_type] de [badass_concept]`, `[ANYPAWN_nameIndef] du [weapon_noun]` (contresens en plus : l'anglais dit « l'arme de X »), `Le [badass_concept] de [ANYPAWN_nameIndef]`. Résultats : « Douleur du arc à poulies » (VWE, vu en jeu), « Justice du carabine », « Le douleur de … ». Toutes les armes uniques sont touchées, vanilla comprises : `[weapon_type]` est un des `namerLabels` de l'arme, tiré au hasard (`CompUniqueWeapon`), et l'officiel en a des féminins (« carabine », « mitrailleuse », « arme de guerre »). Ses règles `badass_adjective_feminine` et `badass_noun_feminin` ne sont appelées par aucune règle. Contrairement aux navettes, **un fichier du pack ne peut pas remplacer cette traduction** (vérifié dans `DefInjectionPackage` le 27/11/2026) : `rulesStrings` est une liste traduite en entier, ajoutée par `Dictionary.Add`, et la traduction des DLC est chargée avant ; la nôtre lèverait une erreur de clé en double et le fichier serait abandonné. Les clés indexées sont refusées (« Replacing the whole list and individual elements… »), et un patch XML est écrasé par l'injection. Il faudrait du C# (sans Harmony) : au démarrage, en français, réécrire ces règles sans article : `[weapon_type] de [badass_concept]`, `[weapon_noun] de [ANYPAWN_nameIndef]`, `[badass_concept] de [ANYPAWN_nameIndef]`, en gardant `[weapon_noun] [weapon_adjective]`. Restent l'accord des adjectifs (« carabine maudit », déjà le cas dans l'officiel) et « de Alice » devant une voyelle. Les noms déjà générés sont enregistrés dans la sauvegarde et ne changent pas (Unique Weapons Unbound permet de renommer). À signaler aussi aux traducteurs de l'officiel.

## 3. À vérifier en jeu (utilisateur)

Liste par famille traduite, à cocher après déploiement (`Deploy-Mod.ps1`, action de l'utilisateur). Une vérification faite passe dans `Dette_historique.md` (« Historique des vérifications en jeu »). Contrôle de départ, pour toutes les familles : `TranslationReport.txt` après chargement (listes refusées, clés introuvables), puis survol des menus de chaque mod.

- **Toutes familles : accord au genre dans la grammaire** (`RulePackDef`, `{RECIPIENT_gender ? … }`) : confirmé par le code (`GrammarResolver.ResolveAllFunctions`), pas encore vu en jeu. Interactions de Romance on the Rim (« est resté·e un instant silencieux·se », « s'est endormi·e », « touché·e », « lui/elle aussi ») et éveil des Nés de la spirale (« rassuré·e »), à confirmer quand ils se présentent.
- **Progression** (étape 1, 27/11/2026) : rien de particulier, non vu en jeu ; survol des recherches et des menus de ferny.
- **Aoba** (étape 1, 27/11/2026) : Ascension Megacorp, descriptions des quêtes « raid d'avant-poste » et prêt de colons (`slateRef` à bloc `<rulesStrings>` traduits à la main, forme officielle imbriquée) ; « sans douille » (Caseless) dans DMS Expedition et Cinders.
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
  - Marketable Craftsmanship : titres d'affiches en anglais (voulu).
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
- **Réextractions du 27/11/2026** : `labelSocial` des pensées d'opinion accordés au genre (quand ils seront traduits).

## 4. Traductions et travaux prévus

### Traductions

- **Ascension Megacorp** (`aoba.usac.core`) : les 2 `slateRef` de quête à bloc `<rulesStrings>` (sites de l'avant-poste, tâches du prêt de colons) sont traduits à la main le 27/11/2026, sous la forme officielle (`<rulesStrings>` imbriqués, comme `Util_GenerateSite`). Vérification en jeu : point 3.
- **Mods presque traduits complétés** le 27/11/2026 (15 mods réextraits, 97 nouvelles entrées : formes féminines, `labelSocial`, lettres de fin de quête de Worksites…) : plus aucun `TODO`. Limite de Worksites Expanded : le code écrit `"outpost " + laborerLabel` (nom du type de pion des ouvriers), on lira donc « outpost contrebandier » ; seule la partie traduite est en français.
- **Plan de fin du pack** (révisé le 27/11/2026) : étape 1 = Progression, Aoba, Biotech, Construction, Production (finies le 27/11/2026) (820, 25 mods ; avancée de la fin du plan à la demande de l'utilisateur) ; étape 2 = Factions, Colons, Biomes (finies le 27/11/2026), Ideologie, Anomaly et Equipement (finies le 28/11/2026) ; étape 3 = Interface, Vehicules et Psycasts (finies le 28/11/2026), Odyssey, Implants, CeleTech, Other ; étape 4 = Alpha puis Vanilla Expanded ; étape 5 = finition (images, fichiers de mots, audits, test en jeu, publication).
- **Biotech terminée le 27/11/2026** (100 %, 57 mods). Vérifications en jeu : point 3. Termes non encore au glossaire, repris de l'officiel ou d'usage courant : « moment de croissance » (growth moment), « relancer » (reroll), « psycharmeur » (Highmate, officiel), « extrudeur / scanner de sous-noyau » (officiel), « fournisseur de mécatechnologie ». Listes de noms inventés de The Gilded Spiral laissées en anglais (Conventions §1).
- **Construction terminée le 27/11/2026** (100 %, 70 mods, 2 507 entrées saisies sur 43 mods). Vérifications en jeu : point 3 (`--check` signale la lettre de Repair Hubs, `{1}` retiré, voulu). Termes validés par l'utilisateur et ajoutés au glossaire le 27/11/2026, dont « poteau électrique » (power pole, remplace « pylône »), « Wj » (officiel), « panneau de signalisation » (caution sign), « machine à bruit blanc » / « appareil à bruit blanc » (machine / device, deux modèles). `Fix-Typography.ps1` : liste `$properNames` (Aquariums!, Biomes!) pour ne pas espacer le « ! » des noms de mods.
- **Production terminée le 27/11/2026** (99,8 %, 25 mods ; termes validés et au glossaire). Reste à `TODO`, voulu : les deux listes de génération de titres d'affiches de Marketable Craftsmanship (`TlenoArt_Ut_*`, `TlenoArt_ArtPoster_*`), un générateur de titres anglais (mots, suffixes, jeux de mots) qu'on ne peut pas traduire mot à mot sans réécrire la grammaire ; l'anglais reste affiché, gardé ainsi (décision de l'utilisateur, 27/11/2026). Mushroom Beer (Kasa.MushroomBeer) ajouté à Production à la demande de l'utilisateur (mod inactif, gardé par `Choix_familles.csv` : un choix manuel garde désormais un mod inactif dans l'inventaire) ; « mushmost » est un nom de marque, non traduit (aussi dans Talias Brewery). Tirets longs de Power Priority remplacés par deux-points ou parenthèses (Conventions §7). Correction Construction : « ogive antigrain » → « ogive à antimatière » (officiel) dans RimForge.
- **Factions terminée le 27/11/2026** (100 % des entrées, 59 mods, 1 123 entrées saisies sur 42 mods ; termes validés par l'utilisateur et au glossaire, dont « Plateforme des marchands orbitaux » et « incrusté d'argent », calqué sur l'officiel « incrusté d'or »). Noms de recherche de Research Commission traduits à la demande de l'utilisateur, avec une grammaire française : « domaine + adjectif accordé + du/de la/des mot-clé » (« théorie cryogénique du plasma »), en minuscules ; listes découpées par genre (`Fields_Masculine`, `Fields_Feminine`, `Prefixes_Feminine`, ajoutées dans `out\` ; `Prefixes` = masculin ; `CoreWords` avec article contracté), règles `r_name` réécrites (les variantes à `[AnimalBadass]`, `[Color]`, `[TreeType]`, `[AdjectiveLarge]` sont retirées, faute d'accord possible) et titres de quête reformulés en « Contrat : [research_name] ». Laissé en anglais, voulu : `GoldInlay.traitAdjectives[]` (liste vide côté anglais, patch du trait officiel). Vérifications en jeu : point 3 (`--check` signale les expressions `{PAWNSALIVECOUNT_multiple ? … }` de Better Beggars, voulu). Pensées de Sometimes Raids Go Wrong réécrites sans accord (« à terre », « Est-ce que je traîne un peu des pieds »).
- **Colons terminée le 27/11/2026** (100 %, 40 mods, 1 444 entrées saisies sur 33 mods ; termes validés par l'utilisateur et au glossaire, dont « ancienne baignoire » et le gizmo « Armes » de Simple Sidearms). Noms de coiffures et de tatouages en minuscules comme l'officiel (`HairDef`, `TattooDef`), noms propres gardés ; textes Keyed à `{0}` sans genre connu reformulés de façon neutre. Vérifications en jeu : point 3.
- **Biomes terminée le 27/11/2026** (100 %, 27 mods, 1 407 entrées saisies sur 21 mods, dont ≈ 650 pour LandingZone, menu développeur compris ; termes validés et au glossaire). Adjectifs de matériau : relevé de tout `out\` (182 adjectifs) à la demande de l'utilisateur ; seuls Anima Wood (« wooden ») et deux bétons de Fortress Industrial (« concrete ») reprenaient l'adjectif d'un autre matériau, corrigés (« bois d'anima », « béton armé », « béton préfabriqué » ; règle ajoutée à Conventions §4). Vérifications en jeu : point 3.
- **Ideologie terminée le 28/11/2026** (100 %, 45 mods, 1 742 entrées saisies sur 37 mods ; termes validés et au glossaire). Niveaux des préceptes repris de l'officiel d'Ideology à la demande de l'utilisateur (méprisé, désiré, requis, demandé… ; « légèrement désiré ») ; **à revérifier dans Alpha Memes** (étape 4), où des copies de mémoire de traduction ont pu donner d'autres niveaux. Descriptions des rôles spécialistes sur la formule officielle (« Un statut idéologique spécial axé sur… »). Vérifications en jeu : point 3.
- **Anomaly terminée le 28/11/2026** (100 %, 29 mods, 1 568 entrées saisies sur 26 mods ; termes validés par l'utilisateur et au glossaire). Termes officiels d'Anomaly repris (obélisque, fragment, néant, goule, « clone » pour duplicate, « téléportation » pour skip ; « occulte » pour le psychique, « noire » pour l'archotechnologie) ; « creepjoiner » gardé en anglais comme l'officiel. Void Universe (`hailuan.voiduniverse`) traduit d'après le sens du chinois livré avec le mod, à la demande de l'utilisateur (description du terraformeur recopiée par erreur en anglais : rendue d'après le chinois). Protocol Anomaly : rangs préremplis corrigés (« sbire » → « exécuteur », féminins « agente », « cadette ») ; « psylanceur » remplacé par « psycho-sensible » (glossaire). Vérifications en jeu : point 3.
- **Equipement terminée le 28/11/2026** (100 %, 36 mods, 2 344 entrées saisies sur 28 mods ; termes validés et au glossaire). Écarts aux termes proposés, pour suivre l'officiel ou le glossaire : « à impulsion » pour charge (tourelles murales), « bombes tox » (officiel « lanceur de bombes tox »), « pestilent » (waster), armures de prestige aux noms officiels de Royalty (« prestigieuse armure phoenix / de vol / de grenadier », descriptions officielles reprises). Traits d'arme Bladelink au masculin. Limite de l'import : une entrée dont l'anglais s'étend sur plusieurs lignes n'est importée que jusqu'au premier saut de ligne (4 descriptions de Wall-mounted Turrets et RT Solar Flare Shield complétées à la main dans `out\`). Vérifications en jeu : point 3. **Étape 2 du plan terminée.**
- **Interface terminée le 28/11/2026** (100 %, 88 mods, 3 497 entrées saisies sur 61 mods ; termes validés par l'utilisateur et au glossaire). Emploi du temps aux libellés officiels (« temps libre », « loisir », « dormir », « travail ») ; psycast = « pouvoir psychique » (glossaire) ; libellés de raccourcis et colonnes de Stats en minuscules comme l'officiel. Gérondif de « Achever » (Allow Tool) corrigé : la déduplication par texte anglais lui avait donné le texte du `reportString`. Reste à `TODO`, voulu : 2 entrées sans texte anglais (`CorpseInfo.CorpseOfDescription`, liste obsolète `GameplayTips.tips[]` de Celsius). Vérifications en jeu : point 3.
- **Vehicules terminée le 28/11/2026** (100 %, 21 mods, 3 069 entrées saisies sur 19 mods ; termes validés par l'utilisateur et au glossaire, comparés à Vanilla Mega Pack [Fr] et Vehicle Framework [Fr] à sa demande). Choix de l'utilisateur : « chercheurs de ciel » (skyseekers), « appel de la mer » (sirens' call), noms de marque des véhicules gardés en anglais. Corrections de l'existant : verbe de restauration tronqué (« restau » → « restaurer »), « piège à chars » → « hérisson tchèque » (VVE), niveaux de préceptes « interdite » → « interdit ». Vérifications en jeu : point 3.
- **Psycasts terminée le 28/11/2026** (100 %, 40 mods, 4 139 entrées saisies sur 38 mods ; termes validés par l'utilisateur et au glossaire, comparés à Vanilla Mega Pack [Fr], qui garde les voies en anglais). Choix de l'utilisateur : « portail » (skipdoor), « ordre des anciens ». Noms provisoires des insectes de VFE Insectoids 2 (cuirassé, scarabée infernal…) utilisés par Bugmancer, **à confirmer** à la traduction de VFE Insectoids 2 (étape 4). « empath » laissé en anglais dans l'existant corrigé en « empathe ». Vérifications en jeu : point 3.
- **Réextraction du 27/11/2026** (105 mods : traits, scénarios, compétences, quêtes, champs servant d'identifiant ; 21 555 traductions conservées) : nouvelles entrées à `TODO`. **Traité pour les mods déjà traduits** (relevé du 29/11/2026) ; il ne reste que ce qui attend la traduction de son mod (aucun mod sans autre `TODO` n'en garde) :
  - formes féminines de traits (`degreeDatas.<degré>.labelFemale`, Conventions : accorder, ou recopier le libellé invariable) : 139 au départ, **86 restantes** dans 18 mods, dont 53 dans `vanillaexpanded.vanillatraitsexpanded` ;
  - noms et descriptions de scénarios (`scenario.name`, `scenario.description`) : 122 au départ, 79 préremplis le 27/11 avec la traduction de `label`/`description` de la même def (commentaire « Auto (même texte que label de la def) : à relire », 11 mods, synchronisés), **40 restants** dans 17 mods encore à `TODO` : `--fill-tm` les remplira à la traduction du libellé (passe « même def » ajoutée à l'outil le 27/11) ;
  - 119 Keyed de New Ritual Reward : **faits** (0 `TODO`) ; 30 textes de quête (nœuds profonds, `SlateRef<object>`) : non isolés dans le relevé (1 328 `TODO` de quêtes au total, tous mods confondus), à suivre avec la traduction des mods concernés.
  - Passés en `OBSOLETE` (sans effet en jeu) : `textKey`/`labelKey` (identifiants, voir `--audit-keys`), textes de quête vanilla attribués à tort à Better Exploration Loot et MHLAC (ce dernier n'a aucun patch), 2 clés `Fabrication.modExtensions.1` de ProgressionLESS Education (indice d'extension, cause non liée aux changements du jour).
  - Synchronisé le 27/11 : les 15 mods du pack dont les traductions ont changé.
- **Réextraction du 27/11/2026, second lot** (157 mods ayant des pensées ; 25 359 traductions conservées, aucune perdue) : 260 `labelSocial` de pensées d'opinion à `TODO` dans 34 mods (règle `implicit-rules.json`) : reprendre `label` en accordant au genre comme l'officiel (`{PAWN_gender ? : e}` = celui qui a l'opinion, `{OTHERPAWN_gender ? : e}` = l'autre), ou le recopier s'il n'y a rien à accorder. Museums : les 3 enseignes sont de nouveau traduites (exception `translateAnyway`, choix de l'utilisateur ; une partie sauvegardée avec le libellé anglais perd une fois son choix d'enseigne). Vérification en jeu : point 3.
- **Marques « Auto (…) : à relire » rétablies** le 27/11/2026 : la fusion d'une réextraction les effaçait (défaut ancien de l'outil, corrigé). 5 372 marques réinsérées depuis les sauvegardes d'avant les deux réextractions du jour (144 mods), seulement là où la traduction n'avait pas changé. Les réextractions antérieures au 27/11 ont pu en effacer d'autres, sans sauvegarde pour les retrouver : ces traductions automatiques ne sont plus signalées comme à relire.
- **Réextraction du 29/11/2026** (975 mods, extracteur corrigé : défauts du code des champs non marqués `[MustTranslate]`, texte lisible, ex. infobulle de l'exosquelette lourd DMS Expedition, `CompProperties_BulletproofPlate` d'AOBA Framework ; défaut égal au nom du champ ignoré). `TODO` : 99 969 → 99 214 après saisie. Traité : « Using ability : {0} » (654 entrées VEF, 50 mods), « on cooldown », « Power Mode », « Doing an unknown recipe. » (« Réalise… »), `FFF.Armor.Vanilla` = « {0} de protection » (le jeu ajoute déjà le %), 13 mods devenus incomplets par mises à jour (124 entrées, termes validés, `Glossaire.csv`). `out\` commité (`b6d1ae28`). **Restent** : `chrisb.craftablegravcoremechhips` (34 `TODO` antérieurs), `VFEM2_HardLeather` (label et `stuffAdjective`, « cuir durci », à la traduction de VFE Medieval 2), `sunsetmoderteam.sunsettechnology3` (entrées `cooldownEndedMessage` à « true », antérieures, à vérifier). Écart de procédure : 695 mods synchronisés le 29/11 au lieu des seuls mods touchés (sans effet sur le contenu, le pack est généré depuis `out\`). Vérification en jeu : infobulle de l'exosquelette lourd, point 3.
- **Nouveaux textes de la réextraction du 24/11/2026** : reste `frozensnowfox.frozensnowfoxtweaks` (+135). Les mods qui ont des `TODO` : `Status-Translations.ps1 -Detail`.

### Images et fichiers de mots

Relevé du 21/11/2026, `Inventaire\Traductions_tierces_modifications.csv`.

- **N° 1, images traduites** : traduire les 52 panneaux muraux (`DecalWord*`) de Vanilla Furniture Expanded - Props and Decor. Synchro prête depuis le 21/11/2026 : `out\<packageId>\Textures\` est copié au même chemin dans `T\<code>\Textures\` (dossier déjà chargé par `IfModActive`), `-Only <packageId>` pour un seul mod. **Fichiers d'essai en place** : les 52 images d'origine sont dans `out\vanillaexpanded.vfepropsanddecor\Textures\Things\Building\Decals\` (donc dans le pack), à remplacer par les images traduites. Autres images à texte des mods actifs : liste de candidats produite par `TextureTextScan\` (OCR, à relire). Revue de l'utilisateur du 21/11/2026 sur les 280 candidats : à traduire en plus, l'enseigne de bibliothèque d'Alpha Books (`sarg.alphabooks`, `Textures/Things/Building/ABooks_LibrarySign/`, `Graphic_Random` : 5 variantes sur 6 portent le mot, A « library », C, E, F « LIBRARY », D « Town Library » ; B n'a que des livres). Le reste est du bruit ou acceptable en anglais (logos, marquages, titres, captures d'aide).
- **N° 6, fichiers de mots** : **outil et synchro prêts le 21/11/2026** (README de l'outil, « Fichiers de mots »). Les `.txt` sont extraits dans `out\<packageId>\Languages\French\Strings\` (`TODO // EN: mot`), `rulesFiles` est extrait pré-rempli avec l'anglais, la synchro copie les `.txt` sans `TODO` au même chemin. Tous extraits au 27/11/2026 : 17 mods dans `out\` (VBE, Fer'Liebor, VE Social Interactions, VFE Medieval 2, VFE Classical, VFE Pirates, VQE…, Research Commission). Research Commission (`mrk.researchcommission`, 306 mots : préfixes, mots centraux, domaines des noms de recherche générés) : l'ordre anglais « [rc_prefix] [rc_core] [rc_field] » est à réordonner dans ses `rulesStrings` (encore à `TODO`) et les listes à découper pour l'accord, termes à proposer. Pas de traduction : `hol.ultcolnames` (prénoms, noms de famille et surnoms réels par pays, 182 500 lignes, Conventions §1 ; fichiers retirés de `out\`, une réextraction les recrée : les supprimer à nouveau) ; VFE Empire et VFE Core n'ont pas de fichiers de mots en 1.6. Accord des titres de livres (VBE) : découper les listes (féminin, élision) comme l'officiel, à proposer à l'utilisateur avec les termes.

## 5. Relevé et cas gardés volontairement

**Relevé** : `Audit-Dette.ps1` (lecture seule de `out`, écrit `Inventaire\work\Dette_releve.csv`, Claude peut le lancer). Il relève sur toutes les entrées traduites :
- syntaxe : raccourcis non développés (`§`, `}P{`), `{X_gender ? …}` sans `:`, accolades et crochets non appariés, `S'[X_pronoun]`, `[X_objective] a`, `TODO` dans un texte ;
- termes : « vie-morte », « stellique », « cataphractaire », « pion », « méca(s) », « méchanitor », « mécha » hors famille Aoba, message des navettes au masculin, tiret long ;
- majuscule initiale d'un `label` (hors types affichés tels quels, Conventions §2) ;
- descriptions de recherche à l'infinitif, `jobString` au nom ;
- accord au genre : participe après un symbole de colon sans `{X_gender ? …}` ;
- PawnKind : pluriel identique au singulier, féminin identique au masculin.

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

## Suivi

Quand un point est repris, le déplacer dans `Dette_historique.md` (« Déjà réappliqué ») avec la date ; une vérification en jeu faite va dans son « Historique des vérifications en jeu ». Ajouter au point 1 tout nouvel écart découvert sur l'existant après un changement de règle.
