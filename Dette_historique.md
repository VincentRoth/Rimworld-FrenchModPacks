# Dette de traduction : historique

Ce qui est fait ; l'ouvert est dans [`Dette.md`](Dette.md). Les sauvegardes citées (« scratchpad ») sont dans des dossiers temporaires et ont pu disparaître.

Premier relevé le 19/11/2026, sur les entrées traduites (hors `TODO` et hors commentaires), par recherche automatique. Rangé le 22/11/2026 : les points réglés et les vérifications faites passent à part. **Relecture globale du 22/11/2026** : toutes les détections relancées sur tout `out\` (mods traduits depuis le 19/11 compris), restes corrigés ; plus aucun écart ouvert. Rangé de nouveau le 24/11/2026 : ce fichier séparé de `Dette.md`.

Plan :
1. Déjà réappliqué
2. Travaux d'outil et réextractions terminés
3. Historique des vérifications en jeu
4. Cas gardés : détail des premiers relevés

## 1. Déjà réappliqué

**Le 19/11/2026, partout :**
- Ponctuation française : « », espace insécable avant `: ; ! ?`, apostrophe droite, `...`. Script `TranslationExtractTool\Fix-Typography.ps1`, à relancer après chaque lot.
- `JobDef.reportString` en minuscules (24 corrigés, même script).
- Noms de recherche en minuscules, onglets Better Architect, narrateurs de Progression.
- Termes changés le 19/11 : sarcophage de guerre, lanceur incendiaire, deepchem, mucus, glande à mucus.
- « pion » → « colon » (1 cas).
- Ancient Corps : noms de compagnies en minuscules (9), car ils sont insérés en milieu de phrase. USAC : noms de produits avec majuscule (16), car ils sont affichés tels quels. Voir Conventions §2, « Interfaces des mods ».
- Ordres de fabrication (`RecipeDef.jobString`) à la 3e personne comme l'officiel : 100 « Gestation d'un mécha. » → « Produit un mécanoïde. » (forme de Biotech), 7 « Fabrication de… » → « Fabrique des… ».
- « mécha » → « méca » partout (0 restant) ; « méca » → « mécanoïde » dans les textes longs (descriptions, lettres, règles, messages de plus de 40 caractères), 178 remplacements.
- Tiret long : les 2 cas réécrits (parenthèses, virgules). Tourelles de véhicules : les 177 majuscules relevées étaient des modes de tir (`fireModes.N.label` : « Rafale », « Auto », « Coup seul »), affichés tels quels par Vehicle Framework ; elles restent. Les noms de tourelles sont déjà en minuscules.
- Majuscules : 809 libellés passés en minuscules (objets, effets de santé, recettes, humeurs, gènes, capacités, statistiques, titres et permis, souhaits de Character Development, décorations d'Aquariums, groupes de Better Research Menu…). Noms propres, noms de modèles et types non vérifiés exclus. Reste relu le 22/11.
- Pluriels des PawnKind : 491 `labelPlural` et `labelFemalePlural` écrits (règles du pluriel, noms propres invariables, mots composés). Le pluriel féminin part du `labelFemale` quand il existe. Les autres formes (`labelFemale`, `labelMale`, stades de vie) suivent la casse du `label`.

**Le 20/11/2026 :**
- « méca » → « mécanoïde » dans 48 libellés et messages courts où la forme complète tient (limite de longueur respectée, ou pas de limite). Types non vérifiés contrôlés dans le code : onglets de recherche, colonne de tableau et catégories de Tweaks Galore passés en minuscules (sauf « Dead Man Switch » et « Spirale dorée », noms propres).

**Le 21/11/2026 :**
- Descriptions de recherche, comme l'officiel : 1 913 descriptions à l'infinitif reprises (46 mods, surtout Progression). « Apprendre à… » → « Vous apprend à… » (67), les autres → « Vous permet de… » (« Fabriquer des X » → « Vous permet de fabriquer des X ») ; 12 « Permet de » → « Vous permet de » ; 3 phrases suivantes à l'infinitif reprises à la main (« Vous permet aussi de… »).
- **« méca » dans la série Aoba et les extensions de DMS** (DMS, Fortified, USAC, Cinders, Exosuit…) : *mecha* / *mech* y désigne souvent des robots de type Gundam, pas les mécanoïdes de RimWorld. 106 remplacements du 20/11 rétablis, puis *mech* / *mecha* → « mécha » (207 entrées : 181 où l'anglais dit *mech*, 26 d'après le contexte : textes chinois de More Upgrades, antennes relais, armes géantes de Cinders) ; 13 textes mixtes gardent « mécanoïde » là où l'anglais dit *mechanoid*. Les remplacements hors Aoba restent valables (Progression Robotics, EPOE…).
- **Formes des PawnKind** (Conventions §6) : rien ne reste à faire.
  - Féminins (`labelFemale` identique au masculin), 449 relevés (lifeStages compris), race de chaque PawnKind lue dans les defs : 91 féminins écrits pour les humains et les animaux, avec leur pluriel, dans le style de l'officiel, qui féminise les grades et les rôles (« soldate », « cheffe », « grenadière impériale », « gardienne stellaire ») : chasseuse, milicienne, policière, tireuse, sergente, lieutenante, caporale, commandante, vétérane, agente, officière, maîtresse de cérémonie, lapine, chatonne… ; 250 mécanoïdes et drones sans genre ; 108 gardés : épicènes (mercenaire, capitaine, garde, escorte, esclave, sbire, janissaire, cataphractaire, sniper, responsable, médecin), noms de modèles (Zyklop…), collectifs (« troupes de choc », « unité de… »), races et animaux inventés (frystelk, tolvyr, caelys, scire), « colon » et « mechanitor » (pas de féminin dans l'officiel), « défenseur stellique » (l'officiel n'en donne pas).
  - Décisions : dragoons humains de DMS et de Mobile Dragoon Restored accordés (« dragoon urbaine », « dragoon exilée », « dragoon rebelle impériale », « dragoon de combat principale » ; pluriel masculin « dragoons de combat principaux ») ; « Fantassin Cyanith », « voyou », « docker », « séraphin de soufre », « ange déchu » restent au masculin.
  - Corrigé : « majeur » → « major » (VFE Pirates, grade *major*) ; Protocol Anomaly et Control Spine alignés sur l'officiel : « défenseur/gardien stellaire », « cataphracte » ; 251 `labelMalePlural` identiques au singulier mis au pluriel (`labelPlural` repris quand il existe) ; « boïdes Verling » (DMS) ramené à « oiseaux Verling », comme le libellé ; Progression : « casque prestige de chevalier stellaire » (Attire et sa version LESS), « sarcophage de guerre cataphracte » (Arsenal). Plus aucun « stellique » ni « cataphractaire » dans `out\`.
  - Les 94 « sûrs » du relevé sont des noms de modèles DMS entre guillemets (« BR-4 « Gorod » »), invariables.
- **_Deadlife_ traduit « vie-morte »** (Glossaire : « poussière de résurrection ») : 67 textes repris dans 17 fichiers (Lucy's Implants, ReSplice Core, Alpha Armoury, Progression: Bionics, ProgressionLESS: Bionics, dont « mort-vie »), sur le modèle déjà en place (« obus de résurrection ») : « de vie-morte » → « de résurrection » (« bombe de résurrection implantée », « griffe au venin de résurrection »), « poussière de résurrection », symbole et adjectif d'arme « résurrection ». Il ne reste aucun « vie-morte » dans `out\`.

**Le 22/11/2026 :**
- **Accord au genre du colon** (Conventions §6) : 640 textes candidats relus un par un (relevé à jour, dont 302 lignes de Romance on the Rim), environ 210 accords posés dans 14 mods (Cinders, DMS, USAC, Taktikmagier, Vengeance, Charmweavers, Romance on the Rim, EPOE, Worksites, More Phytokin, Spiralborn, Brimstone Angels, Auraeyl, Capture Expansion), synchronisés. Copie avant modification dans le scratchpad (`bak\genre_*.tgz`).
  - Accordé : participes et adjectifs (`venu{PAWN_gender ? : e}`), métiers et noms de personne (`{PAWN_gender ? ouvrier : ouvrière}`, « un/une enfant »), pronoms écrits en dur (`{PAWN_gender ? Il : Elle}`, « lui/elle »), élision devant le pronom (`{PAWN_gender ? S'il : Si elle}` au lieu de `S'[PAWN_pronoun]`), objets mal placés (`on [PAWN_objective] a formé` → `on l'a formé{PAWN_gender ? : e}`, `lui a appris`). Préfixe du texte anglais : `PAWN`, `RECIPIENT`, `INITIATOR`, `OTHERPAWN`, `initiator` (minuscule dans Romance on the Rim).
  - Laissé tel quel : accords au pluriel de deux colons (« [INITIATOR] et [RECIPIENT] sont assis », masculin par défaut, pas de syntaxe pour deux genres) ; personnes dont le genre n'est pas connu du texte (« mon maître », « mon asservi », demandeur de quête, tisseur de charme capturé) ; noms au genre fixe voulus par le mod (« ange déchu », « Fils sacré », « une servante » en rêve, « colon »).
  - Vérifié en jeu : humeurs et historiques. Grammaire : `Dette.md`, point 3.
- Description de l'implant de côte à drogues d'EPOE : « distributeurs de flocons » → « distributeurs de Flake » (nom officiel de la drogue).
- Adjectifs de trait des armes uniques (Cinders, Alpha Armoury) : adjectif ou tournure « à … », jamais un nom seul (Glossaire).
- Message de fin de recharge des navettes (`CompLaunchable.cooldownEndedMessage`, 10 navettes dans 6 mods : guilde, DMS, Orca, TTSS, SOA, transport Odyssey) : « {0} est de nouveau prêt à décoller. » → « {0} peut de nouveau décoller. », car `{0}` est souvent féminin (« Navette de la guilde »). Règle ajoutée à Conventions §6. Sunset Technology (encore à `TODO`) suivra la règle à sa traduction.
- **Majuscules en doute** (Conventions §2) : les 132 libellés en doute relus un par un. 79 passés en minuscules (109 remplacements avec les formes des PawnKind), 17 mods synchronisés : « pylône LUM », « missile Hellfire », « nœud génétique - VIPER », « génétique Fer'Liebor », « clé d'archonexus I », « station Trashpan », « combinaison NBC », « ration C », « composant T/R », recettes DMS (« fabriquer du polyester ×50 », « produire un automatroïde Molot »), « industriels de Nara » (culture et style en minuscules dans l'officiel), « roquette S8 80 mm », « augmentation Forteresse active », « châssis Eidolon », « disrupteur subsonique LRSD-30 », PawnKind « logisticien Cyanith »…, « ingestor » (nom de mécanoïde), « pack du chasseur IEM ». 53 gardés (point 4). Copie avant modification : scratchpad `bak\caps_doute_*.tgz`.

- **Relecture globale** (toutes les détections relancées sur tout `out\`, y compris les mods traduits après le relevé du 19/11) ; 33 mods synchronisés, 209 fichiers relus en XML valide. Copies avant modification : scratchpad `bak\audit2_pk_*.tgz`, `bak\caps2_*.tgz`.
  - Raccourci `§RP{…}` non développé dans 6 interactions de Romance on the Rim (« {RECIPIENT_gender ? : e}P{taquin|taquine} », signalé par l'utilisateur) : corrigé, et le script d'accord corrigé (ordre des remplacements). Aucun autre cas.
  - « méchanitor » → « mechanitor » (terme officiel, Glossaire) : 51 occurrences dans Lucy's Implants (`lts.i`) et EBSG Framework.
  - Formes des PawnKind remplies par la mémoire de traduction avec le masculin singulier (52) : « vétérans / vétérane », « généraux / générale » (VFE Pirates, VQE Deadlife), « agents / agente » (Protocol Anomaly), « adjoints / adjointe », « bandits » (VFE Settlers), « espadons » (VFE Medieval 2), « patients / patiente » (VQE Ancients), « trafiquante de reins » (Romance on the Rim), « mechanitors fous / mechanitor folle » (Warqueen Mech Wife).
  - Majuscules des mods traduits après le 19/11 : 109 libellés en minuscules, d'après l'officiel pour les types du jeu (objets, verbes « standard », raccourcis clavier, sujets d'idéologie, objets du monde, incidents, mèmes, couleurs, colonnes, effets de santé, recherches) et d'après le code pour les types des mods qui passent par `LabelCap` (Vehicle Framework : motifs, catégories d'amélioration, stats de véhicule ; Tweaks Galore ; Aquariums ; expertises de VSE ; capacités de VEF). 89 gardées (types affichés tels quels, noms propres : `Dette_gardes.csv`).
  - Tiret long de DMS (« enflammer — et enflammera — ») → parenthèses.
  - `mlie.removeallbodyparts` (Remove All Bodyparts) : 2 minuscules corrigées dans `out\`, sans effet sur le pack : le mod est exclu (français embarqué à jour, `Inventaire_mods.csv`) et n'appartient à aucune famille.

- **Relevé mis en script** : `Audit-Dette.ps1` (`Dette.md`, point 5). Son premier passage a trouvé 2 restes que la relecture globale avait manqués : 14 libellés d'armes DMS encore en majuscule (« Fusil d'assaut de mécha » : le passage du 19/11 ne visait que la valeur d'alors, changée ensuite par méca → mécha), passés en minuscules et synchronisés ; 12 « mécas » au pluriel dans les noms de recherche de ProgressionLESS: Robotics, gardés (limite de longueur).

**Le 24/11/2026, relecture des mods traduits avant la méthode** (63 mods, ceux du dépôt au 17/11 : `git ls-tree dc9d3dc0`) :
- Méthode : contrôles croisés sur les 63 mods (libellés identiques à un texte officiel mais traduits autrement ; termes officiels présents dans l'anglais et absents du français ; élisions ; textes tronqués ; formes des recettes, `jobString`, `reportString`, `deathMessage`, `subject_gerund`). Lecture du texte : EPOE Forked et EPOE Royalty, DMS (base), Integrated Implants, Cinders (sauf les derniers textes longs). Les autres mods n'ont eu que les contrôles croisés.
- 868 entrées corrigées dans 34 mods, puis les noms des mêmes implants dans 7 mods plus récents (Progression: Bionics et sa version LESS, Taktikmagier, Alpha Implants…). Copie avant modification : scratchpad `bak\relecture_avant.tgz`, `bak\autres_avant.tgz`.
- Termes officiels repris : griffe énergétique, prothèse auditive, colonne vertébrale bionique, dispositif dissolvant post-mortem, implant analgésique, implant du bonheur, lumbago, noyau IA de personnalité, atelier de fabrication, main verte, bras de forage, cœur surrénal, cœur ferrosang, piquants et plaque de goule, barrière anti-vide, hypersommeil, nœud cérébrex, échauffement neuronal, concentration psychique, lien psychique, chemfuel, à antimatière, viande difforme, sérum désensibilisateur, tourelle de précision, obus hautement explosif, malaria, monde avancé (*glitterworld*)…
- Défauts : 15 textes de munitions de Cinders tronqués (« Fabrique 200 cartouches . ») ; messages de mort sans accord ; `jobString` et `reportString` sans majuscule ou sans point ; recettes de gestation de DMS (« gestation de X » → « produire un X », comme Biotech) ; `subject_gerund` au participe seul ou à l'infinitif → « en … » (Conventions §4) ; libellés de recettes sans article (Psychic Implant, More Archotech Garbage) ; même unité DMS nommée de deux façons (limier, manutoïde d'escorte, mini-mammouth, Phalanx, Jaeger).
- `Audit-Dette.ps1` relève désormais les termes écartés ci-dessus (10 règles).


**Le 24/11/2026, suite : lecture du texte des autres mods antérieurs** (entrées traduites seulement) :
- Termes validés appliqués : « spacien » (*starjack*), « ferrosang » partout (*metalblood*), « conduite de tir », « puces de contrôle de grappe » ; gardés : « commandant » (*major* de DMS), « surdité psychique ciblée ».
- 215 entrées corrigées dans 29 mods, en plus des termes : élisions (« prothèse de humérus », « de avant-bras »), « pointe du néant » et « abomination de chair » (ReSplice Core), archites au masculin (Integrated Implants), « automatron » → « automatroïde », « contention escamotable » (Control Spine), « relations » pour *goodwill* (Rimworld Courier), accords au genre (Charmweavers, Auraeyl).
- Worksites Expanded : les noms de quêtes accolaient un adjectif masculin à des noms des deux genres (« Usine de composants Caché ») ; adjectifs remplacés par des tournures invariables en minuscules (« introuvable », « sous bonne garde »), « Détecté : » par un nom (« Détection : »), « Mine de d'acier » et « Usine de électronique » corrigés.
- Termes décidés ensuite et appliqués : « psycho-sensible » (*psycaster*, forme de Royalty ; remplace aussi « psylanceur »), « pouvoir psychique » (*psycast*), « homme-cochon » et « homme-sanglier » (VRE Pigskin), « colonie » (Rimworld Courier), noms français des véhicules de DMS Motorized. « site de travail » gardé dans Worksites Expanded.
- Copie avant modification : scratchpad `bakelecture2_avant.tgz`.

## 2. Travaux d'outil et réextractions terminés

- **Fichiers de mots** (21/11/2026) : extraction et synchro prêtes ; reste les traductions (`Dette.md`, point 4).
- **defName impossibles à écrire en clé DefInjected** (24/11/2026) : forme `<rep>` pour un nom commençant par un chiffre ; Keyed et patch `tKey` pour les menus XML Extensions au defName à point (README de l'outil, « Forme des clés »). Some More Jobs avait 1 055 clés refusées par le jeu, dont 127 traduites ; ses 67 `defaultValue` et son `value` sont des valeurs de réglage, plus extraites.
- **Réextraction du 24/11/2026** après la mise à jour de l'outil : 65 mods, 0 traduction remise à `TODO`, synchronisés et contrôlés en jeu (point 3). Essai préalable sur une copie de tout `out\` (985 mods) : 12 876 fichiers XML valides, 67 mods différents. 184 reprises `Auto (clé renommée…` relues (1 correction, Inclusive Skin Tones). Causes trouvées :
  - quêtes des mods (« Ancient … », DMS, Protocol Anomaly…) : le jeu ignore les `TKey` des mods (table codée en dur), la clé doit être le chemin réel ;
  - Inclusive Skin Tones : le mod a renommé ses clés Keyed (`IST.` → `InclusiveSkinTones.`) ;
  - Lucy's Implants : stades nommés par un nombre, `stages.1` (rang) au lieu de `stages._1` (libellé), traduction posée sur le mauvais stade ;
  - CeleTech Arsenal Expanded : clés `x` refusées (libellés chinois) ;
  - Some More Jobs, Anima Bionics, Walls are solid : menu en Keyed + patch `tKey`.

- **Remplissages automatiques du 24/11/2026** (étape 0 du plan) : 3 504 entrées par `--fill-official`, 1 898 par `--fill-tm all` rendu sensible au contexte, 290 mods ; textes courts relus en liste, textes à éviter dans `Remplissage_exclusions.csv`. Reliquat de la réextraction : moquettes de Flooring Floors (20), EPOE Forked (5), fermes hydroponiques (6) ; Some More Jobs (Traire, Nettoyer, Art). Contrôle : 0 écart au relevé, calibrage inchangé, non vu en jeu. Le rapport anglais de `Informant_Occupied_ancient_cotton_farm` et `…_devilstrand_…` parle à tort de ferme céréalière : corrigé en français.
- **Synchro sensible à la casse** (24/11/2026) : deux defs dont le nom ne diffère que par la casse (`AM_AncientRazorWire` d'Ancient urban ruins, `AM_AncientRazorwire` d'Alpha Memes) étaient prises pour la même clé, et l'une n'était plus copiée ; corrigé, synchronisation complète, aucune clé perdue.
- **24/11/2026, suite** : Some More Jobs traduit (sauf *Tamer*), petits de ReGrowth 2 (30 entrées) ; l'extracteur ignore les valeurs `{Clé.SousClé}` d'XML Extensions (textes saisis par le joueur), 185 entrées de moins ; Persona Bond Forge et Mighty Persona Bond Forge Patch retirés du pack (`Exclusions.csv`, « Retiré du pack ») : leurs traductions restent dans `out`. « Traire », « Pêche », « Minage », « Nettoyage » du menu remis en anglais : ce sont des noms techniques.
- **24/11/2026, fin** : Walls are solid traduit (23 entrées, termes au glossaire) et *Tamer* de Some More Jobs (« apprivoiseur ») : les deux mods sont à 100 %.
- **Étape 1, 27/11/2026** : termes validés (glossaire, 70 lignes) ; « Caseless » remplacé par « sans douille » (82 entrées, DMS Expedition et Cinders) ; Progression (727 entrées) et Aoba (879, surtout Ascension Megacorp) traduits, contrôlés et synchronisés, 63 cas gardés (noms de modèles USAC). Non vu en jeu.
- **Espaces de début ou de fin des textes Keyed** (28/11/2026, signalé en jeu : Simple Sidearms « Équiper Xen arme secondaire ») : des mods assemblent des morceaux de texte (`<AsSidearm> as sidearm</AsSidearm>`, « Kiss: » suivi d'une valeur) ; l'extracteur rognait ces espaces dans le commentaire `EN:` et nos traductions les avaient perdues. Corrigé dans `out` pour 161 entrées de 69 mods. L'extracteur garde maintenant ces espaces et ajoute une note « Espaces à conserver », `--check` les vérifie (`ESPACE`), `--import` les rajoute ; 256 entrées déjà extraites annotées (94 mods, dont 92 encore à `TODO`). Calibration inchangée (529, 33, 7, 9, 20, 6). Romance on the Rim réglé le 29/11/2026 : réextrait sans `--fresh` (591 entrées, 591 traductions conservées, 0 nouvelle entrée, 0 texte anglais modifié), `--check` ne signale plus aucun `ESPACE` ; synchronisé (`-Only telardo.romanceontherim`).

## 3. Historique des vérifications en jeu

**21/11/2026** (utilisateur, 20 packs déployés, rapport `mods_audit\TranslationReport.txt`) :
- Chargement des dossiers `T/<code>` par `LoadFolders.xml` : confirmé, le rapport cite les fichiers des dossiers `T/<code>` et les textes s'affichent.
- « » et espace insécable : rendu correct, pas de signe seul en début de ligne (tentes, muraille, recherches, « Zyklop »).
- Erreurs du rapport venant du pack :
  - corrigé : listes entières rejetées sur les champs sans `[TranslationCanChangeCount]` (106 entrées : `customEffectDescriptions`, `traitAdjectives`, `tips`, `namerLabels`…), converties en clés indexées ; handle `comps.ThingComp` au lieu de `comps.CompLaunchable` (19 clés de navettes). Outil corrigé (README de l'outil) ;
  - corrigé (décision du 21/11/2026) : MSE2 retire des defs EPOE et renomme leurs anciens noms vers les defs vanilla (`AdvancedPowerArm` → `BionicArm`…) ; nos textes EPOE se reportaient alors sur les implants vanilla. Les clés des defs retirées (`Inventaire\Defs_retirees.csv`, tiré des `Removals.xml` de MSE2) ne sont chargées que sans MSE2 (« vat.epoeforked sans mse2.core ») : 192 clés ;
  - attendu, sans effet en jeu : defs introuvables (≈ 2 200) et handles absents (≈ 300), contenu conditionnel traduit pour les joueurs qui ont la dépendance (CE, compatibilités `IfModActive`, defs EPOE retirées par MSE2) ; dossiers de types absents (CE, HAR, VBE…) ; quelques chemins indexés décalés par les patchs d'autres mods (`stats.parts.N`, `thinkRoot.subNodes…`) ; doublons `x` / `x-0` des deux passes d'extraction (31).

**22/11/2026** (utilisateur, captures dans `mods_audit\Analyses traductions\Controle lot 2` et `Controle Accord X_gender`, rapport `TranslationReports\TranslationReport_2026-11-22.txt`) :
- Listes indexées : effets des gènes (Starjack « légère sensibilité à l'oxygène », Spiralborn « peau kintsugi »), astuces des écrans de chargement (`Ferny_AchtungTips.tips.0`, `Nikolai_VPETips.tips.1`) en français. Le rapport n'a plus aucune liste refusée ni clé « NoTranslate ».
- Navettes (`CompLaunchable`) : message de fin de recharge en français (accord : `Dette.md`, point 2).
- MSE2 + EPOE : implants vanilla avec leurs noms officiels (« bras bionique ») ou ceux de MSE2. Les 18 « Def has been renamed » restants viennent de Qux.traductions (actif pendant ce test) et du français embarqué d'EPOE, plus du pack.
- Research Reinvented, catégorie `Clinical` : « Clinique » s'affiche.
- Room Quality Colors (`crtdgd.roomqualitycolors`) : aucune balise `<color>` visible, sur tous les niveaux (de « un peu sale (3/5) » à « merveilleuse (10/10) », « fastueuse (8/9) » avec 120009). Le gizmo coupe par la fin un nom de pièce long ou une grande valeur (« Cellule de confinement, spectaculaire (9/1… »), sans balise visible. Accepté tel quel : raccourcir rendrait les libellés artificiels. « assez riche (4/9) » avec une richesse à 5 chiffres ne peut pas se produire en jeu.
- Armes uniques Cinders : adjectifs de trait en français dans les noms générés (« Fantôme aigle », « Fumée à auto-visée »).
- Accord au genre : historiques Cinders et humeur d'humiliation (Worksites) accordés.
- Nouvelles erreurs du pack dans le rapport, venues des mods traduits depuis : Some More Jobs, quêtes « Ancient … » et Inclusive Skin Tones (corrigées le 24/11, point 2).

**24/11/2026** (utilisateur, captures `Controle XML Ext`, rapport `TranslationReports\TranslationReport_2026-11-24.txt`) :
- Menus XML Extensions au defName à point : Anima Bionics en français, Walls are solid pour son seul texte traduit (les 20 autres sont à `TODO`). Mécanisme Keyed + patch `tKey` confirmé ; les clés `DFP_XE_…` sont listées « Unnecessary » (pas d'anglais), attendu.
- Lucy's Implants : stade « 30 % » affiché avec le facteur de dégâts 85 %, comme dans la def. Plus d'erreur `TKey` venant des quêtes du pack ni de clé `IST.`.
- 13 215 erreurs (4 931 le 22/11) : hausse due aux sols conditionnels de Flooring Floors et Flooring floor patches (9 033 « Found no TerrainDef »), attendu. Restes sans effet en jeu : clés périmées livrées par DMS dans son propre anglais (`DMS_ProcessDocumentQuest.root.nodes.6.label`…, 6 clés), doublons entre un mod et le patch d'un autre (`barrel` / `barrel-0`, `verbs.Rocket`).

**27/11/2026** (utilisateur, captures `Controle lot 4`) :
- Côte à drogues d'EPOE : texte du pack affiché, sans Qux.traductions (point 3 de `Dette.md` clos).
- Corrigé : RimHUD, âge sans unité d'année (« 61 et 24 jours ») : le mod écrit « {années} {jours} », l'unité est dans les textes des jours (« ans et {0} jours », « ans et un jour », « ans aujourd'hui »).
- Corrigé : Fortifications - Industrial, « Lathe » traduit « tour » (lu comme une tour) : « tour d'usinage » partout (établi, recherche, recettes, Nuclear Dawn, Dead Man's Switch Expedition), terme ajouté au glossaire.
- Corrigé : bouton coupé « Reposez la question dans une heure » : texte du français embarqué (DeepL) de Smarter Visitors, pas d'Hospitality. Le mod entre dans le pack (famille Factions, `InventaireInclusions.csv`, nouveau) et ses 30 textes sont retraduits (« Redemander dans 1h ») ; le pack, chargé après lui, l'emporte. À vérifier en jeu.

## 4. Cas gardés : détail des premiers relevés

Relecture globale du 22/11/2026 (avant le script) : 0 erreur de syntaxe (les « qu'[PAWN_pronoun] » sont corrects, seul « S'[pronoun] » est relevé), 0 terme écarté ; les 2 accords relevés sont justes (« s'est léché les lèvres », « s'est demandé »), la description de recherche à l'infinitif est un sujet (« Installer des tourelles… offre »).

### Détail des majuscules gardées avant le 22/11

- **53 en doute gardés le 22/11/2026** : noms de modèles DMS (Pioneer, Sniper, Kanonier, Jaeger, Grenadier, Arquebusier, Lady, Armiman, Maiden, Zabor, Gardien, Flameblaster, Zyklop Claymore, Stugna ATGM, Scorer MLS), « Exosuit Praetor » (nom de mod), recherches « Dead Man's Switch », « Rim of War », onglet « Dead Man Switch », chanson « Dayung Sampan », munitions d'Ancient Corps (« Balle Barrikada »… : `CompAmmoSwitch` affiche le libellé tel quel dans un menu, vérifié dans le code de Fortified), approche de grossesse de Charmweavers (affichée telle quelle par VEF, comme « Normal » dans le jeu), messages de bug de Better Architect (« Bug : prévenir Ferny. »), `AmmoSetDef` de CE et `MVCF.ModDef` (affichage non vérifié). Liste : `Dette_gardes.csv`.
- **103 gardés volontairement ou non vérifiés** (liste : `Dette_gardes.csv`) :
  - noms propres et noms de modèles : Krepost, Okhotnik, Gecko, Zyklop, Praetor, Ronin, Fer'Liebor, N.A.C.S., MechTechs, régions de VFE Classical (« République centrale »), boss « Papa rouge », Bestiagénie ;
  - types vérifiés le 20/11/2026 qui gardent leur libellé : fonds d'écran de VBE et emplacements de Sandy's RPG Inventory (affichés tels quels), faction louable de VEF (nom de faction), test de raid aérien de Fortified (débogage), et quelques types sans affichage trouvé (Adaptive Storage, MVCF, chant, culture) ;
  - noms de recherche gardés exprès (Yayo, Flake, noms de mods).
