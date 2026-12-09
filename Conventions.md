# Conventions de traduction

Règles suivies pour toutes les familles du pack. Les termes un par un sont dans [`Glossaire.csv`](Glossaire.csv) : un terme vaut pour les mods de sa colonne `mods`, sauf s'il porte `générique` dans la colonne `portee` (nom forgé de matériau ou de ressource repris par d'autres mods : deepchem, astrofuel, vaccolithe ; à marquer ainsi à la validation) ; un champ contenant « ; » se met entre guillemets. Ce fichier n'est pas déployé : `Deploy-Mod.ps1` ne copie que les dossiers des familles.

Source des règles : la traduction française officielle de Core et des DLC (Royalty, Ideology, Biotech, Anomaly, Odyssey), mesurée sur les fichiers `DefInjected` et `Keyed` du jeu (relevé du 19/11/2026). Quand un comptage est donné, il vient de ce relevé.

## 0. Méthode : les termes d'abord

Pour chaque mod, et pour chaque famille, avant la traduction complète :

1. **Relever les termes nouveaux** : noms de factions, d'objets, de ressources, de mécanismes, d'onglets, mots inventés. Ce sont ceux qui sont absents de `Glossaire.csv` et de la traduction officielle.
2. **Chercher l'existant** dans cet ordre :
   - le glossaire ;
   - la traduction officielle : `Officiel.csv` (anglais → français de Core et des DLC, régénéré par `New-Officiel.ps1` ; colonne `variantes` > 1 = l'officiel n'est pas cohérent, choisir la forme la plus fréquente ou la plus juste) ;
   - nos traductions dans `TranslationExtractTool\out\` (`grep` sur le terme anglais) ;
   - les traductions de référence ([Fr] de Joedox, Qux, Noxpor).
3. **Proposer les termes à l'utilisateur** avec leur contexte (texte anglais, mod, ce que fait l'objet) et une recommandation. Ne pas fixer seul un terme nouveau qui revient souvent ou qui structure le mod.
4. **Les inscrire dans le glossaire** (statut `validé`, ou `proposé` en attendant), puis seulement traduire le mod.
5. **Quand un terme validé change**, le remplacer partout dans `out\` en vérifiant les accords :
   - le genre (« armure » → « sarcophage » : passage au masculin) ;
   - l'élision (« d'armure » → « de sarcophage ») ;
   - les formes au pluriel et au féminin.

   Il faut aussi relancer `Sync-Translations.ps1`.

Pendant la traduction :
- **Formes de PawnKind** (`labelPlural`, `labelFemale`, `labelFemalePlural`) : la mémoire de traduction les remplit avec le masculin singulier, il faut les accorder à la main.
- **Forme féminine des traits** (`degreeDatas.<degré>.labelFemale`, décision du 27/11/2026) : extraite pour chaque degré de trait, absente de l'anglais. Écrire le libellé accordé (« repoussante », « travailleuse acharnée »), ou recopier le libellé s'il est invariable (« beauté angélique », « pyromane »). Comme l'officiel (37 traits de Core et Biotech : « abrasive », « nerveuse »).
- **Élision** : « de » et « que » devant une voyelle ou un h muet (« prothèse d'orteil », jamais « de orteil »).
- **Symboles** (`{PAWN_...}`, `[PAWN_...]`, `{0}`, `TargetA`) : les garder tels quels. Les possessifs anglais peuvent disparaître si le français n'en a pas besoin.

## 1. Vocabulaire

- **Reprendre le terme officiel** quand il existe, même s'il est discutable, sauf écart validé et noté dans le glossaire (colonne `officiel`). Exemple d'écart : *incendiary launcher* = « lanceur incendiaire » et non « lance-flammes ».
- **Chercher une traduction existante dans `out\`** avant de fixer un terme nouveau (cas « rachis de contrôle », déjà employé dans le mod Control Spine).
- Les noms de ressources gardés en anglais par l'officiel restent en anglais, ainsi que leurs dérivés : *chemfuel*, *deepchem*, *smokeleaf*, *mechanitor*.
- *Pawn* = « colon », jamais « pion ».
- *Mechanoid* / *mech* = « mécanoïde », en forme complète partout où elle tient, par cohérence. « méca » seulement quand la place manque vraiment (libellé court, bouton) ; jamais « mécha » (décision du 19/11/2026). L'officiel n'a que « mécanoïde », ou « mech » invariable dans quelques libellés. **Exception de la série Aoba** (DMS, Fortified, USAC, Cinders, Exosuit et extensions ; décision du 21/11/2026) : leurs robots de guerre et les machines pilotées sont des « méchas » (*mech*, *mecha*) ; les robots à taille humaine sont des « automatroïdes » (*automatroid*) ; « mécanoïde » reste pour les mécanoïdes de RimWorld, quand l'anglais dit *mechanoid* (« construit à l'image d'autres mécanoïdes », fiches d'information de Fortified sur le contrôle par un mechanitor).
- Vouvoiement du joueur (« vous ») : 1 453 occurrences contre une poignée de « tu », qui sont des dialogues.
- **Générateurs de noms** (règles `RulePackDef` et fichiers `Strings/Names`, `Strings/Words`) : un nom fait de **mots qui ont un sens** se traduit (*Scratch*, *Rose*, *Fang* → « Griffe », « Rose », « Croc »), comme l'officiel pour les noms tribaux, construits avec `[Color]` et `[Animal]` traduits. Un nom **inventé** (syllabes, noms propres : prénoms Spiralborn *Gildarin*, *Quessiel*) reste tel quel. Décision du 21/11/2026 (cas Fer'Liebor). Les mots retenus sont proposés à l'utilisateur comme les autres termes (§0).
- **Générateurs bâtis sur la grammaire anglaise** (pluriel par `s`, passé par `ed`, `'s`, « The … ») : réécrire la liste en français plutôt que traduire mot à mot ; la liste traduite peut avoir d'autres symboles et un autre nombre de règles. Chaque nom a ses formes toutes faites (`le/la/l'`, `les`, `du/de la/de l'`, `des`, `mon/ma`, `un/une`, version en majuscule pour le début de titre, symbole suffixé `Cap` : deux symboles ne doivent pas différer par la seule casse) ; à côté d'un nom, seulement des adjectifs épicènes (*énigmatique*, *barbare*) ou des compléments invariables (*de métal*, *sans fin*) ; les genres d'œuvre tous masculins, précédés de « un » seulement (pas « le album »). Décision de l'utilisateur du 09/12/2026 (titres d'affiches de Marketable Craftsmanship, générateur `out\tleno.marketablecraftsmanship\Generer-Affiches.ps1`, à relancer sur une sauvegarde à `TODO` si le mod change).
  **Majuscules des noms générés** : en anglais le jeu met une majuscule à chaque mot du nom (`ToTitleCaseSmart`), en français seulement à la première lettre du nom complet (`LanguageWorker.ToTitleCase` → `CapitalizeFirst`, vérifié dans le code le 21/11/2026). Le premier mot peut rester en minuscule ; tout mot qui doit porter une majuscule ailleurs (nom de famille, second prénom) l'écrit lui-même, comme l'officiel avec ses listes `_Cap` (`[WordTribal_Cap]`). Cas Fer'Liebor : préfixes de nom de famille « Ardoise », « Marbre »… → « Griffure Ardoisesang ».

