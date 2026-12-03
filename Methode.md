# Méthode de travail

Comment une famille du pack est traduite, de l'inventaire à la synchronisation, et comment les décisions sont prises avec l'utilisateur. Les règles de langue sont dans [`Conventions.md`](Conventions.md), les termes dans [`Glossaire.csv`](Glossaire.csv). Ce fichier n'est pas déployé.

## Principe

- **L'utilisateur décide**, Claude prépare.
  - Les termes nouveaux, les changements de famille et les écarts avec la traduction officielle sont **proposés avec leur contexte et une recommandation**, puis appliqués après accord.
  - Quand l'utilisateur demande « a-t-on plus de contexte ? », Claude apporte ce contexte (texte anglais, mod, ce que fait l'objet, usages existants) au lieu de trancher.
- **Ne rien faire qui puisse être annulé** : on demande avant de déplacer un mod de famille, ou avant de traduire massivement avec un terme non validé.
- **L'officiel d'abord** : avant de décider d'une forme (majuscules, ponctuation, tournure), mesurer ce que fait la traduction officielle de Core et des DLC, puis l'inscrire dans `Conventions.md`.
- **Capitaliser** : chaque décision de l'utilisateur va dans `Glossaire.csv` (terme) ou `Conventions.md` (règle). Une règle qui n'est écrite qu'en conversation se perd.

## Étapes pour une famille

1. **État** : `Status-Translations.ps1 -Only <Famille> -Detail` donne les mods restants et leur volume.
2. **Extraction**, si un mod manque ou a changé : `TranslationExtractTool\extract.cmd <packageId>`. Relancer fusionne avec l'existant, ne jamais utiliser `--fresh` sans demande. Vérifier si le mod embarque déjà du français (`report.txt`). Après une réextraction : relire les entrées `Auto (clé renommée…` et `ATTENTION`, puis retirer les commentaires `Auto` relus (ils sont sinon retirés à l'extraction suivante). Ne pas réextraire pendant qu'une autre session modifie `out\`.
3. **Famille** : un mod isolé (hors série, hors auteur, hors add-on) dont les textes relèvent d'une autre famille est **proposé** au déplacement. Il n'est déplacé qu'après confirmation (voir `Inventaire\README.md`).
4. **Termes** (`Conventions.md` §0) :
   - relever les termes nouveaux du mod ;
   - chercher dans le glossaire, l'officiel (`Officiel.csv`, régénéré par `New-Officiel.ps1` après une mise à jour du jeu), nos traductions dans `out\` et les traductions [Fr] de référence ;
   - présenter le tout à l'utilisateur sous forme de tableau : terme, contexte, proposition, alternatives ;
   - inscrire les termes validés dans le glossaire avant de traduire.
