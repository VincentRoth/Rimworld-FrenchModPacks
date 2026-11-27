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

Aucun écart ouvert depuis les relectures des 22 et 24/11/2026 (`Dette_historique.md`) ; relevé complet relancé le 24/11 après les remplissages automatiques : 0 écart (973 mods, 70 543 entrées). Détections à relancer après un lot ou un changement de règle : point 5.

## 2. Décisions en attente

- **Remplacer le message officiel des navettes** (mis de côté le 22/11/2026, décision de l'utilisateur). Nos 10 navettes de mods disent depuis le 22/11 « {0} peut de nouveau décoller. » (tournure neutre, Conventions §6, voir `Dette_historique.md`). L'officiel garde sa faute de genre sur sa propre navette (`PassengerShuttle`, Odyssey : « {0} est prêt à être lancé à nouveau. ») et sur le vaisseau gravitationnel (Keyed `GravshipReadyToLaunch`, nom choisi par le joueur). Remplacer l'officiel est possible : vérifié dans le code le 22/11/2026, pour une clé DefInjected comme pour une clé Keyed, le dernier fichier chargé l'emporte (`SetOrAdd`), et le pack est chargé après les DLC. Le jeu ajoute seulement une ligne « Duplicate … translation key » au rapport de traduction. Il faudrait un dossier du pack pour Odyssey (`ludeon.rimworld.odyssey`), qui n'existe pas encore dans `out\`.

## 3. À vérifier en jeu (utilisateur)

- **Accord au genre dans la grammaire** (`RulePackDef`, `{RECIPIENT_gender ? … }`) : confirmé par le code (`GrammarResolver.ResolveAllFunctions`), pas encore vu en jeu. Interactions de Romance on the Rim (« est resté·e un instant silencieux·se », « s'est endormi·e », « touché·e », « lui/elle aussi ») et éveil des Nés de la spirale (« rassuré·e »), à confirmer quand ils se présentent.

## 4. Traductions et travaux prévus

### Traductions

- **Ascension Megacorp** (`aoba.usac.core`) : les 2 `slateRef` de quête à bloc `<rulesStrings>` (sites de l'avant-poste, tâches du prêt de colons) sont traduits à la main le 27/11/2026, sous la forme officielle (`<rulesStrings>` imbriqués, comme `Util_GenerateSite`). À vérifier en jeu : description de la quête « raid d'avant-poste » et du prêt de colons.
- **Mods presque traduits complétés** le 27/11/2026 (15 mods réextraits, 97 nouvelles entrées : formes féminines, `labelSocial`, lettres de fin de quête de Worksites…) : plus aucun `TODO`. Limite de Worksites Expanded : le code écrit `"outpost " + laborerLabel` (nom du type de pion des ouvriers), on lira donc « outpost contrebandier » ; seule la partie traduite est en français.
- **Plan de fin du pack** (révisé le 27/11/2026) : étape 1 = Progression, Aoba, Biotech, Construction, Production (finies le 27/11/2026) (820, 25 mods ; avancée de la fin du plan à la demande de l'utilisateur) ; étape 2 = Factions, Colons, Biomes, Ideologie, Anomaly, Equipement ; étape 3 = Interface, Vehicules, Psycasts, Odyssey, Implants, CeleTech, Other ; étape 4 = Alpha puis Vanilla Expanded ; étape 5 = finition (images, fichiers de mots, audits, test en jeu, publication).
- **Biotech terminée le 27/11/2026** (100 %, 57 mods). À relire en jeu : historiques de Childhood Backstories (titres féminins ajoutés, descriptions accordées par `{PAWN_gender ? … }`), longue description de quête de garderie d'Orphanage and Daycare (règles réécrites, `{lodgers0_gender ? un : une}`, `{asker_gender ? … }`). Termes non encore au glossaire, repris de l'officiel ou d'usage courant : « moment de croissance » (growth moment), « relancer » (reroll), « psycharmeur » (Highmate, officiel), « extrudeur / scanner de sous-noyau » (officiel), « fournisseur de mécatechnologie ». Listes de noms inventés de The Gilded Spiral laissées en anglais (Conventions §1).
- **Construction terminée le 27/11/2026** (100 %, 70 mods, 2 507 entrées saisies sur 43 mods). À relire en jeu : réglages de RimForge au format `Libellé :Description` (le code découpe sur `:` ; la typographie laisse une espace insécable en fin de libellé, sans effet visible attendu), noms des projets de recherche d'Aquariums raccourcis (« nourrisseur automatique », « thermorégulation d'aquarium »), lettre de mutation de Repair Hubs (`{1}` = possessif anglais retiré, « son corps » convient aux deux genres ; `--check` le signale, voulu). Termes validés par l'utilisateur et ajoutés au glossaire le 27/11/2026, dont « poteau électrique » (power pole, remplace « pylône »), « Wj » (officiel), « panneau de signalisation » (caution sign), « machine à bruit blanc » / « appareil à bruit blanc » (machine / device, deux modèles). `Fix-Typography.ps1` : liste `$properNames` (Aquariums!, Biomes!) pour ne pas espacer le « ! » des noms de mods.
- **Production terminée le 27/11/2026** (99,8 %, 25 mods ; termes validés et au glossaire). Reste à `TODO`, voulu : les deux listes de génération de titres d'affiches de Marketable Craftsmanship (`TlenoArt_Ut_*`, `TlenoArt_ArtPoster_*`), un générateur de titres anglais (mots, suffixes, jeux de mots) qu'on ne peut pas traduire mot à mot sans réécrire la grammaire ; l'anglais reste affiché, gardé ainsi (décision de l'utilisateur, 27/11/2026). Mushroom Beer (Kasa.MushroomBeer) ajouté à Production à la demande de l'utilisateur (mod inactif, gardé par `Choix_familles.csv` : un choix manuel garde désormais un mod inactif dans l'inventaire) ; « mushmost » est un nom de marque, non traduit (aussi dans Talias Brewery). Tirets longs de Power Priority remplacés par deux-points ou parenthèses (Conventions §7). Correction Construction : « ogive antigrain » → « ogive à antimatière » (officiel) dans RimForge.
- **Réextraction du 27/11/2026** (105 mods : traits, scénarios, compétences, quêtes, champs servant d'identifiant ; 21 555 traductions conservées) : nouvelles entrées à `TODO`, à traduire :
  - 139 formes féminines de traits (`degreeDatas.<degré>.labelFemale`, Conventions) : accorder, ou recopier le libellé invariable ;
  - 122 noms et descriptions de scénarios (`scenario.name`, `scenario.description`) : 79 préremplis le 27/11 avec la traduction de `label`/`description` de la même def, au même texte anglais (commentaire « Auto (même texte que label de la def) : à relire », 11 mods, synchronisés) ; les 49 autres attendent la traduction du libellé de leur mod (mods encore à `TODO`) : `--fill-tm` les remplira ensuite (passe « même def » ajoutée à l'outil le 27/11) ;
  - 30 textes de quête (nœuds profonds, `SlateRef<object>`) ; 119 Keyed nouveaux de New Ritual Reward (mise à jour du mod).
  - Passés en `OBSOLETE` (sans effet en jeu) : `textKey`/`labelKey` (identifiants, voir `--audit-keys`), textes de quête vanilla attribués à tort à Better Exploration Loot et MHLAC (ce dernier n'a aucun patch), 2 clés `Fabrication.modExtensions.1` de ProgressionLESS Education (indice d'extension, cause non liée aux changements du jour).
  - Synchronisé le 27/11 : les 15 mods du pack dont les traductions ont changé.
- **Réextraction du 27/11/2026, second lot** (157 mods ayant des pensées ; 25 359 traductions conservées, aucune perdue) : 260 `labelSocial` de pensées d'opinion à `TODO` dans 34 mods (règle `implicit-rules.json`) : reprendre `label` en accordant au genre comme l'officiel (`{PAWN_gender ? : e}` = celui qui a l'opinion, `{OTHERPAWN_gender ? : e}` = l'autre), ou le recopier s'il n'y a rien à accorder. Museums : les 3 enseignes sont de nouveau traduites (exception `translateAnyway`, choix de l'utilisateur ; une partie sauvegardée avec le libellé anglais perd une fois son choix d'enseigne). À vérifier en jeu.
- **Marques « Auto (…) : à relire » rétablies** le 27/11/2026 : la fusion d'une réextraction les effaçait (défaut ancien de l'outil, corrigé). 5 372 marques réinsérées depuis les sauvegardes d'avant les deux réextractions du jour (144 mods), seulement là où la traduction n'avait pas changé. Les réextractions antérieures au 27/11 ont pu en effacer d'autres, sans sauvegarde pour les retrouver : ces traductions automatiques ne sont plus signalées comme à relire.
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
