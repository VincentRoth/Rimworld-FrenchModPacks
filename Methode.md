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

1. **État** : `Status-Translations.ps1 -Only <Famille> -Detail` donne les mods restants et leur volume. Pour choisir quoi traduire d'abord : `Priorite-Traductions.ps1` (textes que le jeu fige dans la sauvegarde, par catégorie : scénarios, quêtes, lettres et messages, noms générés, fichiers de mots ; journal à part, non figé).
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
   - relever la dette : `Audit-Dette.ps1 -Only '<packageId1>,<Famille>'` (syntaxe `{X_gender ? … }` et raccourcis, termes écartés, majuscules, formes des PawnKind, accords au genre, descriptions de recherche, article des opérations, encodage cassé). Relire chaque cas du relevé (`Inventaire\work\Dette_releve.csv`) : corriger les vrais écarts ; ceux qui sont voulus vont dans `Dette_gardes.csv` avec leur raison (`-AddToKept -KeptReason '…'`, seulement quand tout le relevé est relu). Un relevé complet (sans `-Only`) après un changement de règle ; `-PruneKept` retire les entrées gardées qui ne sont plus relevées.
7. **Synchronisation** : `Sync-Translations.ps1 -Only '<packageId1>,<packageId2>'` (entre guillemets : sans eux, PowerShell en fait un tableau et refuse le paramètre) avec **seulement les mods touchés par le travail** (traduits, corrigés ou réextraits) : leurs dossiers sont recopiés, les autres restent tels quels (le calcul et les `LoadFolders.xml` restent complets). Synchronisation complète (sans `-Only`) seulement quand une règle de la synchro change (nouveau fichier de règles, priorités, `Defs_retirees.csv`) ou à la demande. Lire la fin de la sortie :
   - les clés communes traduites différemment sont listées dans `Inventaire\Cles_communes_a_harmoniser.csv`, à harmoniser ;
   - les paires de mods sans règle sont à soumettre à l'utilisateur (`Priorites_cles.csv`).
8. **Compte rendu** :
   - avancement de la famille ;
   - termes et choix soumis à approbation, avec leur contexte et une recommandation ;
   - ce qui n'est pas vérifié (le test en jeu est fait par l'utilisateur) : l'ajouter à `Verifications_en_jeu.md`, dans l'écran où il se voit (textes réécrits, accords, raccourcis, listes de mots ajoutées) ;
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

## Maintenance des mods (version du jeu active, 06/12/2026)

Les mods du pack sont mis à jour sur le workshop : leurs textes anglais changent, des textes apparaissent ou disparaissent. On ne réextrait que les mods changés depuis leur extraction, puis on ne traduit et ne synchronise que ceux-là. À faire chaque semaine, ou à la demande quand l'utilisateur voit une mise à jour.

