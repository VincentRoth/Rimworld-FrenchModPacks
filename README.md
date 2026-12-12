# Dibolic French Mods Pack

Traductions françaises de 949 mods RimWorld, réparties en 20 mods (un par famille) dans un seul dépôt. Chaque mod ne charge la traduction d'un mod que si celui-ci est actif (`IfModActive` dans `LoadFolders.xml`), et seules les entrées réellement traduites remplacent le texte anglais.

| Dossier | Famille | Mods | Principaux mods |
|---|---|---|---|
| `FrenchPack_VanillaExpanded` | Vanilla Expanded | 162 | Vanilla Genetics Expanded, Vanilla Furniture Expanded - Props and Decor, Vanilla Ideology Expanded - Memes and Structures, Vanilla Factions Expanded - Medieval 2… |
| `FrenchPack_Alpha` | mods Alpha | 24 | Alpha Animals, Alpha Memes, Alpha Genes, Alpha Prefabs… |
| `FrenchPack_Aoba` | AOBA (Dead Man's Switch, Cinders, Exosuit, Fortifications) | 50 | The Dead Man's Switch, Cinders of the Embergarden, Ancient urban ruins, Ascension Megacorp… |
| `FrenchPack_HighTech` | Haute technologie (ex-CeleTech, 12/12/2026) | 10 | CeleTech Arsenal - Shuttle Extension, CeleTech Arsenal MKIII, Fray of the Fog, Sunset Technology 3, Ushankas Hacking Expansion… |
| `FrenchPack_Progression` | Progression | 64 | Progression: Arsenal, Character Development, Progression: Furniture, Worldbuilder… |
| `FrenchPack_Psycasts` | psycasts | 40 | Vanilla Psycasts Expanded, Psycasts², VPE - Mechanitor, Better autocasting for Vanilla Psycasts Expanded… |
| `FrenchPack_Odyssey` | Odyssey | 46 | Vanilla Gravship Expanded - Chapter 2, Vanilla Gravship Expanded - Chapter 1, Vanilla Landmarks Expanded, Gravship Voyage… |
| `FrenchPack_Anomaly` | Anomaly | 29 | Protocol Anomaly: Syndicate, Dlc collaboration - Void universe, Better Distress Call, Cosmic Monoliths… |
| `FrenchPack_Biotech` | Biotech (gènes, mécanoïdes, enfants) | 55 | ReSplice: Charmweavers, Erin's Auraeyl, The Gilded Spiral - Brimstone Angels, Childhood Backstories… |
| `FrenchPack_Vehicules` | véhicules | 20 | Vanilla Vehicles Expanded, Vehicle Framework, VVE - Secondary Weapons, Vanilla Vehicles Expanded - Tier 3… |
| `FrenchPack_Medecine` | médecine et implants | 35 | Integrated Implants, Medical Expansion - Vaccines, Expanded Prosthetics and Organ Engineering - Forked, More Archotech Garbage (Continued)… |
| `FrenchPack_Equipement` | armes et équipement | 36 | Sunset Technology 3, More Persona Traits, Ushankas Hacking Expansion, Simple sidearms… |
| `FrenchPack_Construction` | construction et mobilier | 71 | Flooring Floors, Flooring floor patches, Ultimate Concrete Patcher, RimForge… |
| `FrenchPack_Production` | production et travail | 25 | More Useful Materials, Recipes of the Rim, Axen's Power Priority… |
| `FrenchPack_Factions` | factions, quêtes et commerce | 59 | RimPacts - Diplomacy Overhaul, Research Commission, Hospitality (Continued), Don't Trash This… |
| `FrenchPack_Colons` | colons | 39 | Dubs Bad Hygiene, Romance On The Rim, Intimacy - Gender Works, Way Better Romance… |
| `FrenchPack_Ideologie` | idéologie | 45 | Worksites Expanded, Breeding Ritual, ATH's styles Norse, ATH's style Draconic… |
| `FrenchPack_Biomes` | biomes, plantes et animaux | 26 | LandingZone, ReGrowth 2, Fabled Cervidae, Biomes! Fossils… |
| `FrenchPack_Interface` | interface | 86 | Pawn Editor Forked, Loading Progress, Modern Notifications, Research Reinvented… |
| `FrenchPack_Other` | autres mods | 30 | Fray of the Fog, [FSF] FrozenSnowFox Tweaks, Tweaks Galore, EBSG Framework… |

Le `packageId` de chaque mod est `dibolic.FrenchModsPack.<famille>` (dossier sans `FrenchPack_`).

La liste exacte par famille est dans `Families.json`. Elle est générée depuis l'inventaire par `Inventaire\Export-Families.ps1` : pour déplacer un mod, modifier `Inventaire\Choix_familles.csv`, régénérer l'inventaire, réexporter, puis relancer la synchronisation. L'avancement s'affiche avec `.\Status-Translations.ps1` (`-Detail` pour le détail par mod).

L'inventaire de tous les mods actifs à traduire, avec une famille proposée pour chacun, est dans `Inventaire\` (voir `Inventaire\README.md`, régénéré par `Inventaire\New-Inventaire.ps1`).

## Méthode

1. Extraire les textes avec `TranslationExtractTool` (sortie dans `TranslationExtractTool\out\<packageId>\Languages\French\`).
2. Remplacer chaque `TODO` par le texte français. Le commentaire `Limite:` au-dessus de l'entrée indique la place disponible à l'écran ; conserver les éléments `{0}`, `[...]`. La limite est un repère : le français doit rester naturel et reprendre le vocabulaire officiel du jeu (fichiers français de Core et des DLC). Un libellé qui dépasse de quelques caractères est acceptable si le raccourcir le rendrait artificiel.
3. Vérifier : `TranslationExtractTool\extract.cmd --check TranslationExtractTool\out\<packageId>\Languages\French`.
4. Copier le travail terminé dans le pack :
   ```
   powershell -NoProfile -ExecutionPolicy Bypass -File .\Sync-Translations.ps1
   ```
   `-WhatIf` affiche seulement les comptes ; `-Only <packageId>[,<packageId>…]` ne recopie que ces mods. Seules les entrées traduites sont copiées. Détail : « Fonctionnement de la synchro ».
5. Régénérer les images de présentation si besoin : `.\New-Previews.ps1` (630x330).
6. Déployer dans le jeu : `.\Deploy-Mod.ps1` (`-WhatIf` d'abord, `-Only FrenchPack_Biotech` pour un seul mod). Après le regroupement du 18/11/2026, les anciens dossiers `FrenchPack_Genes`, `_Cinders`, `_DeadManSwitch`, `_Exosuit` et `_Fortifications` déjà copiés dans `Mods\` ne sont plus mis à jour : les supprimer à la main et activer `FrenchPack_Biotech` et `FrenchPack_Aoba` à leur place. Le script récupère d'abord dans le pack les fichiers que le jeu écrit dans `Mods\` à la publication (10/12/2026) : `About\PublishedFileId.txt` (arrêt sans rien modifier si l'ID diffère de celui du pack) et `Assets.zip` avec ses compagnons (`.fingerprint`, `.roles`, `.stamps` ; lot du pack gardé si `Mods\` en a perdu). Les committer ensuite. Nouvel ID : relancer `Sync-Translations.ps1 -AboutOnly` et `New-CollectionDescriptions.ps1`.

## Fonctionnement de la synchro

### Versions du jeu (1.7 seule)
Le pack ne vise que la **1.7** (décision de l'utilisateur du 09/12/2026, avant la première publication) :
- `<famille>\1.7\T\<code>` + bloc `<v1.7>` de `LoadFolders.xml` : sortie de la synchro (`$GameVersion`, variable en tête de `Sync-Translations.ps1`). Les chemins plus bas (`T\<code>`) s'entendent sous ce dossier.
- `About.xml` déclare toutes les versions présentes dans `LoadFolders.xml` (aujourd'hui 1.7 seule).
- Mécanisme gardé pour une future version : la synchro recopie tel quel le bloc d'une autre version (`<v1.x>`, traduction figée dans `<famille>\1.x\T`) et le déclare dans `About.xml`. Méthode : `Methode.md`, « Passage à une nouvelle version du jeu ».
- **1.6 retirée le 09/12/2026** : du 06/12 au 09/12, chaque famille gardait une traduction 1.6 figée (`<famille>\1.6\T`, bloc `<v1.6>`, état de `out\` au commit `be654c5e`). Jamais publiée, sans les corrections de dette et les ajouts faits depuis : supprimée avant la première publication. Elle reste dans l'historique git du pack ; pour la refaire, synchroniser depuis une copie de `out\` à `be654c5e` avec `$GameVersion = '1.6'`.
- Gel 1.6 (historique) fait à partir d'une synchro **complète** de `out\` (et non de l'ancien `T\`) : les synchros `-Only` avaient laissé dans l'ancien `T\` 30 fichiers périmés (clés chargées deux fois, ex. `FSF_Core_Settings` dans une vingtaine de dossiers), 9 fichiers d'une ancienne répartition et 4 dossiers conditionnels jamais écrits ; mêmes traductions, sans ces restes (décision de l'utilisateur du 06/12/2026). Une synchro `-Only` ne nettoie que les dossiers des mods choisis : refaire une synchro complète après des changements de répartition (dossiers « O sans P », communs).

### Ce qui est copié
- Les entrées encore à `TODO` ne sont **pas copiées** : un fichier inachevé ne peut jamais remplacer l'anglais par « TODO » en jeu.
- **Clé non valide comme balise XML** (defName commençant par un chiffre) : entrée `<rep><path>clé</path><trans>texte</trans></rep>`, traitée comme les autres.
- **Images traduites** : `out\<packageId>\Textures\**` (`.png`, `.dds`) est copié dans `<famille>\T\<code>\Textures\**`, **au même chemin relatif que dans le mod** (pas de sous-dossier `<code>`). Le jeu prend une texture dans le dernier mod chargé qui l'a (`ContentFinder.Get`) ; la famille est chargée après le mod (`loadAfter`) et son dossier seulement si le mod est actif (`IfModActive`). Garder le nom, la taille et le format de l'image d'origine.
- **Fichiers de mots** : `out\<packageId>\Languages\French\Strings\**\*.txt` (listes des générateurs de noms, titres…) est copié dans `T\<code>\Languages\French\Strings\**`, au même chemin relatif (le jeu cherche le fichier par ce chemin, dans la langue active d'abord). Un fichier où une ligne est encore à `TODO` n'est pas copié : la liste anglaise reste utilisée. Deux mods d'une même famille au même chemin : seul le premier est copié (avertissement).
- **Ordre de chargement** (`About.xml`, `loadAfter`) : chaque famille se charge après ses mods, puis après les traductions françaises tierces installées (actives ou non) : les gros packs (`$MegaPacks` en tête de `Sync-Translations.ps1` : Qux `qux.traductions`, Bobi `bobi.tradfr` depuis le 09/12/2026) pour toutes les familles, même s'ils ne sont pas installés ici, les autres (`[Fr]` de Joedox, Noxpor…) quand elles visent un mod de la famille. Notre traduction l'emporte donc si les deux sont actives. Liste lue dans `Inventaire\Traductions_tierces_cibles.csv` (écrit par `Inventaire\New-Inventaire.ps1`, même avec `-SkipScan -SkipMeasure` ; seulement les mods dont le nom indique une traduction française). Après l'installation ou la désinstallation d'une traduction tierce : relancer l'inventaire puis `.\Sync-Translations.ps1 -AboutOnly`.
- **`-AboutOnly`** (quelques secondes, aucune traduction recopiée) : régénère `About.xml` et `Steam_Description.txt` de toutes les familles. Pour un mod **retiré** d'une famille dans `Families.json`, il enlève aussi sa ligne de `LoadFolders.xml` et son dossier `T\<code>`. Il avertit quand il ne suffit pas : mod passé dans une autre famille (commande `-Only` à lancer, affichée), ou dossier conditionnel (patch, clé commune, priorité) qui cite un mod retiré d'une famille par ce même lancement (synchro complète). Un mod qui modifie le mod traduit sans être traduit lui-même (ex. `fluffy.worktab`, dossier « Pawn Table Grouped sans Work Tab ») ne déclenche plus l'avertissement (corrigé le 09/12/2026).
- **Patchs générés par l'extracteur** (menus XML Extensions dont le defName contient un point) : `out\<packageId>\Patches\*.xml` est copié dans `<famille>\T\<code>\Patches\<code>\`, si le mod a au moins une entrée traduite. Ces patchs ajoutent seulement des clés `tKey` ; le texte français est en Keyed (vérifié en jeu le 24/11/2026). Ne pas les éditer à la main.

### Dossiers et fichiers générés
- Chaque famille est un seul mod pour le jeu, qui ne charge qu'une fois un même chemin relatif de fichier : les fichiers de chaque dossier sont donc rangés dans un sous-dossier à son nom, sinon deux mods traduits de la même famille se masqueraient. Les dossiers portent un code court (`T\<code>\…\DefInjected\<Type>\<code>\…`, 6 caractères du SHA1 du packageId, nom en clair en commentaire dans `LoadFolders.xml`) pour que les chemins installés restent sous 255 caractères (limite de Windows sans chemins longs).
- `LoadFolders.xml` et `About\About.xml` de chaque mod sont régénérés (un mod n'y apparaît qu'à partir de sa première entrée traduite ou image traduite), ainsi que `Steam_Description.txt`. `-WhatIf` affiche seulement les comptes.
- **Description Steam des packs** (10/12/2026) : `<famille>\Steam_Description.txt` renvoie à la collection de la famille ; depuis le 12/12/2026, il se termine par la liste compacte des mods (`[hr]`, titre « Liste des mods traduits », noms anglais triés, séparés par des virgules, sans liens, dans `[noparse]`), pour que la recherche du Workshop, qui lit aussi la description, trouve le pack par le nom d'un mod traduit. Limite de Steam : 8 000 octets ; au-delà, la synchro coupe la liste avec « … et N autres (voir la collection) » et un avertissement. Relevé du 12/12/2026 : Vanilla Expanded à 7 731 octets (environ 6 mods de marge), les autres sous 3 700. Le `[spoiler]` de Steam ne fait pas gagner de hauteur, d'où un seul paragraphe en fin de page. Modèle commun et renvois entre packs (Vanilla Expanded, Psycasts, Odyssey, Véhicules, Alpha) dans `Descriptions.fr.json`, clé `steam` ; présentation de la famille reprise de `Collections\Descriptions_collections.json`, la même que celle de la collection. Liens : `Collections\Ids_collections.csv` et `<famille>\About\PublishedFileId.txt`, sinon `LIEN_COLLECTION_<X>` / `LIEN_PACK_<X>` (listés par `-AboutOnly`, à relancer après chaque publication, puis recoller le texte sur Steam). La liste des mods reste dans `About.xml`, affichée par le jeu ; image : `About\Preview.png`, pas d'autre image prévue.

### Clés communes à plusieurs mods
- Clé modifiée par le patch d'un autre mod (fichiers `Patches_*.xml` de l'extracteur) et traduite des deux côtés : la traduction du mod d'origine O va dans un dossier « O sans P » (chargé si O est actif et P inactif), celle du mod P qui patche va dans un dossier « O avec P » de la famille de O (chargé si O et P sont actifs). Le texte chargé correspond ainsi aux mods actifs du joueur, une seule fois.
- Variantes conditionnelles (extracteur, `out\<O>\Variantes\<X>`, textes de O quand le mod X est actif, ex. Combat Extended) : la traduction de base de la clé va dans « O sans X » (`IfModNotActive`), chaque texte de variante dans « O avec X » (`IfModActive="X1,X2" IfModActiveAll="O"` : un des X, et O) ; deux textes différents pour une même clé s'excluent dans l'ordre. Une clé déjà commune à deux mods (« commun O1 + O2 ») garde la base seule (avertissement de la synchro, 4 clés de ProgressionLESS Kitchen).
- Clé définie par plusieurs mods sans patch (même def dans Progression et ProgressionLESS, par exemple) : si le texte anglais est le même, une seule traduction va dans un dossier « commun O1 + O2 », chargé si l'un des mods est actif. La traduction la plus fréquente est retenue ; les écarts sont listés dans `Inventaire\Cles_communes_a_harmoniser.csv`. Si le texte anglais diffère, un gagnant est désigné pour chaque paire de mods : d'abord `Inventaire\Priorites_cles.csv` (choix manuels `gagnant;perdant;raison`), puis aucun si les deux mods sont incompatibles (chacun garde son texte, cas Progression / ProgressionLESS), puis celui qui se déclare chargé après l'autre. La traduction du perdant va dans un dossier « M sans W » (`IfModNotActive` W). Les paires sans règle gardent leur traduction dans chaque mod (le jeu prend la dernière chargée). Toutes ces clés sont listées dans `Inventaire\Cles_texte_anglais_different.csv`, avec la colonne `resolution`.
- Ces règles valent pour les clés **DefInjected et Keyed** (type `Keyed` dans les CSV ; Keyed ajoutés le 09/12/2026). Pour une clé Keyed en double, le jeu garde sans rien signaler le dernier fichier chargé, et dans une famille les dossiers de `LoadFolders.xml` sont lus de bas en haut (`Conventions.md` §9) : sans répartition, c'était l'ordre des lignes qui choisissait le texte. Cas d'origine : Hospitality / Hospitality: Storefront (`GuestBoughtItem`), désormais « Hospitality sans Storefront » comme en anglais.
- Un dossier conditionnel qui concerne des mods de plusieurs familles est écrit dans chacune ; la copie de la deuxième famille n'est chargée que si le pack de la première est inactif (`IfModNotActive`), donc une seule fois quels que soient les packs utilisés.

### Synchroniser quelques mods
- **Un seul mod** : `-Only <packageId>[,<packageId>…]` ne recopie que ces mods (leur dossier `T\<code>`, textes et images, et les dossiers conditionnels qui les concernent) ; les autres dossiers restent tels quels. Tout est quand même calculé, et `LoadFolders.xml` / `About.xml` des familles concernées sont régénérés complets ; les autres familles ne sont pas touchées.

## Remarques

- Version visée : RimWorld **1.7** (1.6 retirée le 09/12/2026). L'extracteur n'exécute pas les patchs C# et ne voit pas les textes générés par le code du jeu (voir `TranslationExtractTool\README.md`).
- `qux.traductions` (« Traductions française de mods », Qux, workshop 2789325791) est un gros pack qui couvre plus de 300 mods, dont une partie de Vanilla Expanded, `vat.epoeforked` et `xmb.ancienturbanruins.mo`. Ce pack-ci les traduit aussi : ne pas activer les deux pour le même mod. Comme les `[Fr]` de Joedox, il sert de référence seulement (voir `Inventaire\README.md`).
- `bobi.tradfr` (« Megapack Traduction FR », Bobi, workshop 3848098956, vu le 09/12/2026) : gros pack du même genre (environ 270 mods, 1.6 et 1.7), qui se déclare chargé après Qux et les `[Fr]` de Joedox. Nos familles se chargent après lui (demande de l'utilisateur du 09/12/2026). Référence seulement, comme Qux ; pas encore dans l'inventaire (il n'est pas actif : relancer `New-Inventaire.ps1` avec scan pour mesurer ses cibles).
- The Dead Man's Switch (base), MobileDragoon et Synthetic ont aussi des traductions françaises de Noxpor (mods `[Fr]`) ; ne pas activer les deux pour le même mod.
- Pour publier, `About\PublishedFileId.txt` est créé uniquement par l'envoi sur Steam ; ne pas l'écrire à la main.
- Les mods qui embarquent déjà leur propre traduction française à jour (≥ 95 %) sont écartés (78 mods, dont Remove All Bodyparts (Continued)). Ceux dont le français est incomplet ou périmé sont traduits en entier (36 mods, dont EPOE Forked et Dubs Bad Hygiene) ; le détail est dans `Inventaire\Inventaire_mods.csv`. L'extracteur avec `--skip-shipped` n'extrait que ce qui manque.
- `FrenchPack_Aoba` regroupe les anciens packs Cinders, DeadManSwitch, Exosuit et Fortifications (mods d'AOBA et de Bread MO, et leurs extensions).

## Collections Steam (`New-Collections.ps1`)

Une collection Workshop par famille, contenant les **mods sources** traduits de la famille (pas les packs `FrenchPack_*`). `New-Collections.ps1 -Family <nom>` écrit `Collections\collection_<nom>.js`, un script à coller dans la console de la page **« Modifier la collection »** (`steamcommunity.com/sharedfiles/managecollection/?id=…`), connecté en propriétaire de la collection.

- **Contenu attendu** : mods de la famille (`Families.json`) traduits à plus de `-Threshold` % (50 par défaut, mesuré comme `Status-Translations.ps1`) ; un mod sans texte à traduire est retenu (signalé), de même qu'un mod gardé entier en anglais à dessein (ligne « * » d'`Inventaire\Textes_gardes.csv`, ex. Ultimate Colonist Name Generator) quel que soit le seuil. `-Exclude <packageId>` en écarte pour un essai.
- **Ajustements durables** (09/12/2026) : `Collections\Ajustements.csv` (`;`, UTF-8 BOM : packageId, action, workshopId, raison). Action `exclure` (ex. Configurable Dynamic Weapon Cooldown, déprécié au profit de Dynamic Weapon Cooldown) ou `id` = ID Workshop imposé, pour un mod installé en copie locale (ex. Better Architect Menu, 3563882422). Sans ligne `id`, un mod absent du workshop prend l'ID de `WorkshopIds.json` (repli qui ne jouait pas avant le 09/12, bogue de `@($null)`).
- **Publication retenue** : une seule par mod, celle qui déclare `-GameVersion` (1.7 par défaut) ; à défaut, la plus haute version déclarée inférieure (« repli de version », signalé : un mod 1.6 qui tourne en 1.7). Les `About.xml` du workshop sont lus en lecture seule (`WorkshopIds.json` n'en garde qu'une et peut dater d'avant la 1.7). Deux packageId distincts pour 1.6 et 1.7 : seul celui de `Families.json` compte (Enemy Mobile Dragoon Restored : l'ancien packageId n'y est plus, rien à exclure).
- **Utilisation** : le script affiche le diff (à ajouter, à retirer) et ne modifie rien ; `await collectionApply()` applique après confirmation (`{add:false}` ou `{remove:false}` pour limiter ; une requête toutes les 0,7 s) puis relance le diff de contrôle. `collectionDiff()` le réaffiche.
- **Pas de session à gérer** : le script utilise les fonctions de la page (`AddSpecifiedChildToCollection`, `RemoveChildFromCollection`, `g_sessionID`).
- **Piège** : la liste « Abonnements » de la page est plafonnée à 999 entrées. Un mod absent des listes est ajouté par la même requête `addchild` envoyée directement (testé sur Aoba, 08/12/2026). Ces points d'accès Steam ne sont pas documentés : en cas d'échec, la console affiche `Echec (success=…)`.
- **Collection des mods au français embarqué** (09/12/2026) : `New-Collections.ps1 -Registry` lit `Inventaire\Francais_embarque.csv` au lieu d'une famille et retient les lignes de qualité `bonne` hors du pack (règles : `Inventaire\README.md`, « Registre du français embarqué ») ; écrit `Collections\collection_FrEmbarque.js`. Description Steam de cette collection (BBCode, à coller à la main) : `Collections\description_FrEmbarque.txt`. `-Threshold` est sans effet ; `-Exclude` et `-GameVersion` s'appliquent ; l'ID Workshop du registre sert de repli.
- **Descriptions des collections de familles** (09/12/2026) : `New-CollectionDescriptions.ps1 [-Family <nom>]` écrit `Collections\description_<Famille>.txt` (BBCode, à coller à la main). Textes dans `Collections\Descriptions_collections.json` : modèle commun (validé sur Aoba), paragraphe de présentation de chaque famille, sections de renvoi (clé `renvois`) : « Série Vanilla Expanded » entre les collections Vanilla Expanded, Psycasts, Odyssey et Véhicules, « Alpha Vehicles » entre Alpha et Véhicules. Liens : pack lu dans `<famille>\About\PublishedFileId.txt`, collections dans `Collections\Ids_collections.csv` (`collection;workshopId;remarque`, nom court de la famille, plus `Tous` et `FrEmbarque`) ; un lien inconnu reste `LIEN_PACK` ou `LIEN_COLLECTION_<X>` et le script les liste : relancer après chaque publication. Commentaires fermés sur ces collections : le texte renvoie vers ceux du pack.
- La collection générale (tous les packs) reste manuelle (ID 3853462455).

## Relevé de la dette (`Audit-Dette.ps1`)

Déplacé de `Dette.md` §5 le 09/12/2026.

**Relevé** : `Audit-Dette.ps1` (lecture seule de `out`, écrit `Inventaire\work\Dette_releve.csv`, Claude peut le lancer). Il relève sur toutes les entrées traduites :
- syntaxe : raccourcis non développés (`§`, `}P{`), `{X_gender ? …}` sans `:`, accolades et crochets non appariés, `S'[X_pronoun]`, `[X_objective] a`, `TODO` dans un texte ;
- termes : « vie-morte », « stellique », « cataphractaire », « pion », « méca(s) », « méchanitor », « mécha » hors famille Aoba, message des navettes au masculin, tiret long ;
- majuscule initiale d'un `label` (hors types affichés tels quels, Conventions §2) ;
- descriptions de recherche à l'infinitif, `jobString` au nom ;
- encodage (08/12/2026) : texte mal décodé, de l'UTF-8 lu en Windows-1252 puis réenregistré (« dÃ©tail », « tripointes Ã  distance », « lâ€™arme ») ou octets invalides (U+FFFD), dans les XML et les fichiers de mots `Strings\*.txt` ; cas d'Alpha Implants et d'Improved Need Indicator réparés le 08/12 ;
- article des opérations (08/12/2026) : recette « installer / retirer » à l'article défini (`label`, `description`, `jobString`), l'officiel dit « Installe un… », « Retire une… » (Conventions §4) ;
- accord au genre : participe après un symbole de colon sans `{X_gender ? …}` ;
- PawnKind : pluriel identique au singulier, féminin identique au masculin ;
- scénarios (07/12/2026, après des erreurs vues en jeu) : nom en minuscule (`label`, `scenario.name` : la liste les affiche tels quels, officiel « Atterrissage forcé ») ; `scenario.name` différent de `label` ;
- termes lus dans l'anglais (commentaire `EN:`) : « void » traduit « vide » (officiel Anomaly : « néant » ; le vide spatial reste « vide » : anglais qui parle de l'espace et symboles de gènes ignorés depuis le 08/12) ; « méca » non signalé dans un mod où le glossaire le valide (neurofibre méca, EBSG) ;
- glossaire (07/12/2026) : un terme de plusieurs mots de `Glossaire.csv` (validé ou officiel) apparaît dans l'anglais, mais son terme français manque dans la traduction (comparaison par radical, pluriel et féminin admis). Une ligne ne vaut que pour les mods de sa colonne `mods` ; Core, DLC ou colonne vide : partout. Les termes d'un seul mot (« layer », « tile », « make ») sont écartés : trop de sens selon le mod (826 pistes sur 4 mods à l'essai). Cas d'origine : « The Debt Squad » validé « L'Escouade endettée » le 27/11 mais traduit « L'Escouade de la dette », « void touched » traduit « touché par le vide ». Les noms de la colonne `mods` introuvables dans `Families.json` sont listés en fin de relevé : ces lignes ne sont pas contrôlées. Lignes contrôlées partout : colonne `portee` = `générique` (noms forgés de matériaux et ressources que d'autres mods reprennent : deepchem, astrofuel, vaccolithe, plastabéton… ; 21 lignes au 07/12, un seul mot admis ; pas les mots courants comme glass, sewage, prefab, faux positifs dans les descriptions) et lignes dont le français est égal à la colonne `officiel` ; pour elles un seul de leurs mots suffit (« capsules de récompense » pour *drop pods*), et une expression officielle plus longue traduite sans le terme est admise (*chemfuel powered generator* → « groupe électrogène »). Listes « a / de b » non appariables, `labelFemale*` (« brebis ») et alternatives « x ou y » traités à part ;
- ancient (07/12/2026, demande de l'utilisateur après « mercenaires antiques ») : « ancient » traduit « antique » ; « ancien » attendu (l'officiel dit « ancien » ~170 fois, « antique » ~20), sauf Antiquité (« grec antique », « Grèce antique », « à l'antique », culture antique), religions (« judaïsme antique ») et noms que l'officiel donne en « antique » (« Danger antique », « mercenaires antiques », « réverbère antique », lieux d'Odyssey : lus dans `Officiel.csv`) ; relevé traité le 07/12 (`Constats_ancient_ecartes_2026-12-07.md`) ;
- terme écarté (07/12/2026) : terme refusé dans une remarque du glossaire (« pas « … » », « jamais « … » », « « … » écarté »), relevé quand l'anglais contient le terme de la ligne ; un mot isolé seulement dans les textes courts ; pas dans les mods où une autre ligne valide ce mot (« mécha » de la série Aoba) ;
- officiel (07/12/2026) : même anglais court (≤ 60 caractères), même type et même champ qu'un texte d'`Officiel.csv` à une seule traduction, traduit autrement (accord et pluriel admis ; exclusions de `Remplissage_exclusions.csv`, choix du glossaire, conventions du pack : « mécha » Aoba, message des navettes, `debugLabel`, `ingest*String`, « Fuel ») ;
- cohérence entre mods (07/12/2026) : même libellé anglais court (≤ 40 caractères ; `label`, `labelShort`, `verb`, `gerund`…, sans texte officiel) du même type et du même champ, traduit autrement que dans la majorité des mods (au moins 2) ; « sans majorité » : variantes à égalité, toutes listées. Des sens différents restent possibles (« calandre » d'un véhicule, « patte » d'un robot) : à garder dans `Dette_gardes.csv`.

Usage : `-Only '<packageId>,<Famille>'` après un lot (Methode.md, étape 6), relevé complet après un changement de règle ; `-IncludeKept` montre aussi les cas gardés ; `-AddToKept -KeptReason '…'` ajoute le relevé aux cas gardés (après relecture complète) ; `-PruneKept` retire les cas gardés qui ne sont plus relevés.

**Cas gardés** : [`Dette_gardes.csv`](Dette_gardes.csv) (`;`, UTF-8 BOM : point, décision, packageId, type, clé, valeur), ignorés par le relevé. Il remplace `Dette_mods.csv` (comptes par mod du 19/11, tous repris). Au 09/12/2026 : 4 439 entrées, et le relevé complet ne remonte **aucun écart**. Répartition des 582 premières (22/11/2026) :

| Point | Entrées | Raison |
|---|---|---|
| Formes des PawnKind | 402 | mécanoïdes et drones sans genre (relus le 21/11 avec la race de chaque PawnKind), épicènes (« mercenaire », « espadon », « bandit »), collectifs et pluriels invariables (« troupes de choc », « bernard-l'ermite », « artillerie »), races et animaux inventés |
| Majuscules des libellés | 149 | noms propres et de modèles (unités DMS, « Exosuit Praetor », « Rim of War »…), types affichés tels quels vérifiés dans le code (munitions d'Ancient Corps, approche de grossesse de VEF), affichage non vérifié (`AmmoSetDef` de CE, `MVCF.ModDef`, catégories de VFE Props, gravships de départ de VGE, tables de Stats, libellés d'interactions de Romance on the Rim). Les types affichés tels quels connus sont ignorés d'office par le script. |
| Accord au genre du colon | 15 | genre inconnu du texte (« Mon asservi est parti »), participe accordé à un autre nom, ou accord juste (« s'est demandé ») |
| Termes | 12 | « mécas » dans les noms de recherche de ProgressionLESS: Robotics : « mécanoïdes » dépasserait la limite de 26 caractères (règle Conventions §1) |
| Tiret long | 3 | « — » de tableau (Infocard+), modèle anglais de Fortified |
| Descriptions de recherche | 1 | infinitif sujet de la phrase (« Installer des tourelles… offre ») |

Détail des majuscules gardées avant le 22/11 et relecture globale : `Dette_historique.md`, point 4.

## Documents de travail

| Document | Rôle |
|---|---|
| [`Methode.md`](Methode.md) | Étapes d'une famille, décisions soumises à l'utilisateur, que faire quand un terme ou une règle change |
| [`Conventions.md`](Conventions.md), `Glossaire.csv`, `Officiel.csv` | Règles tirées de la traduction officielle, termes validés, textes officiels du jeu |
| [`Dette.md`](Dette.md) | **Tout ce qui est ouvert** : écarts à reprendre, décisions en attente, points ouverts des familles, travaux prévus |
| [`Verifications_en_jeu.md`](Verifications_en_jeu.md) | Vérifications à faire en jeu par l'utilisateur, rangées par écran du jeu, à cocher |
| [`Dette_historique.md`](Dette_historique.md) | Ce qui est fait : corrections, travaux d'outil, vérifications en jeu, comptes rendus des familles |
| `Dette_gardes.csv` | Cas gardés volontairement, ignorés par `Audit-Dette.ps1` (voir « Relevé de la dette ») |
| `Priorite-Traductions.ps1` | Mods à traduire en premier : entrées à `TODO` ou `ATTENTION` dont le texte est figé dans la sauvegarde (scénarios, quêtes, lettres et messages, noms générés, fichiers de mots ; journal à part, non figé), listées par catégorie (textes gardés en anglais à dessein écartés : `Inventaire\Textes_gardes.csv`) ; CSV dans `Inventaire\work\Priorites_traduction*.csv` |
| [`Constats\`](Constats/README.md) | Constats et relais datés (tests en jeu, diagnostics), clos une fois leurs restes reportés dans `Dette.md` |
| [`Inventaire\`](Inventaire/README.md) | Mods à traduire, familles, traductions tierces, règles de choix |