## 2. Majuscules

Le jeu met lui-même la majuscule à l'affichage (`LabelCap`). Les libellés s'écrivent donc **en minuscules**, sauf les noms propres. Exceptions officielles : quelques titres.

| Type de texte | Officiel (min. / maj.) | Règle |
|---|---|---|
| `ThingDef.label` (objets, bâtiments, armes) | 2 115 / 243 | minuscules (les majuscules officielles sont surtout des effets « Particule ») |
| `ResearchProjectDef.label` (recherches) | 156 / 5 | minuscules |
| `DesignationCategoryDef.label` (onglets Architecte) | 15 / 0 | minuscules |
| `RecipeDef.label`, `HediffDef`, `TraitDef`, `PawnKindDef`, `AbilityDef`, `TerrainDef`, `WorkGiverDef` | quasi tout en minuscules | minuscules |
| `ThoughtDef.label` (humeurs) | 1 173 / 63 | minuscules |
| `StatDef.label` | 212 / 31 | minuscules |
| `WorkTypeDef.label`, `StatCategoryDef`, `ConceptDef`, `ScenarioDef` | majuscules | majuscule initiale (titres) |
| `RitualOutcomeEffectDef.outcomeChances` (résultat d'un rituel) | 11 / 77 | majuscule initiale (relevé du 24/11/2026) |
| `StorytellerDef.label` | — | nom propre + qualificatif traduit, voir §5 |

Noms propres qui gardent leur majuscule :
- les noms de mods ou de marques (*Dead Man's Switch*, *Rim of War*, *Dragoon*, *Exosuit*) ;
- les fêtes (*Frostivus*) ;
- les noms de drogues ou de boissons, comme l'officiel *Yayo* et *Flake*.

Les sigles restent en capitales (DMR, FM, PDW, ADP, USAC).

**Interfaces des mods** (vérifié par décompilation le 19/11/2026) : un def propre à un mod n'est capitalisé que si le mod affiche son libellé avec `LabelCap`. Avant de changer la casse d'un nouveau type, vérifier son code.

| Affichage | Types de def | Règle |
|---|---|---|
| `LabelCap` (majuscule ajoutée) | Better Architect (onglets), noms de tourelles de Vehicle Framework (`VehicleTurretDef.label`), Better Research Menu (`ResearchClusterDef`), Aquariums (décorations), PipeSystem (`ProcessDef`), Character Development (`WQ_BaseDef`), catégories de Tweaks Galore, onglets de recherche (`ResearchTabDef`) et colonnes de tableau (`PawnColumnDef`) du jeu, `JobDef.reportString` du jeu | minuscules |
| tel quel, en titre ou en liste | fonds d'écran de VBE (menu déroulant), emplacements de Sandy's RPG Inventory (infobulle), modes de tir des tourelles de Vehicle Framework (`VehicleTurretDef.fireModes.N.label` : « Rafale », « Auto »), nœuds de l'arbre d'améliorations de Vehicle Framework (`UpgradeTreeDef`), emplacements d'Exosuit (`Exosuit.SlotDef`, `WalkerGear.SlotDef`), camouflages et compagnies de Fortified (`FFF_CamoDef`, `CompanyDef` : « Équipe antichar », 08/12/2026, à vérifier en jeu), menus de XmlExtensions (`SettingsMenuDef`), catégories de ModSettingsFramework (`ModOptionCategoryDef`), produits USAC (`USACProductDef`) | **majuscule initiale** |
| tel quel, en milieu de phrase | compagnies d'Ancient Corps (`CompanyDef`, inséré dans « Il s'agit d'une {1} rattachée à {0} ») | minuscules, et un nom féminin (« équipe », « batterie »), car la phrase dit « une » |

**Noms de modèles et de marques** (décision du 21/11/2026) : un nom d'unité, d'arme ou de véhicule donné exprès dans une autre langue est un nom de modèle ou de marque. Il garde sa langue et sa majuscule : unités DMS en allemand (Soldat, Grenadier, Kanonier, Jaeger), en anglais (Pioneer, Sniper, Lady, Armiman, Maiden, Arquebusier, Gatekeeper → « Gardien », déjà traduit) ou en russe (Krepost, Okhotnik, Zabor…).

**Les noms de mécanoïdes sont en minuscules** dans l'officiel, même latins : « tesseron », « diabolus », « centurion », « légionnaire », « cyclope ».

## 3. Onglets du menu Architecte

L'officiel nomme les onglets par des **noms**, en minuscules : « structures », « mobilier », « production », « énergie », « sécurité », « divers », « sols », « zones », « ordres », « température », « loisirs », « vaisseau ». Pour les DLC : « biotech », « idéologie », « anomalie », « odyssée ».

- Un onglet exprimé par un verbe en anglais se traduit par le nom correspondant : *Build* → « construction », *Make* → « fabrication », *Store* → « stockage », *Automate* → « automatisation », *Manage* → « gestion », *Plan* → « planification ».
- Le terme officiel du même def est prioritaire : *Furnish* (def `Furniture`) → « mobilier ».
- Un sous-onglet qui qualifie l'onglet parent peut rester un adjectif : « terrestre », « aérien », « naval » sous « transport ».

## 4. Formes grammaticales selon le champ

| Champ | Forme officielle | Exemple officiel |
|---|---|---|
| `RecipeDef.label` | infinitif, minuscule ; opérations à l'article indéfini (« installer un/une X », « retirer un/une X ») | « installer un cœur surrénal », « retirer une glande d'armure » |
| `RecipeDef.jobString` | 3e personne du présent, majuscule, point final (« Fabrique » 83, « Installe » 53, « Retire » 28 ; forme nominale rare). Opérations à l'**article indéfini**, comme la description (« Installer un bras bionique sur un patient. ») : « Installe un » 33, « Installe une » 18, « Retire un » 17, « Retire une » 6 dans l'officiel ; l'article défini n'y apparaît que pour quelques retraits récents (« Retire la glande cutanovide », stérilet). Aligné le 08/12/2026 (844 textes) ; `Audit-Dette.ps1` le relève. | « Installe un bras bionique. », « Retire une glande d'armure. » |
| `JobDef.reportString` | 3e personne du présent, minuscule, point final | « apporte TargetB à TargetA. » |
| `WorkGiverDef.verb` / `.gerund` | infinitif / 3e personne, **minuscules** (inséré dans une phrase du menu) | « relâcher » / « relâche », « construire un toit » / « construit un toit » |
| `WorkTypeDef.verb` / `.label` | majuscule (titres de l'onglet Travail) | « Nettoyer », « Construire » |
| `ResearchProjectDef.description` | **comme l'officiel** (décision du 19/11/2026) : « Vous apprend… » (49) ou « Vous permet de… » (44), parfois l'impératif pour une action à mener (« Construisez… », « Accomplissez un rituel… »). Pas d'infinitif en tête (2 sur 161 dans l'officiel). L'anglais « Build turrets… » devient « Vous permet de construire des tourelles… ». L'existant a été repris le 21/11/2026 (`Dette_historique.md`). | « Vous permet de fabriquer des moquettes pour améliorer la qualité de l'environnement. » |
| `subject_gerund` (règles de livres) | « en » + participe présent, ou un nom avec son article (« la », « l' ») ; jamais l'infinitif ni le participe seul (relevé du 24/11/2026 : 116 noms en « la », 80 « en ») | « en chauffant à la bioferrite » |
| `RecipeDef.label` de gestation | « produire un X », comme Biotech | « produire un militoïde » |
| `ThoughtDef` (description) | 1re personne, accordée au genre du colon | « Je me sens un peu plus détendu{PAWN_gender ? : e} après ce verre. » |
| `ScenarioDef`, `GameStartDialog` | traduction fidèle, pas de limite stricte | |
| `stuffProps.stuffAdjective` (matériau, « table en … ») | nom du matériau, sans « en » (le jeu l'ajoute) ; **doit distinguer le matériau** : si le mod reprend l'adjectif d'un autre matériau (« wooden », « concrete »), mettre le nom propre au matériau (décision de l'utilisateur, 27/11/2026). La limite de longueur est dépassée sans souci. | « bois » (officiel), « bois d'anima », « béton armé », « béton préfabriqué » |

## 5. Narrateurs

Nom propre conservé et qualificatif traduit. L'officiel donne « Cassandra Classique », « Phoebe l'Amicale » (*Chillax*) et « Randy Hasard ».

- Forme courte quand elle sonne bien (« Randy Hasard »), sinon article + adjectif (« Phoebe l'Amicale »).
- Accorder au genre du narrateur (« Fan la Voyante », « Daji l'Immortelle »).
- Exemples du pack : Chelsea l'Amicale, Hansel Hordes (nom gardé), Han Mode-Hordes, Impératrice Infâme, Taylin Terraformeuse, Perry le Persévérant, Erin l'Excentrique.

## 6. Accord au genre du colon

L'officiel accorde les textes qui parlent d'un colon avec la syntaxe de genre du jeu, environ 1 800 fois. Les formes les plus fréquentes :

| Syntaxe | Occurrences |
|---|---|
| `{PAWN_gender ? é : ée : é(e)}` | 628 |
| `{PAWN_gender ? u : ue : u(e)}` | 121 |
| `{PAWN_gender ? : e}` | 115 |
| `{PAWN_gender ? un : une : un(e)}` | 90 |
| `{PAWN_gender ? le : la : le/la}` | 76 |

- Préfixes utilisés : `PAWN` (1 659), `ANYPAWN`, `OTHERPAWN`, `ANIMAL`, `SUBJECT`. Toujours employer **le préfixe présent dans le texte anglais**.
- Utiliser cette syntaxe dès qu'un adjectif ou un participe se rapporte à un colon nommé par un symbole (`{PAWN_nameDef}`, `[PAWN_nameDef]`…).
- Elle s'emploie aussi **sans symbole dans l'anglais**, quand le texte parle du colon concerné : humeurs à la 1re personne (« détendu{PAWN_gender ? : e} »), descriptions de souvenirs, etc. Les possessifs anglais (`{PAWN_possessive}`) peuvent être omis quand le français n'en a pas besoin (« son », « sa »).
- Les libellés de PawnKind ont des formes au féminin et au pluriel (`labelFemale`, `labelPlural`, `labelFemalePlural`). Les accorder, ne pas recopier le masculin singulier.
- Les traits aussi (`degreeDatas.<degré>.labelFemale`) : le jeu affiche cette forme pour une colonne (`TraitDegreeData.GetLabelFor`), sinon `label`. Pas de syntaxe `{PAWN_gender ? … }` dans le libellé d'un trait : la forme féminine a sa propre clé.
- Accorder aussi les métiers et noms de personne (`{PAWN_gender ? livreur : livreuse}`, `{PAWN_gender ? un : une} enfant`) et les pronoms écrits en dur (`{PAWN_gender ? Il : Elle}`). Sauf « colon », qui n'a pas de féminin (glossaire).
- `[PAWN_pronoun]` donne « il » ou « elle » : ne pas l'élider (`S'[PAWN_pronoun]` donnerait « S'elle ») ; écrire `{PAWN_gender ? S'il : Si elle}`. `[PAWN_objective]` (« le »/« la ») ne remplace pas « l' » devant un auxiliaire : `l'a formé{PAWN_gender ? : e}`.
- Vérifié en jeu (22/11/2026) : humeurs, historiques, lettres d'états mentaux. Dans la grammaire (interactions, règles de nom), même syntaxe avec le préfixe du symbole (`{RECIPIENT_gender ? : e}`) ; le résolveur la traite (`GrammarResolver.ResolveAllFunctions`). Deux colons au pluriel : masculin par défaut.
- **Nom d'objet inséré sans genre connu** (`{0}` = libellé d'une navette, d'un bâtiment…) : le jeu ne donne pas son genre, préférer une tournure neutre sans accord. Décision du 22/11/2026 : « {0} peut de nouveau décoller. » pour `CompLaunchable.cooldownEndedMessage` (l'officiel écrit « {0} est prêt à être lancé à nouveau. », faux avec « navette » ; le remplacement de l'officiel est mis de côté).

## 7. Typographie

**Ponctuation française** (décision du 19/11/2026) : guillemets « » et espace insécable U+00A0, appliqués par `TranslationExtractTool\Fix-Typography.ps1` (à relancer après chaque lot ; `-WhatIf` pour un aperçu). L'officiel le fait aussi en partie : 128 insécables avant `:` et des « » avec espaces.

| Point | Officiel | Règle du pack |
|---|---|---|
| Avant `:` `;` `!` `?` | espace simple surtout (4 537 avant `:`), parfois insécable | **espace insécable**, ajoutée si elle manque (« Attention : ») ; un groupe `?!` reste collé |
| Guillemets | mélange : `"` (211) et « » (74) | **« »** avec espaces insécables à l'intérieur (« bonjour ») ; les `"` droits sont convertis |
| Exceptions | | heures et rapports (10:30), adresses (`://`), contenu des `{symboles}` et `[symboles]`, partie avant `->` dans les règles de texte |
| Apostrophe | droite `'` (14 954) contre `’` (1 593) | apostrophe droite |
| Points de suspension | `...` (268) contre `…` (83) | `...` |
| Pourcentage | | **espace insécable avant %** après un nombre ou un symbole (« 25 % », « {0} % ») ; ajoutée par `Fix-Typography.ps1` depuis le 21/11/2026 |
| Ligatures | « cœur », jamais « coeur » | toujours œ |
| Tiret d'incise | « — » rare | virgules ou deux-points de préférence |

**Textes générés (règles `rulesStrings`, `RulePackDef`)** : le jeu met une majuscule à la première lettre après `:`, `!`, `?`, un retour à la ligne ou un point suivi d'une espace (`GenText.CapitalizeSentences`, appelée par `GrammarResolver.Resolve` sur chaque texte généré ; pas après `;` ni `,`). Dans une règle, « … de précision : une lecture captivante » s'affiche donc « … : Une lecture captivante ». Avant une suite en minuscule, écrire `;` (proposition complète), une virgule, « car » ou un point. Les deux-points restent possibles devant un titre ou un sous-titre (« Récits : Chroniques du jugement »). Constaté en jeu le 02/12/2026 (Alpha Books).

## 8. Longueur

La limite indiquée par l'extracteur est un repère :
- **souple** pour les noms d'objets, de sols et de recettes ;
- **stricte** pour les boutons et pour les stats affichées sur une ligne.

Un dépassement de quelques caractères est accepté si raccourcir rendrait le texte artificiel.

**Recherche qui porte le nom d'un bâtiment** (Progression, VFE…) : elle reprend le nom complet du bâtiment, tel qu'il est traduit dans son mod (« grand établi de forgeron électrique », « radiateur à gaz »), même au-delà de la limite du bouton de l'arbre de recherche. Pas de forme courte propre à la recherche (« grande forge »). Décision de l'utilisateur du 05/12/2026.

## 9. Comportement du jeu vérifié dans le code (décompilation)

Déplacé de `Dette.md` §6 le 09/12/2026. Ce qui fonde les règles ci-dessus ; à compléter à chaque nouvelle vérification.

- `JobDef.reportString` (19/11/2026) : le jeu met la majuscule (`Pawn.GetJobReport()` et la file d'attente appellent `CapitalizeFirst()`). Les minuscules sont correctes.
- Libellés des interfaces propres aux mods (19/11/2026) : résultats dans Conventions §2, « Interfaces des mods ». À vérifier de la même façon pour tout nouveau type de def propre à un mod, avant de changer sa casse.
- `{X_gender ? … }` (22/11/2026) : résolu dans les textes formatés et dans les textes de grammaire quand le mod fournit les constantes du colon (`GrammarResolver.ResolveAllFunctions`, `RulesForPawn`).
- Clé en double (22/11/2026) : DefInjected et Keyed, le dernier fichier chargé l'emporte (`SetOrAdd`), avec une ligne « Duplicate » dans le rapport pour un DefInjected (pour un Keyed : seulement en double dans un même fichier, voir le point suivant) ; pour une liste entière, le fichier est abandonné.
- Ordre des dossiers d'un mod et clés Keyed (09/12/2026, jeu 1.7) : `ModContentPack.InitLoadFolders` ajoute les dossiers de `LoadFolders.xml` **en ordre inverse** (`AddFolders` parcourt la liste de la fin au début) et `LoadedLanguage.AllDirectories` les lit dans cet ordre : dans un mod, le dossier listé **le plus haut** est chargé en dernier. Pour une clé Keyed, le contrôle « Duplicate keyed translation key » ne vaut que dans un même fichier ; d'un fichier à l'autre, `keyedReplacements.SetOrAdd` garde le dernier chargé, **sans rien écrire au rapport**. Avant le 09/12/2026, une clé Keyed de deux mods d'une même famille affichait donc la traduction du mod listé le plus haut (Hospitality devant Storefront : l'inverse de l'anglais) ; depuis, la synchro répartit les Keyed comme les DefInjected (« O sans P », « commun O1 + O2 », gagnant par paire).
- defName à point (22/11/2026) : la clé DefInjected est coupée au premier point (`path.Split('.')[0]` dans `DefInjectionPackage`), `<rep><path>` compris. Menus XML Extensions : chaque élément accepte `tKey`, `tKeyTip`, `tKeyMessage` et affiche le Keyed de la langue active s'il existe ; autres types : seul un patch qui remplace l'anglais est possible.
- defName commençant par un chiffre : clé écrite comme balise XML invalide, tout le fichier est rejeté ; l'outil écrit `<rep>` depuis le 24/11/2026. Essayé seulement hors du jeu (`matathias.empire`) : aucun mod de `out\` n'en a besoin.
- TKey des quêtes (24/11/2026) : `TKeySystem.BuildMappings` n'utilise que `TKeySystemHardcodedMapping` (Core et DLC) ; les attributs `TKey` des mods sont ignorés.
- Handles de liste (24/11/2026) : `TranslationHandleUtility.NormalizedHandle` met `_` devant une valeur toute en chiffres ; une clé `stages.1` est lue comme un rang.
- Traits au féminin (27/11/2026) : `TraitDegreeData.GetLabelFor(Gender)` renvoie `labelFemale` pour une colonne s'il est renseigné, sinon `label` (`labelMale` existe aussi, inutile : `label` est au masculin).
- Scénarios (27/11/2026) : `ScenarioDef.PostLoad` copie `label` et `description` dans `scenario.name` / `scenario.description` avant l'injection ; la liste des scénarios affiche ces champs, une traduction de `label` seule n'y apparaît pas. Même schéma pour `SkillDef.label` (copie de `skillLabel`).
- Defs générées (27/11/2026) : `PlayDataLoader` injecte les traductions (`InjectIntoData_BeforeImpliedDefs`) avant `GenerateImpliedDefs_PreResolve` ; recettes `Make_*`, terrains de roche, catégories de touches sont composés avec le Keyed et les libellés déjà traduits, sans clé à fournir.
- `TradeRequest.LetterTextFavorReceiver` (24/11/2026) : « Qui doit recevoir la faveur [asker_faction_royalFavorLabel]… » est la phrase officielle ; gardée telle quelle dans Trader Ships, Better Traders Guild et Alpha Crafts (décision de l'utilisateur).
