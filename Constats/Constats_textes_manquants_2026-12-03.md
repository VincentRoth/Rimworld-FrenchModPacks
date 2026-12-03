# Constats : textes restés en anglais faute de clé (relais §2, point 1)

Source : `mods_audit\Analyses traductions\Etat_des_lieux_2026-12-02\a_examiner.csv`, verdict `manque` (313 textes). Diagnostic du 03/12/2026, rien n'est encore corrigé.

La colonne `pkgs` de `a_examiner.csv` donne les mods qui touchent la def, pas forcément celui qui apporte le texte. Les causes sont regroupées ci-dessous par mécanisme, pas par mod.

## A. Conditions mêlées dans la passe « toutes conditions » (défaut d'outil, ≈ 150 textes)

Une def n'existe qu'avec un mod X (dossier `IfModActive`). Un autre mod Y la modifie (`FindMod` / `nomatch`, dossier `IfModActive` Y).

- La passe 2 active X et Y ensemble. La base garde donc la version « avec Y ».
- La passe « mod seul + Y » (variantes du 02/12) ne voit pas la def, puisque X n'y est pas.
- Résultat : la version sans Y, celle de la plupart des joueurs, n'est jamais extraite.

| Mod | X (fournit la def) | Y (modifie) | Effet en jeu |
|---|---|---|---|
| EPOE Forked, menu d'options | XML Extensions | Advanced Bionics Expansion (remplace 4 options par un texte « [FSF] … ») | boutons « Normal crafting method… », « Remove workbench » en anglais |
| VVE Secondary Weapons, Paladin et LAV | VVE Tier 3 | CE (`nomatch` : nœuds « EMP grenades » / « Explosive grenades » ajoutés seulement sans CE) | 12 textes de nœuds d'amélioration |

**Correction proposée** : pour les clés propres à la passe 2, faire une passe « toutes conditions sauf Y » par candidat Y.

- Si la def existe encore et que ses clés ou textes changent, Y est un modificateur. La base prend « sauf Y » et la variante « avec Y » prend « toutes conditions ». Elle est écrite dans `Variantes\Y\` comme aujourd'hui, donc la synchro ne change pas.
- Si la def disparaît, Y la fournit (cas de X) : rien à faire.

### A bis. Options `MayRequire` dans une liste indexée (limite partielle)

All Production XP, VPE Sensitivity, Controlled Rituals, Unlimited Reborn et FrozenSnowFox Tweaks ont des options marquées `MayRequire` (ou issues de patchs conditionnels). Elles décalent l'index de toutes les suivantes. Les menus XML Extensions n'ont pas de handle : le jeu attend l'index de la combinaison du joueur (« Reset Settings » = `settings.15` chez toi). Les variantes « mod seul + X » couvrent un mod à la fois, pas une combinaison de plusieurs.

- **Option 1** : extraire en plus la combinaison des mods actifs de l'inventaire. Elle est juste pour toi, mais pas pour un autre joueur.
- **Option 2** : laisser comme limite connue.

Il faut vérifier mod par mod, après la correction A, ce qui reste réellement.

## B. Champs de texte non reconnus (défaut d'outil, 4 textes, correction simple)

- `UpdateNoticeSection.heading` (Mech Resonance, « `<color=#FF6B6B>Bug fixes</color>` ») : le nom `heading` n'est pas dans la liste des noms de champs de texte. De plus, le `/` de `</color>` fait prendre le texte pour un chemin.
- `TableInfo.hint` (Nice Schedule Tab, une phrase) : `hint` n'est pas reconnu.

**Correction proposée** :
- ajouter `heading` / `hint` (et les suffixes `Heading` / `Hint`) aux noms de champs de texte ;
- ignorer les balises `<color>`, `<b>`… avant le test « chemin de fichier ».

## C. Un mod P touche les defs d'autres mods sans les viser (défaut d'outil, ≈ 100 textes, décision à prendre)

Le texte vient de P, la def d'un mod C sans lien déclaré avec P. L'outil n'extrait P qu'avec ses dépendances et ses cibles, donc il ne voit jamais la def de C.