1. **Repérage** (Claude peut le lancer, lecture seule) : `.\Update-Extractions.ps1` liste les mods de `Families.json` à réextraire, avec la raison : `mis à jour` (manifeste Steam installé différent de celui de l'extraction, lu dans `steamapps\workshop\appworkshop_294100.acf` ; date du fichier le plus récent pour un mod du dossier `Mods\`), `autre copie du mod` (l'extracteur prend maintenant une autre publication du même packageId), `extrait en <version>`, `jamais extrait`. L'état de chaque extraction est gardé dans `out\_maintenance\extractions.csv`, commité avec `out\`. Laisser Steam finir ses téléchargements avant : un mod téléchargé pendant son extraction serait incohérent (et l'extraction lit les fichiers que Steam veut remplacer : message « fichier de contenu verrouillé »).
2. **Réextraction** : `.\Update-Extractions.ps1 -Apply` (fusion, jamais `--fresh` ; 8 extractions en parallèle par défaut, `-Parallel`). Relevé par mod dans `Inventaire\work\maintenance\Maintenance_<date>.csv` (entrées, à traduire, EN modifiés, obsolètes), journaux à côté ; l'état n'est enregistré que pour les extractions réussies. Refuse de démarrer si une autre extraction tourne.
3. **Nouveaux mods** : si l'utilisateur a ajouté des mods, `Inventaire\New-Inventaire.ps1` (scan complet), familles à valider, `Export-Families.ps1`, puis l'étape 2 les extrait (`jamais extrait`).
4. **Remplissage** : pour chaque mod changé, `extract.cmd --fill-official <id>` puis `extract.cmd --fill-tm <id> --tm-global`.
5. **Traduction** des `TODO` (feuille : `--export-todo 'id1,id2'`), relecture des `ATTENTION` (anglais modifié : la traduction conservée est peut-être fausse), suppression des `OBSOLETE` devenus inutiles si besoin. Mêmes étapes que pour une famille : termes nouveaux proposés d'abord, typographie, `--check`, `Audit-Dette.ps1 -Only`.
6. **Synchronisation** des mods touchés seulement : `Sync-Translations.ps1 -Only 'id1,id2'`. Une synchro complète si un dossier conditionnel a changé de répartition (une synchro `-Only` ne nettoie que les dossiers des mods choisis).
7. **Compte rendu** et commit de `out\` (« Maintenance <date> : <mods> »), comme l'étape 8 d'une famille.

## Passage à une nouvelle version du jeu (méthode suivie pour 1.6 → 1.7, 06/12/2026)

1. **Finir la version en cours** (familles en cours traduites, `out\` commité) : c'est l'état figé de l'ancienne version (1.6 : commit `be654c5e` de `out\`).
2. **Vérifier** `Version.txt` du jeu : tous les outils lisent la version qui y est (extracteur, `New-Inventaire.ps1` et son scanner, `Update-WorkshopIds.ps1`, `Update-Extractions.ps1`). Le jeu doit rester sur la nouvelle version pendant tout le passage.
3. **Figer le pack de l'ancienne version** : dans chaque famille, `T\` → `<ancienne>\T\` et bloc `<v<ancienne>>` de `LoadFolders.xml` vers ces chemins (fait pour 1.6, voir README du pack, « Versions du jeu ») ; régler `$GameVersion` en tête de `Sync-Translations.ps1` sur la nouvelle version. La copie figée est faite depuis une synchro **complète** (une synchro `-Only` laisse des fichiers périmés). L'utilisateur commite le déplacement à part.
4. **Inventaire** de la nouvelle version : mettre de côté `Inventaire\work\mesures` (mesures de l'ancienne version, sinon réutilisées) et `work\inventory.csv`, puis `New-Inventaire.ps1` (scan complet). Comparer à l'ancien inventaire : nouveaux mods (familles à valider, `Choix_familles.csv`), mods disparus ou devenus inactifs (gardés dans le pack), mods restés sur d'anciennes versions (`Exclusions.csv`), français embarqué dont la couverture a changé (`Inclusions.csv` après relecture, ou retour « à traduire »). Puis `Export-Families.ps1` et `Sync-Translations.ps1 -AboutOnly`.
5. **Réextraction complète** de tous les mods de `Families.json` (fusion) : boucle sur l'extracteur, 8 en parallèle, plusieurs heures (les ProgressionLESS prennent jusqu'à une demi-heure chacun ; Better Architect Menu plusieurs heures, ses passes de variantes s'enchaînent dans un seul processus). 8 : un cœur par extraction, 0,5 à 3 Go chacune (mesuré le 06/12/2026) ; ne pas dépasser 10 à 12, la mémoire devient juste quand plusieurs gros mods tournent ensemble. Le nombre est fixé au lancement : ne pas arrêter une boucle en cours pour le changer (les extractions déjà lancées repartiraient en double). Puis `.\Update-Extractions.ps1 -Init` (état de départ de la maintenance) suivi de `.\Update-Extractions.ps1 -Apply` (mods mis à jour pendant la réextraction).
6. **Références officielles** : `New-Officiel.ps1` (traductions officielles de la nouvelle version), puis `--calibrate` sur Core et les DLC : nouveau relevé de référence à noter dans `CLAUDE.md`.
7. **Tri** par famille (`Status-Translations.ps1`, ordre donné par `Priorite-Traductions.ps1`) : `--fill-official`, `--fill-tm all`, puis traduction des `TODO` et relecture des `ATTENTION` par lots de famille, avec les étapes habituelles.
8. **Synchronisation complète** une fois (la sortie de la nouvelle version remplace la copie de départ), contrôles, commit de `out\`. L'utilisateur déploie et teste le pack dans les deux versions.
9. **Retirer l'ancienne version** si elle n'est plus utile (fait pour 1.6 le 09/12/2026, avant la première publication : copie figée périmée, jamais publiée) : supprimer `<famille>\<ancienne>\` et le bloc `<v<ancienne>>` de chaque `LoadFolders.xml`, puis `Sync-Translations.ps1 -AboutOnly` (`About.xml` ne déclare plus que les versions restantes). Après une publication, retirer une version prive ses joueurs de la traduction : décision de l'utilisateur.

## Ce que Claude ne fait pas

- Rien dans le jeu, le workshop ou `Mods\` : `Deploy-Mod.ps1` est lancé par l'utilisateur.
- Pas de git ni de publication, sauf le commit du dépôt de `out\` à la fin de chaque famille (étape 8, décision de l'utilisateur du 28/11/2026).
- Pas de `--fresh` sans demande.
- Pas de déplacement de famille ni de terme structurant sans accord.
