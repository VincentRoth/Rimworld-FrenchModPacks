# Dibolic French Mods Pack

Traductions françaises de 949 mods RimWorld, réparties en 20 mods (un par famille) dans un seul dépôt. Chaque mod ne charge la traduction d'un mod que si celui-ci est actif (`IfModActive` dans `LoadFolders.xml`), et seules les entrées réellement traduites remplacent le texte anglais.

| Dossier | Famille | Mods | Principaux mods |
|---|---|---|---|
| `FrenchPack_VanillaExpanded` | Vanilla Expanded | 162 | Vanilla Genetics Expanded, Vanilla Furniture Expanded - Props and Decor, Vanilla Ideology Expanded - Memes and Structures, Vanilla Factions Expanded - Medieval 2… |
| `FrenchPack_Alpha` | mods Alpha | 24 | Alpha Animals, Alpha Memes, Alpha Genes, Alpha Prefabs… |
| `FrenchPack_Aoba` | AOBA (Dead Man's Switch, Cinders, Exosuit, Fortifications) | 50 | The Dead Man's Switch, Cinders of the Embergarden, Ancient urban ruins, Ascension Megacorp… |
| `FrenchPack_CeleTech` | CeleTech | 6 | CeleTech Arsenal - Shuttle Extension, CeleTech Arsenal MKIII, CeleTech Arsenal Expanded, CeleTech Arsenal MKIII - Integrated Bionic Organs… |
| `FrenchPack_Progression` | Progression | 64 | Progression: Arsenal, Character Development, Progression: Furniture, Worldbuilder… |
| `FrenchPack_Psycasts` | psycasts | 40 | Vanilla Psycasts Expanded, Psycasts², VPE - Mechanitor, Better autocasting for Vanilla Psycasts Expanded… |
| `FrenchPack_Odyssey` | Odyssey | 46 | Vanilla Gravship Expanded - Chapter 2, Vanilla Gravship Expanded - Chapter 1, Vanilla Landmarks Expanded, Gravship Voyage… |
| `FrenchPack_Anomaly` | Anomaly | 29 | Protocol Anomaly: Syndicate, Dlc collaboration - Void universe, Better Distress Call, Cosmic Monoliths… |
| `FrenchPack_Biotech` | Biotech (gènes, mécanoïdes, enfants) | 55 | ReSplice: Charmweavers, Erin's Auraeyl, The Gilded Spiral - Brimstone Angels, Childhood Backstories… |
| `FrenchPack_Vehicules` | véhicules | 20 | Vanilla Vehicles Expanded, Vehicle Framework, VVE - Secondary Weapons, Vanilla Vehicles Expanded - Tier 3… |
| `FrenchPack_Implants` | implants et médecine | 35 | Integrated Implants, Medical Expansion - Vaccines, Expanded Prosthetics and Organ Engineering - Forked, More Archotech Garbage (Continued)… |
| `FrenchPack_Equipement` | armes et équipement | 36 | Sunset Technology 3, More Persona Traits, Ushankas Hacking Expansion, Simple sidearms… |
| `FrenchPack_Construction` | construction et mobilier | 71 | Flooring Floors, Flooring floor patches, Ultimate Concrete Patcher, RimForge… |
| `FrenchPack_Production` | production et travail | 26 | Persona Bond Forge, More Useful Materials, Recipes of the Rim, Axen's Power Priority… |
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
   - Les entrées encore à `TODO` ne sont **pas copiées** : un fichier inachevé ne peut jamais remplacer l'anglais par « TODO » en jeu.
   - Chaque famille est un seul mod pour le jeu, qui ne charge qu'une fois un même chemin relatif de fichier : les fichiers de chaque dossier sont donc rangés dans un sous-dossier à son nom (`DefInjected\<Type>\<packageId>\…`, `Keyed\<packageId>\…`), sinon deux mods traduits de la même famille se masqueraient.
   - Clé modifiée par le patch d'un autre mod (fichiers `Patches_*.xml` de l'extracteur) et traduite des deux côtés : la traduction du mod d'origine O va dans `Translations\O-sans-P` (chargé si O est actif et P inactif), celle du mod P qui patche va dans `Translations\O-avec-P` de la famille de O (chargé si O et P sont actifs). Le texte chargé correspond ainsi aux mods actifs du joueur, une seule fois.
   - `LoadFolders.xml` et `About\About.xml` de chaque mod sont régénérés (un mod n'y apparaît qu'à partir de sa première entrée traduite), ainsi que `Steam_Description.txt`. `-WhatIf` affiche seulement les comptes.
5. Régénérer les images de présentation si besoin : `.\New-Previews.ps1` (630x330).
6. Déployer dans le jeu : `.\Deploy-Mod.ps1` (`-WhatIf` d'abord, `-Only FrenchPack_Biotech` pour un seul mod). Après le regroupement du 18/11/2026, les anciens dossiers `FrenchPack_Genes`, `_Cinders`, `_DeadManSwitch`, `_Exosuit` et `_Fortifications` déjà copiés dans `Mods\` ne sont plus mis à jour : les supprimer à la main et activer `FrenchPack_Biotech` et `FrenchPack_Aoba` à leur place.

## Remarques

- Version visée : RimWorld **1.6**. L'extracteur n'exécute pas les patchs C# et ne voit pas les textes générés par le code du jeu (voir `TranslationExtractTool\README.md`).
- `qux.traductions` (« Traductions française de mods », Qux, workshop 2789325791) est un gros pack qui couvre plus de 300 mods, dont une partie de Vanilla Expanded, `vat.epoeforked` et `xmb.ancienturbanruins.mo`. Ce pack-ci les traduit aussi : ne pas activer les deux pour le même mod. Comme les `[Fr]` de Joedox, il sert de référence seulement (voir `Inventaire\README.md`).
- The Dead Man's Switch (base), MobileDragoon et Synthetic ont aussi des traductions françaises de Noxpor (mods `[Fr]`) ; ne pas activer les deux pour le même mod.
- Pour publier, `About\PublishedFileId.txt` est créé uniquement par l'envoi sur Steam ; ne pas l'écrire à la main.
- Les mods qui embarquent déjà leur propre traduction française à jour (≥ 95 %) sont écartés (78 mods, dont Remove All Bodyparts (Continued)). Ceux dont le français est incomplet ou périmé sont traduits en entier (36 mods, dont EPOE Forked et Dubs Bad Hygiene) ; le détail est dans `Inventaire\Inventaire_mods.csv`. L'extracteur avec `--skip-shipped` n'extrait que ce qui manque.
- `FrenchPack_Aoba` regroupe les anciens packs Cinders, DeadManSwitch, Exosuit et Fortifications (mods d'AOBA et de Bread MO, et leurs extensions).