| P (texte) | Comment il atteint C | C touchés | Textes |
|---|---|---|---:|
| Selective Bioregeneration, Flush Biotuning, Naturalize Genome, BioSculptingPlus | patch de `BiosculpterPod` ; les cuves de C en héritent (`ParentName`) ; Selective change aussi la `compClass`, donc le handle (`TargetedMedicCycle` au lieu de `MedicCycle`) | Biosculpter Pod Variations (4 cuves), VGE (cuve compacte) | 67 |
| VacBarrier Enabler (`stk.vacbarrierenabler`) | opération C# `PostInheritanceOperation.Patch` qui enveloppe un `PatchOperationInsert` sur *toutes* les portes alimentées ; textes par défaut de `CompProperties_VacProofing` | Doors and Corners, Alpha Biomes, Anomaly Gravship, Small Anomaly Security (+ portes vanilla) | 32 |

**Corrections proposées** :

1. **Enveloppes C#.** Exécuter l'opération XML contenue dans une opération C# inconnue (`<operation>`, `<operations>`, `<match>`) au lieu de l'ignorer. C'est générique, et nécessaire pour VacBarrier Enabler.
2. **Mods touchés par P.** À choisir :
   - **(a)** Charger avec P les mods **actifs** (inventaire) dont une def hérite d'une def patchée par P, ou qu'un xpath de P atteint. Les clés produites sur les defs de C vont dans un dossier « P avec C » (`IfModActiveAll` C). Le résultat dépend de ta liste de mods active ; c'est cohérent avec l'inventaire, qui ne traduit que les mods actifs.
   - **(b)** Option manuelle `--with <ids>` sur l'extraction de P, sans détection automatique.

   Je recommande **(a)**, avec la liste des mods ajoutés écrite dans `report.txt`.

## D. Pas un défaut d'outil

- **`CompRandomBuildingGraphic.optionalNames`** (36 textes : lits Polyamory, lampes, porte ornée, chauffage et pupitre de Progression, table de boucherie) : ils viennent de **VTE Variations** (`vanillaexpanded.vtexvariations`), qui n'est pas encore extrait (famille VE). L'outil extrait déjà ce champ (cas de Brewery). Les lits Polyamory sont sans doute complétés par le code de VTE, à revoir lors de son extraction.
- **BiosculpterPod (BioSculptingPlus, 7 textes)** : extrait dans `out\mlie.biosculptingplus` par l'autre session, pas encore traduit ni synchronisé.
- **Orphanage and Daycare (9) et Protocol Anomaly (1)** : lettres de quête, déjà traitées au relais §1.3.

## E. Limites (index de liste qui dépend de la combinaison de mods)

- **`GravshipLaunch.comps.N`** et les rituels de lancement VGE (6 textes) : plusieurs mods (Gravtech, Compact Workbenches, VGE) ajoutent des comps sans handle. L'index dépend des mods actifs et de leur ordre.
- **`StatDef.parts.N`** (EBSG, 5 textes : « Factor from mechanitor ») : même cause, avec Vehicle Framework qui ajoute aussi des `StatPart`.
- **MSE2 `HediffComp_VerbGiver.tools.fist`** (3 textes) : la source des outils « fist » / « venom talon » sur ces hediffs reste à trouver. Ce n'est pas MSE2 lui-même, ni Simple Prosthetics Rebalance.

## Ordre proposé

1. B : simple, puis calibration.
2. A : variantes « toutes conditions sauf Y », puis calibration et réextraction d'EPOE Forked et VVE Secondary Weapons.
3. C1 : enveloppes C#.
4. C2 : selon ton choix (a) ou (b).
5. A bis : à revoir après A.

## Fait le 03/12/2026 (B puis A, validés par l'utilisateur)

