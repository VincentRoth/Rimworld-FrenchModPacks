# Dibolic French Mods Pack

Traductions françaises de 98 mods RimWorld, réparties en dix mods (un par famille) dans un seul dépôt. Chaque mod ne charge la traduction d'un mod que si celui-ci est actif (`IfModActive` dans `LoadFolders.xml`), et seules les entrées réellement traduites remplacent le texte anglais.

| Dossier | packageId | Mods couverts |
|---|---|---|
| `FrenchPack_VanillaExpanded` | `dibolic.FrenchModsPack.VanillaExpanded` | Série Vanilla Expanded : 13 mods Vanilla Races Expanded, Genetics, Memes and Structures, Quests – Ancients |
| `FrenchPack_Alpha` | `dibolic.FrenchModsPack.Alpha` | Alpha Animals, Alpha Genes, Alpha Implants |
| `FrenchPack_Genes` | `dibolic.FrenchModsPack.Genes` | 17 mods de gènes et de xénotypes |
| `FrenchPack_Implants` | `dibolic.FrenchModsPack.Implants` | 9 mods d'implants et de bioniques (EPOE Forked et son extension Royalty, MSE2, Integrated Implants…) |
| `FrenchPack_Cinders` | `dibolic.FrenchModsPack.Cinders` | Cinders of the Embergarden, ses extensions d'armures et de fabrication, Ancient amorphous threat, Cinder Armor For DMS Mech |
| `FrenchPack_DeadManSwitch` | `dibolic.FrenchModsPack.DeadManSwitch` | The Dead Man's Switch (base), AncientCorps, Motorized, Synthetic, Expedition, améliorations, Control Spine, Craftables et patchs |
| `FrenchPack_Exosuit` | `dibolic.FrenchModsPack.Exosuit` | Exosuit Framework, DMS MobileDragoon et ses extensions (Anomaly Add-ons, Enemy Mobile Dragoon Restored, plans dans les conteneurs AncientCorps), P-5000 Powered Work Loader, Praetor Exosuit, Pesky's Archotech Exosuit, Loadout Cabinet, Exosuit Dedicated Layer |
| `FrenchPack_Fortifications` | `dibolic.FrenchModsPack.Fortifications` | Série AOBA Fortifications (Neolithic, Medieval, Medieval Material, Industrial, Citadel, Nuclear Dawn, Frontier, Concrete) et Fortified Features Framework |
| `FrenchPack_CeleTech` | `dibolic.FrenchModsPack.CeleTech` | CeleTech Arsenal MKIII et ses extensions (Subsonic Disruptor, Arsenal Expanded, Integrated Bionic Organs, CeleTech Faction, Shuttle Extension) |
| `FrenchPack_Other` | `dibolic.FrenchModsPack.Other` | 13 autres mods (RimPacts, Worksites Expanded, Better Distress Call, Sunset Technology 3, Fray of the Fog…) |

La liste exacte par famille est dans `Families.json` (le modifier pour déplacer un mod dans une autre famille, puis relancer la synchronisation). L'avancement s'affiche avec `.\Status-Translations.ps1` (`-Detail` pour le détail par mod).

## Méthode

1. Extraire les textes avec `TranslationExtractTool` (sortie dans `TranslationExtractTool\out\<packageId>\Languages\French\`).
2. Remplacer chaque `TODO` par le texte français. Le commentaire `Limite:` au-dessus de l'entrée indique la place disponible à l'écran ; conserver les éléments `{0}`, `[...]`. La limite est un repère : le français doit rester naturel et reprendre le vocabulaire officiel du jeu (fichiers français de Core et des DLC). Un libellé qui dépasse de quelques caractères est acceptable si le raccourcir le rendrait artificiel.
3. Vérifier : `TranslationExtractTool\extract.cmd --check TranslationExtractTool\out\<packageId>\Languages\French`.
4. Copier le travail terminé dans le pack :
   ```
   powershell -NoProfile -ExecutionPolicy Bypass -File .\Sync-Translations.ps1
   ```
   - Les entrées encore à `TODO` ne sont **pas copiées** : un fichier inachevé ne peut jamais remplacer l'anglais par « TODO » en jeu.
   - `LoadFolders.xml` et `About\About.xml` de chaque mod sont régénérés (un mod n'y apparaît qu'à partir de sa première entrée traduite), ainsi que `Steam_Description.txt`. `-WhatIf` affiche seulement les comptes.
5. Régénérer les images de présentation si besoin : `.\New-Previews.ps1` (630x330).
6. Déployer dans le jeu : `.\Deploy-Mod.ps1` (`-WhatIf` d'abord, `-Only FrenchPack_Genes` pour un seul mod).

## Remarques

- Version visée : RimWorld **1.6**. L'extracteur n'exécute pas les patchs C# et ne voit pas les textes générés par le code du jeu (voir `TranslationExtractTool\README.md`).
- `Qux.traductions` (« Traductions française de mods ») couvre déjà `vanillaexpanded.vmemese`, `vat.epoeforked` et `xmb.ancienturbanruins.mo` ; ce pack les traduit aussi, ne pas activer les deux pour le même mod.
- The Dead Man's Switch (base), MobileDragoon et Synthetic ont aussi des traductions françaises de Noxpor (mods `[Fr]`) ; ne pas activer les deux pour le même mod.
- Pour publier, `About\PublishedFileId.txt` est créé uniquement par l'envoi sur Steam ; ne pas l'écrire à la main.
- Les mods qui embarquent déjà leur propre traduction française sont écartés : Remove All Bodyparts (Continued) (`mlie.removeallbodyparts`, 133 entrées sur 135). EPOE Forked embarque une traduction française qui n'est plus maintenue (environ 87 % des textes extraits couverts, le reste manquant ou obsolète) ; il est conservé ici. L'extracteur avec `--skip-shipped` n'extrait que ce qui manque.
- Pack Exosuit : DMS MobileDragoon et ses extensions (Anomaly Add-ons, Enemy Mobile Dragoon Restored, plans dans les conteneurs) utilisent Exosuit Framework et sont donc dans `FrenchPack_Exosuit`. `krukucob.exosuit.dat.compat` (compatibilité Dubs Apparel Tweaks) n'a aucun texte à traduire.