5. **Traduction** :
   - remplir d'abord par l'officiel, `extract.cmd --fill-official <packageId>` (ou `all` ; `--dry-run --to <rapport.csv>` pour relire avant), puis par la mémoire de traduction, `extract.cmd --fill-tm <packageId>` (ou `all`). Relire les valeurs ; un texte à ne pas reprendre hors de son contexte va dans `Remplissage_exclusions.csv` (`source` = `officiel` ou `memoire`) ;
   - traduire le reste par lots, en suivant les conventions : `extract.cmd --export-todo <id1,id2>` écrit une feuille (une ligne par entrée, anglais et contexte au-dessus), `extract.cmd --import <feuille>` la recopie dans `out\` ;
   - accorder à la main les formes de PawnKind au pluriel et au féminin ;
   - accorder au genre du colon avec `{PAWN_gender ? … }`.
6. **Contrôle** :
   - `extract.cmd --check <dossier>` : longueurs, TODO restants, symboles ;
   - repasser la typographie française (`TranslationExtractTool\Fix-Typography.ps1`) ;
   - chercher les élisions ratées (« de » ou « que » devant une voyelle) ;
   - relever la dette : `Audit-Dette.ps1 -Only '<packageId1>,<Famille>'` (syntaxe `{X_gender ? … }` et raccourcis, termes écartés, majuscules, formes des PawnKind, accords au genre, descriptions de recherche). Relire chaque cas du relevé (`Inventaire\work\Dette_releve.csv`) : corriger les vrais écarts ; ceux qui sont voulus vont dans `Dette_gardes.csv` avec leur raison (`-AddToKept -KeptReason '…'`, seulement quand tout le relevé est relu). Un relevé complet (sans `-Only`) après un changement de règle ; `-PruneKept` retire les entrées gardées qui ne sont plus relevées.
7. **Synchronisation** : `Sync-Translations.ps1 -Only '<packageId1>,<packageId2>'` (entre guillemets : sans eux, PowerShell en fait un tableau et refuse le paramètre) avec **seulement les mods touchés par le travail** (traduits, corrigés ou réextraits) : leurs dossiers sont recopiés, les autres restent tels quels (le calcul et les `LoadFolders.xml` restent complets). Synchronisation complète (sans `-Only`) seulement quand une règle de la synchro change (nouveau fichier de règles, priorités, `Defs_retirees.csv`) ou à la demande. Lire la fin de la sortie :
   - les clés communes traduites différemment sont listées dans `Inventaire\Cles_communes_a_harmoniser.csv`, à harmoniser ;
   - les paires de mods sans règle sont à soumettre à l'utilisateur (`Priorites_cles.csv`).
8. **Compte rendu** :
   - avancement de la famille ;
   - termes et choix soumis à approbation, avec leur contexte et une recommandation ;
   - ce qui n'est pas vérifié (le test en jeu est fait par l'utilisateur) : l'ajouter à la liste par famille de `Dette.md`, point 3 (textes réécrits, accords, raccourcis, listes de mots ajoutées) ;
   - la note de la famille (bilan, termes, choix) va dans `Dette_historique.md` §5 ; seuls les points encore ouverts (termes à valider, `TODO` laissés, travaux reportés) vont dans `Dette.md` §4, « Points ouverts des familles traduites » ;
   - un test en jeu ou un diagnostic qui demande plusieurs passes : un constat daté dans `Constats\` (index `Constats\README.md`), clos une fois ses restes reportés dans `Dette.md` ;
   - commit du dépôt de `TranslationExtractTool\out\` (branche `traductions`), fait par Claude sans demande : `git add -A`, puis un commit « Traductions : <Famille> (<date>) » qui liste les mods touchés ; pas de push.
9. **Rapport de traduction du jeu** (après déploiement, par l'utilisateur ; le jeu l'enregistre sur le Bureau) : rattacher les erreurs aux dossiers `T/<code>` du pack. Sont attendues : defs introuvables et handles absents du contenu conditionnel (dépendance inactive, CE, defs retirées par un autre mod). Sont à corriger : listes refusées (« TranslationCanChangeCount »), handles faux sur une def chargée, textes reportés sur une autre def par une compatibilité (« Def has been renamed »). Méthode du 21/11/2026 dans `Dette.md`.

## Quand un terme ou une règle change

- **Terme** :
  - le remplacer partout dans `out\` (entrées traduites seulement, jamais les commentaires `EN:`) ;
  - vérifier le genre, l'élision, le pluriel et le féminin ;
  - mettre à jour le glossaire, puis synchroniser.
- **Règle** :
  - l'appliquer à tout `out\` si elle est mécanique (ponctuation, majuscules d'un type de texte), avec la liste des exceptions ;
  - sinon, la noter pour les traductions à venir, inscrire l'écart de l'existant dans [`Dette.md`](Dette.md) (avec l'estimation et la méthode de reprise), et proposer la reprise comme tâche à part.
- Avant une modification en masse, garder une copie des fichiers touchés, dans le scratchpad.
- Après une modification en masse :
  - vérifier que tous les XML de `out\` se chargent (`Sync-Translations.ps1` s'arrête sur un fichier invalide) ;
  - compter les entrées visées encore non modifiées ;
  - relancer `Audit-Dette.ps1` : une correction par valeur exacte peut manquer une entrée dont le texte a changé entre-temps (22/11 : 14 armes DMS restées en majuscule après le passage méca → mécha).
- Une nouvelle détection (terme écarté, nouvelle règle) s'ajoute à `Audit-Dette.ps1`, pas à un script jetable.

  Erreurs déjà rencontrées : groupes `$1` écrasés par une recherche intermédiaire dans un script Perl ; filtres `m.c` qui ne voient pas les lettres accentuées sur deux octets ; `-ne` insensible à la casse en PowerShell.

## Remplacer un mod de traduction tiers (21/11/2026)

Pour que l'utilisateur puisse désactiver un mod `[Fr]` d'un autre auteur, tous les mods actifs qu'il couvre doivent être traduits par le pack (ou couverts par Qux, ou embarquer leur propre français à jour).

1. **Cibles** : celles du mod de traduction (`IfModActive` de ses `LoadFolders*.xml`, dépendances, `loadAfter`), comme `Inventaire\New-Inventaire.ps1`, qui les liste dans `Inventaire\Traductions_tierces.csv` (cibles actives non couvertes, colonne `desactivable`). Les cibles absentes ou inactives sont notées dans `Inventaire\Mods_couverts_hors_pack.csv`, pour les ajouter plus tard au pack.
2. **Traduction** du mod cible, selon les étapes d'une famille. La traduction tierce reste une référence : on ne la lit qu'après.
3. **Comparaison** clé par clé avec la traduction tierce : `extract.cmd --compare-ref <packageId> --ref <ID Workshop de la traduction>` (détail dans `out\<packageId>\compare-ref.csv`) :
   - clés qu'elle seule traduit : vérifier dans le mod (dossiers de version, DLL) si ce sont d'anciennes versions ou un texte que notre extraction a manqué ;
   - `extraction ?` dans le CSV : le champ existe dans la def actuelle ; à vérifier dans le mod (22/11 : 40 textes de Research Reinvented réellement manqués, corrigé dans l'extracteur) ;
   - termes différents : relire les libellés courts. Ils révèlent les contextes manqués (21/11 : *sway* = balancement et non recul ; *belt* = « utilitaire », comme l'officiel).
4. **Bilan** : le mod de traduction est désactivable quand toutes ses cibles actives sont à 100 % (colonne `desactivable` de `Inventaire\Traductions_tierces.csv`, après `New-Inventaire.ps1 -SkipScan -SkipMeasure` ; vérifier aussi la colonne `autresApports`). Une entrée vide en anglais est laissée vide et comptée comme traduite (depuis le 21/11/2026).

## Ce que Claude ne fait pas

- Rien dans le jeu, le workshop ou `Mods\` : `Deploy-Mod.ps1` est lancé par l'utilisateur.
- Pas de git ni de publication, sauf le commit du dépôt de `out\` à la fin de chaque famille (étape 8, décision de l'utilisateur du 28/11/2026).
- Pas de `--fresh` sans demande.
- Pas de déplacement de famille ni de terme structurant sans accord.