- **B** : `heading` et `hint` reconnus comme noms de champs de texte ; les balises `<color>`… ne font plus prendre un texte pour un chemin. Mech Resonance (4 titres) et Nice Schedule Tab (1 infobulle) extraits et traduits.
- **A** : passes « toutes conditions sauf Y » (`GameEnv.Excluded`), limitées aux Y qui touchent une def qui n'est pas la leur, au maximum 12 par mod.
  - EPOE Forked : la base porte le menu sans ABE (boutons « Méthode de fabrication normale »…), la variante « avec ABE » les textes « [FSF] … ».
  - VVE Secondary Weapons : nœuds « Grenades IEM » / « Grenades explosives » dans la base ; armes nommées de la Mule (PKM, Maxim, DShK, AGS-30, SPG-9) dans la variante « avec CE ».
  - FrozenSnowFox Tweaks : 12 passes, rien de changé. Ses 55 textes relèvent de A bis (index décalés par les `MayRequire`), toujours ouvert.
- **En plus** : `XmlExtensions.ApplyPatch` (modèles `PatchDef`) est exécuté. Controlled Rituals passe de 4 à 184 entrées, la version Ideology de 3 à 37.
- **Non corrigé** : Unlimited Reborn construit son menu dans un document XML Extensions séparé (`CreateDocument` / `xmlDoc`), un mécanisme de plus, pas géré.
- **Faux positifs du relevé** : « Reset Settings » / « Are you sure? » (All Production XP, VPE Sensitivity) sont fixés à l'exécution par XML Extensions, avec une clé Keyed déjà traduite dans `imranfish.xmlextensions`.
- Calibration inchangée : 529 / 33 / 7 / 9 / 20 / 6.
- Traduction : 209 textes (termes officiels et termes déjà en usage dans `out\`). Typographie, `--check` et relevé de dette passés. Synchro `-Only` des 6 mods.

### Noms de rituels à valider (Controlled Rituals, 37 entrées encore à `TODO`)

Libellés du menu d'options, qui nomment des rituels d'autres mods (souvent hors du pack). Proposition :

| Anglais | Proposition |
|---|---|
| Chimera Creation | Création de chimère |
| Summon Colonist (Ritual) | Invocation de colon (Rituel d'invocation de colon) |
| PsychicRitual of DeathPall | Rituel psychique de brume funeste |
| Attract Creep Joiner (Ritual) | Attraction de creepjoiner (Rituel d'attraction de creepjoiner) |
| Corpse Cleanup Ritual: Harbinger Feast | Rituel de nettoyage des cadavres : festin de l'arbre-héraut |
| Thaumaphagy Ritual | Rituel de thaumaphagie |
| Dark Psychic Rituals: The Following | Rituels psychiques obscurs : The Following |
| Void Touch Transfer | Transfert du toucher du néant |
| Steal Passion Ritual / Passiophagy | Rituel de vol de passion / Passiophagie |
| Anomalies Expected | Anomalies Expected (nom de mod) |
| Provoke Strange Lake | Provocation du lac étrange |
| Draw Snow Armoy | Attraction de Snow Armoy |
| Asking Provider | Interrogation du fournisseur |
| Connect With Entity Database | Connexion à la base de données des entités |
| Dlc collaboration - Void universe | Collaboration DLC - Void Universe |
| Ritual Children | Rituels des enfants |
| Create Offspring | Création de descendance |
| Slothborne - Nocturne | Slothborne - Nocturne (nom de mod) |
| Blood Atonement | Expiation par le sang |
| Consciousness Transfer | Transfert de conscience |
| False Night | Fausse nuit |
| Blood Divination | Divination par le sang |
| Potency Theft | Vol de puissance |
| Sanguine Feast | Festin sanguin |
| Beckon Vampire | Appel du vampire |
| Date Ritual | Rituels à date fixe |
| Dance Party Tech | Fête dansante (technologique) |
| Celebration Party Dance Drum | Fête dansante ou de tambours |
| Celebration Sky Lanterns | Lancer de lanternes célestes (officiel : « lancer de lanternes ») |
| Celebration Tree | Fête de l'arbre |
| Burn Circle | Cercle de feu (à vérifier) |
| Smoke Circle | Cercle de smokeleaf |
| Feast Cannibal | Festin cannibale |

## Fait le 03/12/2026 (point C1, enveloppes C#)

- **`PostInheritanceOperation.Patch`** (mod 3544498707, utilisé par 37 mods dont Adaptive Storage Framework) : l'opération de `<operation>` est mise en file et exécutée après la résolution de l'héritage, comme en jeu. Une enveloppe simple inconnue (un seul `<operation>`, sans autre champ que `debug` / `success`) est exécutée directement.
- **VacBarrier Enabler** : 24 clés `CompVacProofing` sur 6 portes (Autodoor, SecurityDoor, portes de Doors and Corners), traduites (« Barrière anti-vide intégrée », « Étanchéité en gravlite », « Barrière anti-vide installée », « Pas de barrière anti-vide »). Les portes d'Alpha Biomes, Anomaly Gravship et Small Anomaly Security relèvent de C2 (mods non chargés avec VacBarrier).
- **Réextraction des 36 autres mods** : aucune clé nouvelle due aux enveloppes (elles ne touchent que des réglages de stockage). Écarts relevés :
  - Fray, Vaccines : fichiers réécrits sans changement de texte (BOM, fins de ligne, `->` écrit `-&gt;`, lu pareil par le jeu).
  - ProgressionLESS Storage : libellé de recherche changé en amont (« medieval storage », mise à jour du 02/12), traduit « rangement médiéval » comme « rangement de base » du même mod.
  - ProgressionLESS Waste : mis à jour en amont le 01/12, 39 textes nouveaux (poubelle, benne, camion-poubelle) ; 23 remplis par la mémoire, 16 dans `feuilles\todo_waste_rempli_20261203.txt`, termes validés et importés le 03/12.
  - Progression Scenarios : le scénario « Locked Out » est ajouté par deux patchs (VFE Ancients ou VQE Ancients, textes différents). La correction A en faisait deux variantes qui se recouvraient. Corrigé dans l'outil : une def déjà répartie par un premier mod Y ne reçoit plus de variante pour un second. Résultat : base « sans VFEA » = texte VQE, variante « avec VFEA » = texte VFE (traductions existantes replacées). Avant, les deux textes étaient dans le même dossier du pack et le texte VQE l'emportait toujours.
- **Rapport** : les passes de variantes ne gonflent plus les compteurs « Champs texte non marqués ignorés ».
- Calibration inchangée : 529 / 33 / 7 / 9 / 20 / 6. Synchro `-Only` : VacBarrier Enabler, ProgressionLESS Storage, Progression Scenarios.

### Termes validés (ProgressionLESS Waste, 03/12/2026)

| Anglais | Proposition |
|---|---|
| trash bin | poubelle (recherche : « poubelles ») |
| dumpster | benne à ordures (recherche : « bennes à ordures ») |
| garbage truck | camion-poubelle |
| Middle Left Wheel / Suspension | roue / suspension centrale gauche |
| Storage stats / Stack per tile | Statistiques de stockage / Piles par case |

## Fait le 03/12/2026 (point C2, option (a) choisie par l'utilisateur)

- **Détection automatique** (`AffectedMods.cs`) : les mods actifs dont un mod P modifie les defs sans les déclarer sont chargés dans une passe à part ; seules les clés de leurs defs modifiées par P sont gardées. Index des defs des 1 320 mods actifs en cache (`out\_cache\defindex\`, 50 s la première fois, 5 s ensuite). Au plus 20 mods par extraction ; `--no-touched` désactive.
- **VacBarrier Enabler** : 8 mods retenus, 24 clés de plus sur les portes de VQE Ancients Craftable (3), Alpha Biomes, Anomaly for Gravship et Small Anomaly Security. Les portes de VGE, Complementary Odyssey et GravTech ont déjà ce comp : rien à ajouter.
- **Selective Bioregeneration, Flush Biotuning, Naturalize Genome** : cuves de Biosculpter Pod Variations (16, 8 et 8 clés). Repérées parce que Variations pose `Name="BiosculpterPodBase"` sur la cuve vanilla et y bâtit ses cuves.
- Traduction : toutes remplies par la mémoire de traduction (mêmes textes que sur les portes et cuves vanilla). Typographie, `--check`, relevé de dette passés ; synchro `-Only` des 4 mods. Les clés se chargent avec P (`IfModActive` P), comme celles de P sur ses autres cibles facultatives ; aucune ne double une clé de Variations.
- **Non traité** : la cuve compacte de VGE n'hérite pas de la cuve vanilla. Elle relève de BioSculptingPlus (`mlie.biosculptingplus`, travail de l'autre session), à réextraire de ce côté.
- **Coût** : une passe de plus seulement quand des mods sont retenus (Progression Core : 61 s sans, environ 80 s avec, aucune clé gardée). EPOE Forked et Progression Core retiennent des mods sans clé : xpaths larges, sans effet sur la sortie.
- Calibration inchangée : 529 / 33 / 7 / 9 / 20 / 6.

## A bis : diagnostic du 03/12/2026

- **Ce qui reste** (lignes `manque` de type `SettingsMenuDef` encore sans clé dans `out\`) : FrozenSnowFox Tweaks 40, Controlled Rituals 17, Controlled Rituals Ideology 4, EPOE Forked 3. All Production XP et VPE Sensitivity (2 chacun) sont les faux positifs « Reset Settings » déjà notés ; Unlimited Reborn (11) relève de `CreateDocument`.
- **Cause confirmée** : le même texte existe dans `out\` sous un autre index (FSF : le jeu attend `…settings.14.caseTrue.15`, l'extraction donne `…settings.17.caseTrue.15` ; Controlled Rituals : `settings.7.settings.3` contre `settings.7.settings.13`). Les options `MayRequire` absentes de ta liste de mods décalent les suivantes ; l'index dépend de la combinaison de mods du joueur.
- Les lignes `cachedText` ne sont pas des champs à traduire : XML Extensions recalcule ce texte à partir de `text` et de `tKey`.
- **Piste trouvée** : XML Extensions traduit un réglage par une clé Keyed quand il porte `tKey` (libellé, texte), `tKeyTip` (infobulle) ou `tKeyMessage` (message de confirmation). L'outil s'en sert déjà pour les menus au defName à point (`DottedDefs.cs`) : textes en Keyed `DFP_XmlExtensionsMenu.xml`, et patch `Patches\DFP_XmlExtensionsMenu_tKeys.xml` (copié par la synchro) qui ajoute la clé aux éléments retrouvés par leur texte anglais. Plus aucun index : juste pour toute combinaison de mods.
- Limites : un réglage sans champ `tKey*` (boutons de choix `buttons.N.label`) reste en DefInjected par index ; un texte anglais modifié par l'auteur n'est plus retrouvé (le menu reste alors en anglais, comme aujourd'hui) ; le menu d'Unlimited Reborn (document séparé) n'est pas atteint par un patch.
- 16 mods de `out\` ont des menus XML Extensions (FSF 722 entrées, Mighty Persona Bondforge 228, Controlled Rituals 184…). Les traductions déjà saisies sont reprises par leur texte anglais.

## Fait le 03/12/2026 (point A bis, option « Tous les menus » choisie par l'utilisateur)

- **Code** (`DottedDefs.cs`) : tous les textes de menus XML Extensions qui ont un champ `tKey*` passent en Keyed (`Keyed\DFP_XmlExtensionsMenu.xml`), plus seulement ceux des defName à point. Un réglage qui porte déjà son `tKey` (FSF : 667 clés, EPOE : 33) est traduit sous la clé du mod, sans patch ; sinon clé `DFP_XE_<hash defName>_<hash texte>` et opération de patch (`Patches\DFP_XmlExtensionsMenu_tKeys.xml`). Les textes de menu des variantes reviennent dans la base (plus d'index, donc plus de variante). Type de classe résolu sans casse (`TypeIndex.cs`) : le menu de Controlled Rituals Ideology (`xmlExtensions.SettingsMenuDef`) n'était pas extrait.
- **Résultat** : 15 mods convertis (Controlled Rituals 72 clés et 73 opérations, CR Ideology 21, EPOE 40, FSF 668…). Toutes les traductions déjà saisies reprises par leur texte anglais ; 1 texte nouveau traduit (CR Ideology : « 1 heure de jeu équivaut à 2 500 ticks »). Mighty Persona Bondforge (82 `TODO`, hors famille) converti mais non synchronisé.
- Les anciens fichiers DefInjected des menus ne gardent que des commentaires `OBSOLETE` (trace, sans effet en jeu).
- **Variantes nouvelles** (premières réextractions depuis le 02/12) : Fortifications Industrial (39 textes CE, 1 Nuclear Dawn, 1 VQE Ancients) et Some More Jobs (description du nettoyage avec l'option XML Extensions) : 36 traduites, termes repris de la base (« cartouches pleine puissance », « lance-roquettes multitube », « canon sans recul », « obusier de 155 mm »).
- Typographie, `--check`, relevé de dette passés ; synchro `-Only` des 15 mods ; calibration inchangée (529 / 33 / 7 / 9 / 20 / 6).
- **Limites** : boutons de choix (`buttons.N.label`, sans `tKey`) encore par index ; un texte anglais modifié par l'auteur n'est plus retrouvé (menu en anglais) ; menu `CreateDocument` d'Unlimited Reborn hors de portée d'un patch. **À tester en jeu** : affichage du menu FSF et de Controlled Rituals en français.

## Contrôle en jeu du 03/12/2026 (captures `mods_audit\Analyses traductions\Controle 2026-02-12\Controle bis`, `TranslationReport_2026-12-03.txt`)

- **Menus XML Extensions** : FrozenSnowFox Tweaks, EPOE Forked (menu sans ABE) et Controlled Rituals Ideology s'affichent en français, y compris le texte nouveau (« 1 heure de jeu équivaut à 2 500 ticks ») et « Réinitialiser les paramètres ».
- **VacBarrier** : « Barrière anti-vide installée » / « Pas de barrière anti-vide » et le bouton « Poser barrière anti-vide » sont en français sur la porte de sécurité.
- **Cuves de biosculpture** : traduites, sauf deux points.
  - Le cycle « medic » était traduit « infirmier » (mémoire de traduction, titre de métier) : corrigé en « soin » (officiel Ideology) sur 9 clés de Selective Bioregeneration et Biosculpter Pod Variations, puis synchro `-Only`.
  - Les cycles aging / beauty / immunity / tough / voice restent en anglais : ils viennent de BioSculptingPlus (`mlie.biosculptingplus`), traduit dans `out\` mais hors du pack (PR de l'autre session).
- **Rapport** : « Unnecessary keyed translations » passe de 543 à 1 424. Les 881 nouvelles sont les clés des menus (425 `DFP_XE_*` et les `tKey` des mods : FSF, EPOE, Flooring Floors, VPE Sensitivity…) : le jeu les compare au Keyed anglais, où elles n'existent pas, mais XML Extensions les lit (vérifié sur les captures). Faux positif à ignorer.

## E : diagnostic du 03/12/2026

### E1. Comps de lancement de vaisseau et `StatPart` : index sans handle (défaut réel, pas seulement des textes manquants)

- Le jeu ne vise un élément de liste par nom que s'il a un champ `[TranslationHandle]` (`TranslationHandleUtility`, décompilé). `RitualOutcomeComp` et `StatPart` n'en ont pas : seule la clé par index est possible.
- L'index dépend des mods qui ajoutent des éléments à la même liste, et de leur ordre. `GravshipLaunch` a 6 comps vanilla (0 à 5). Chez toi, VGE ajoute 6 à 11, Compact Workbenches 12 et 13, Gravtech 14 et 15.
- **Erreur dans le pack** : chaque mod est extrait seul ou avec ses cibles, donc chacun numérote à partir de 6. Gravtech (`T/23e8d7`) écrit `comps.6`/`7` et `comps.12`/`13` ; VGE (`T/24b388`) écrit `comps.6` à `11` ; Compact Workbenches (`T/1211e2`) écrit `comps.12`. Avec plusieurs de ces mods actifs, les clés se recouvrent. Un comp reçoit alors le libellé d'un autre (« noyau d'IA de vaisseau avancé » sur la capacité de recherche, par exemple) sans aucune erreur dans le rapport, et les vrais index (14, 15) restent en anglais.
- Même cause pour les `StatPart` d'EBSG : chez toi, l'index tombe sur une `StatPart` sans `label`, d'où 5 erreurs « Couldn't inject … parts.N.label » (Alpha Biomes, Alpha Books, VQE Drone Factory…) et 5 textes en anglais (« Factor from mechanitor »).
- Ce n'est pas réglable par DefInjected : l'index juste change avec chaque combinaison de mods.

### E2. Outils « fist » / « venom talon » de MSE2 : opérations C# de JPatchOperation (défaut d'outil, simple)

- MSE2 copie les comps `HediffCompProperties_VerbGiver` (avec leurs `tools`) de la main vanilla vers ses propres mains (`ArchotechHand`, `AA_MutantHand`, modules `VenomTalonModule`…) avec `PatchOperationAddCopy`, `PatchOperationAddOrMerge` et `PatchOperationAddOrMergeCopy`. Ces trois opérations C# sont fournies par `JPatchOperation.dll`, embarquée dans MSE2.
- L'extracteur ne les exécute pas : `mse2.core\report.txt` les liste dans « Patchs non exécutés ». Leur comportement, décompilé, est simple : copier les nœuds de `fromxpath` sous `xpath`, ou fusionner par nom d'élément.
- Les clés produites ont un handle (`comps.HediffComp_VerbGiver.tools.fist.label`) : justes quelle que soit la combinaison de mods. Seuls deux mods les utilisent : MSE2 (25 opérations) et A Dog Said Animal Prosthetics 2 (9).

## Relevé du 03/12/2026 : autres clés à index instable (après le point E)

Lecture seule du workshop pour les 1 033 mods de `out\`, détail dans `Inventaire\work\Releve_index_instable.csv`. Le patch par texte du point E couvre les éléments d'**objet** sans handle ajoutés par patch. Restent :

- **Cas 2 : ligne de texte simple ajoutée par patch à la liste d'une def d'un autre mod**, 37 textes. `customEffectDescriptions` de gènes (35 : MMMM Convergence et Integrations Genetics, Insector Patch, Alpha Animals) et `customUnlockTexts` (2 : VGE). Aucun autre mod actif en 1.6 n'ajoute à ces mêmes listes (Too Many Mods le fait, mais dans son dossier 1.5) : l'index est juste chez toi, le risque concerne d'autres combinaisons. Les `triviaFacts` d'Aquariums (744) sont stables : la liste arrive avec le comp ajouté.
- **Cas 3 : `<li MayRequire>` dans la propre liste d'un mod, suivi d'éléments porteurs de texte**, 20 textes hors menus. Brewery (`optionalNames` du tonneau de fermentation, 11), EPOE Forked (conseils `tips`, 6), RimThunder Mobile Infantry (`verbProps`, 2), EBSG (`parts`, 1). Sans le mod requis, le jeu retire l'élément et tout le reste se décale : textes au mauvais endroit pour ces joueurs. Les menus XML Extensions (243 réglages) sont déjà traités par `tKey`.
- **Cas 4 : handle suffixé `-N` dans un fichier issu de patch**, 117 clés dans 7 mods (Obelisk Control 36 `CompObeliskAction`, Deadman Switch 32 `tools.muzzle`/`barrel`, Mighty Persona Bondforge 30, VIE Eat 10…). Le numéro ne bouge que si un autre mod ajoute un élément de même handle à la même liste : aucun cas trouvé, risque faible.

Propositions : étendre le patch par texte aux cas 2 (lignes de texte ajoutées par patch) et 3 (éléments après un `li` conditionnel) ; laisser le cas 4 comme limite connue.

## Fait le 03/12/2026 (point E, « Patch par texte » puis cas 2 et 3, choix de l'utilisateur)

- **E1, patch par texte** (`TextPatches.cs`) : un élément de liste sans handle n'est plus traduit par sa clé à index. Il l'est par un patch XML qui le retrouve par son texte anglais dans la def (`PatchOperationReplace`, `success Always`). Cela vaut pour un élément ajouté par le patch d'un mod à la def d'un autre, ou placé après un `<li MayRequire>`. Le texte devient une clé Keyed `DFP_TP_…` (`Keyed\DFP_TextPatch.xml`, traduite avec les outils habituels). L'opération est écrite dans `out\<id>\Patches\DFP_TextPatch.xml` avec une marque `{{clé}}`. `Sync-Translations.ps1` remplace la marque par la traduction, retire les opérations encore à `TODO` et ne copie pas le Keyed.
- **Cas 2 et 3** : même mécanisme pour les lignes de texte simples (`customEffectDescriptions`, `customUnlockTexts`, remplacement du `<li>` entier) et pour les éléments qui suivent un `li` conditionnel (Brewery, conseils EPOE, RimThunder, EBSG).
- **E2** : les opérations `PatchOperationAddCopy`, `PatchOperationAddOrMerge` et `PatchOperationAddOrMergeCopy` de JPatchOperation sont exécutées par l'extracteur. MSE2 gagne 9 libellés d'outils, remplis par l'officiel (8) et la mémoire (1).
- **Réextraction** de 33 mods. La calibration est inchangée (529, 33, 7, 9, 20, 6). Les traductions déjà saisies ont toutes été reprises par leur texte anglais : aucun nouveau `TODO`. Les 17 entrées restées à `TODO` (VFE Core 4, VIE Eat 7, Phytokin 2, Insector Patch 4) appartiennent à des mods pas encore traduits ; leurs opérations ne sont pas copiées.
- **Pack** : 269 opérations dans 18 fichiers `T\<code>\Patches\<code>\DFP_TextPatch.xml`. Ils couvrent les familles Biotech, Médecine, Other, Aoba, Progression, Odyssey, Véhicules, Production, Colons, Idéologie et Vanilla Expanded. Le XML est valide, aucune marque n'est restée. Il ne reste plus de clé à index instable dans le pack.
- **EBSG** : les termes sont validés (Glossaire). « Offset from mechanitor » devient « Décalage par rapport au méchanitor », forme officielle de Biotech avec la majuscule. « Factor from mechanitor » devient « Facteur du méchanitor ».
- **En passant** :
  - Cinders : « throw PEG » n'existe qu'avec Ancient amorphous threat. Le texte part en variante (`T/fac26a`), traduction reprise.
  - CeleTech Shuttle Expansion : l'anglais du mod a changé (onglet « CeleTech Arsenal », description du vaisseau). Les 5 textes signalés sont mis à jour.
- **Limites restantes** :
  - Les textes plus profonds dans un élément ajouté sans handle ne sont pas convertis (1 cas : `reportStringOverride` d'un nœud de `thinkRoot` de Cinders, signalé dans `report.txt`).
  - Le cas 4 (handles `-N`) reste une limite connue.
  - Deux placeholders `{0_objective}` manquent dans Alpha Animals (`AA_LetterMatureFleshbeast`, `AA_LetterMime`). C'est antérieur à ce travail. Corrigé le 03/12 (« {0_gender ? le : la : le/la} sauver », « trop forte pour {0_objective} », formes de l'officiel), synchro `-Only`.
- **À vérifier en jeu par l'utilisateur** :
  - les libellés des comps de lancement de vaisseau ;
  - les lignes « méchanitor » du détail des statistiques (EBSG) ;
  - le « poing » des mains MSE2 ;
  - les noms des tonneaux de Brewery ;
  - les conseils d'EPOE ;
  - l'absence d'erreurs `DFP_TextPatch` dans le journal.
