# Constats : qualité du français embarqué par les mods exclus du pack (02/12/2026)

État des lieux, rien n'a été modifié. Les décisions (inclure un mod dans le pack, proposer une PR à l'auteur) restent à prendre avec l'utilisateur.

## Périmètre et méthode

- **87 mods** exclus du pack parce qu'ils embarquent leur propre français : statut `FR embarqué à jour` (≥ 95 %, 84 mods) ou `FR embarqué relu` (`Exclusions.csv`, 3 mods). Ils représentent 12 390 textes, dont 7 613 pour RimPacts.
- Le français du mod est mis en regard de l'anglais extrait par l'inventaire (`Inventaire\work\mesures\<id>`), sur la même clé. Lecture seule du workshop.
- Contrôles automatiques : `--check` de l'extracteur (longueur, placeholders), texte identique à l'anglais, mots anglais, tutoiement, termes officiels (`Officiel.csv`, même type et même champ), majuscules des labels, typographie.
- Ces contrôles ne voient ni la traduction automatique ni les contresens. J'ai donc relu un échantillon de chaque mod : les 6 textes les plus longs et 4 textes courts, plus 30 textes de RimPacts tirés au hasard.

Données hors dépôt : `mods_audit\Analyses traductions\FR_embarque_2026-12-02\`

| Fichier | Contenu |
|---|---|
| `verdicts.csv` | **verdict par mod** (bon / passable / mauvais) et remarque |
| `synthese.csv` | indicateurs automatiques par mod |
| `entrees_signalees.csv` | 489 entrées relevées par les contrôles automatiques |
| `echantillons.txt` | les paires anglais / français relues |
| `check_<id>.txt` | sortie de `--check` |
| `scripts\` | scripts de l'audit (à relancer pour une nouvelle mesure) |

## Bilan

| Verdict | Mods | Textes | Ce que c'est |
|---|---:|---:|---|
| Bon | 34 | 11 054 | traduction humaine ou très bien relue, naturelle ; quelques écarts de termes |
| Passable | 42 | 1 061 | traduction automatique littérale, compréhensible, contresens ponctuels, termes non officiels |
| Mauvais | 11 | 275 | fautes d'orthographe, contresens qui changent le sens, textes non traduits |

Les automatismes ne détectent presque rien. Aucun placeholder perdu, seulement 2 sur 7 414 dans RimPacts. Les dépassements de longueur sont ceux d'un français normal (« TROP LONG » de 2 à 5 caractères sur des titres de lettres). Les vrais défauts ne se voient qu'à la lecture.

### 1. Bon (34 mods, 89 % des textes)

- **RimPacts** (7 613 textes) : traduction soignée et cohérente (apostrophes typographiques, `{0} %`, « d'argent »). Points à signaler :
  - 3 % manquants : 199 textes restent en anglais en jeu, dont 73 defs, faute de clé ;
  - termes de faction éloignés de l'officiel : « Tribal / Tribaux » pour *tribesman / tribespeople* (officiel : « indigène(s) »), « Chef de tribu » (« chef »), « Chef de l'alliance » (« premier conseiller ») ;
  - labels de faction et de diplomatie en majuscule (109), alors que l'officiel les écrit en minuscule.
- Les mods de Shunter, RimMarket, Achtung!, New Game Plus, YART, Prisoners Can Betray, Disease Immunity Tracker, Dynamic Trade Interface, Chemfuel Appliances, Plasteel Surgery, Local Mineral Scanner, Search and Destroy… se lisent comme du français écrit pour le jeu. Écarts isolés relevés dans `verdicts.csv` :
  - YART : « empreintes technologiques » au lieu de « schémas techniques » ;
  - Prisoners Can Betray : « réquisition » au lieu de « mobiliser » ;
  - Simple Improve : « Préréglages de Difficulté » (contresens).

### 2. Passable (42 mods), presque tous de Mlie

36 des 46 mods `mlie.*` sont passables (5 bons, 5 mauvais). Ils semblent traduits automatiquement de façon uniforme (même phrase type « Version installée du mod : {0} », vouvoiement, points finaux ajoutés). Le texte se comprend mais reste littéral, avec des contresens ponctuels :

- « qualité de la tendance médicale » (*tend quality*, Relevant Stats in Description) ;
- « Seul l'affichage est disponible » (*Only show available*, Stuff List) ;
- « autoriser le pillage » (*allow looted* [weapons], XND Profitable Weapons) ;
- « Effectuez les exercices par ordre de valeur » (*Drill in order of value*, Mining Priority, Uuugggg) ;
- termes non officiels : « mécanicien » (méchanitor), « ferme d'hémoglobine » (exploitation d'hémogène), « zone d'accueil » (zone de base), « Pauvre / Travail de maître » (médiocre / chef-d'œuvre), « pods » (capsules de transport) ;
- quelques textes laissés en anglais : « Rotten », « Prison Commons », une phrase de Weapons Sorter.

Hors Mlie : Faster Biosculpting Pod (« Médicament de Glitterworld », « Biosculpteur Rapide »), Fluffy Breakdowns, Cash Register (« abattus » pour *downed*), Automatic Stump Chopping (coquilles).

### 3. Mauvais (11 mods, 275 textes)

| Mod | Textes | Défaut |
|---|---:|---|
| Rim Saves (arandomkiwi) | 66 | fautes répétées « il y à », « à été », « vont êtres » |
| Best Mix (Mlie) | 57 | « Toggle journal », « Plus Abîmer », « Autorisez », « map » |
| Open the Windows | 57 | automatique incohérent : « Ouvrez-vous sur l'extérieur », « Équipé de volets en verre » |
| Tending Takes Time (Mlie) | 27 | contresens sur *tend time* : « durée de l'indemnisation », « durée de vie », « temps d'attente » |
| No Job Authors | 19 | aucun accent dans tout le fichier (« activee », « batiments »), « factures » pour *bills* |
| Use Bedrolls | 17 | coquilles (« coucahe », « ocuchage »), mot à mot |
| Raids For Me (arandomkiwi) | 13 | « trés », « sa à dégradé », « vous raidé » |
| We Are United | 9 | « Persuedé », « a décliné de s'unir », « reunir » |
| Auto Tamer (Mlie) | 8 | « Train automobile », « Apprivoiser l'automobile » |
| I Clearly Have Enough (Mlie) | 1 | son seul texte est un contresens : « pas assez de cartes » |
| Bad Leather Category (Mlie) | 1 | son seul texte n'est pas traduit (« bad leather ») |

## Mods passables et mauvais : auteurs et dépôts

Liste complète (53 mods), avec le lien Workshop, le dépôt du mod original et la remarque de qualité : [`Constats_FR_embarque_2026-12-02_mods.csv`](Constats_FR_embarque_2026-12-02_mods.csv) (`;`, UTF-8 avec BOM).

Un dépôt est connu pour 49 des 53 mods. Origine :
- 43 viennent du champ `url` d'`About.xml` et 1 de la description du mod ;
- 5 ont été trouvés par recherche web ;
- l'existence de chacun a été vérifiée le 02/12/2026 par `git ls-remote`.

« maint. Mlie » : version continuée par Mlie, dont le dépôt `emipa606/<Nom>` est le seul à jour (l'auteur indiqué est celui du mod original).

Cas particuliers :
- **No Job Authors** : le dépôt original `dougbenham/Rimworld-No-Job-Authors` est inaccessible. Le fork `Jellypowered/no-job-authors` a les options bêta du mod installé (à confirmer avant une PR).
- **Cash Register (Continued)** et **Drop All Inventory (Continued)** : seul le dépôt du mod original a été trouvé (OrionFive, CaptainMuscles), pas celui de la version continuée.
- **Faster Biosculpter Pod** et **Automatic Stump Chopping** : aucun dépôt trouvé (Workshop seulement).

### Mauvais

| Mod | packageId | Auteur | Textes | Dépôt |
|---|---|---|---:|---|
| RimSaves | `arandomkiwi.rimsaves` | aRandomKiwi | 66 | [aRandomKiwi/RimSaves](https://github.com/aRandomKiwi/RimSaves) |
| [JPT] Open The Windows | `jpt.openthewindows` | jptrrs | 57 | [jptrrs/OpenTheWindows](https://github.com/jptrrs/OpenTheWindows) |
| Best Mix (Continued) | `mlie.bestmix` | pelador (maint. Mlie) | 57 | [emipa606/BestMix](https://github.com/emipa606/BestMix) |
| Tending Takes Time | `mlie.tendingtakestime` | Mlie | 27 | [emipa606/TendingTakesTime](https://github.com/emipa606/TendingTakesTime) |
| No Job Authors | `doug.nojobauthors` | Doug | 19 | [Jellypowered/no-job-authors](https://github.com/Jellypowered/no-job-authors) |
| Use Bedrolls - Continued | `memegoddess.usebedrolls` | Uuugggg | 17 | [MemeGoddess/RimWorld-UseBedrolls](https://github.com/MemeGoddess/RimWorld-UseBedrolls) |
| Raids For Me | `arandomkiwi.raidsforme` | aRandomKiwi | 13 | [aRandomKiwi/Raids-For-Me](https://github.com/aRandomKiwi/Raids-For-Me) |
| We Are United | `sl4vp0wer.weareunited` | Sl4vP0weR | 9 | [SlavRim/WeAreUnited](https://github.com/SlavRim/WeAreUnited) |
| Auto Tamer (Continued) | `mlie.autotamer` | Halituis Amaricanous (maint. Mlie) | 8 | [emipa606/AutoTamer](https://github.com/emipa606/AutoTamer) |
| Bad Leather Category | `mlie.badleathercategory` | Mlie | 1 | [emipa606/BadLeatherCategory](https://github.com/emipa606/BadLeatherCategory) |
| I Clearly Have Enough! (Continued) | `mlie.iclearlyhaveenough` | ChippedChap (maint. Mlie) | 1 | [emipa606/IClearlyHaveEnough](https://github.com/emipa606/IClearlyHaveEnough) |

### Passables

| Mod | packageId | Auteur | Textes | Dépôt |
|---|---|---|---:|---|
| Remove All Bodyparts (Continued) | `mlie.removeallbodyparts` | LingLuo (maint. Mlie) | 133 | [emipa606/RemoveAllBodyParts](https://github.com/emipa606/RemoveAllBodyParts) |
| Rails and Roads of the Rim (Continued) | `mlie.railsandroadsoftherim` | Vampiresbane (maint. Mlie) | 130 | [emipa606/RailsAndRoadsOfTheRim](https://github.com/emipa606/RailsAndRoadsOfTheRim) |
| Relevant Stats In Description | `mlie.relevantstatsindescription` | Mlie | 116 | [emipa606/RelevantStatsInDescription](https://github.com/emipa606/RelevantStatsInDescription) |
| Reclaim, Reuse, Recycle (Continued) | `mlie.reclaimreuserecycle` | DoctorVanGogh (maint. Mlie) | 91 | [emipa606/ReclaimReuseRecycle](https://github.com/emipa606/ReclaimReuseRecycle) |
| Clothing Sorter | `mlie.clothingsorter` | Mlie | 47 | [emipa606/ClothingSorter](https://github.com/emipa606/ClothingSorter) |
| Various Space Ship Chunk (Continued) | `mlie.variousspaceshipchunk` | totobrother (maint. Mlie) | 35 | [emipa606/VariousSpaceShipChunk](https://github.com/emipa606/VariousSpaceShipChunk) |
| Stuff List (Continued) | `mlie.stufflist` | Pretzalcohuatl (maint. Mlie) | 34 | [emipa606/StuffList](https://github.com/emipa606/StuffList) |
| Weapons Sorter | `mlie.weaponssorter` | Mlie | 32 | [emipa606/WeaponsSorter](https://github.com/emipa606/WeaponsSorter) |
| BioSculptingPlus (Continued) | `mlie.biosculptingplus` | Waether (maint. Mlie) | 31 | [emipa606/BioSculptingPlus](https://github.com/emipa606/BioSculptingPlus) |
| Faster Biosculpter Pod | `inglix.fasterbiosculptingpod` | Inglix | 31 | — |
| Linkable Settings | `mlie.linkablesettings` | Mlie | 29 | [emipa606/LinkableSettings](https://github.com/emipa606/LinkableSettings) |
| Custom Prisoner Interactions | `mlie.customprisonerinteractions` | Mlie | 28 | [emipa606/CustomPrisonerInteractions](https://github.com/emipa606/CustomPrisonerInteractions) |
| Ice Is Slippery | `mlie.iceisslippery` | Mlie | 26 | [emipa606/IceIsSlippery](https://github.com/emipa606/IceIsSlippery) |
| [ARY] Automatic Stump Chopping [1.5 to 1.7] | `arylice.rimworld.automaticstumpchopping` | Arylice | 22 | — |
| Show Mod Updates | `mlie.showmodupdates` | Mlie | 22 | [emipa606/ShowModUpdates](https://github.com/emipa606/ShowModUpdates) |
| Cash Register (Continued) | `orion.cashregister` | Zaljerem | 22 | original seulement : OrionFive/CashRegister |
| [XND] Profitable Weapons (Continued) | `mlie.xndprofitableweapons` | XeoNovaDan (maint. Mlie) | 21 | [emipa606/XNDProfitableWeapons](https://github.com/emipa606/XNDProfitableWeapons) |
| Fluffy Breakdowns (1.7 Update) | `theeyeofbrows.fluffybreakdowns` | TheEyeOfBrows | 18 | [TheEyeOfBrows/FluffyBreakdowns](https://github.com/TheEyeOfBrows/FluffyBreakdowns) |
| Interaction-Area Settings | `mlie.interactionareasettings` | Mlie | 17 | [emipa606/InteractionAreaSettings](https://github.com/emipa606/InteractionAreaSettings) |
| Smarter Deconstruction and Mining (Continued) | `mlie.smarterdeconstructionandmining` | legodude17 (maint. Mlie) | 17 | [emipa606/SmarterDeconstructionAndMining](https://github.com/emipa606/SmarterDeconstructionAndMining) |
| Auto-Name Animals (Continued) | `mlie.autonameanimals` | Sky (maint. Mlie) | 15 | [emipa606/AutoNameAnimals](https://github.com/emipa606/AutoNameAnimals) |
| Mining Priority (Continued) | `uuugggg.miningpriority` | Uuugggg | 14 | [Halicade/RimWorld-MiningPriority](https://github.com/Halicade/RimWorld-MiningPriority) |
| Combat Readiness Check (Continued) | `mlie.combatreadinesscheck` | MarvinKosh (maint. Mlie) | 14 | [emipa606/CombatReadinessCheck](https://github.com/emipa606/CombatReadinessCheck) |
| [SYR] Harvest Yield (Continued) | `mlie.syrharvestyield` | Syrchalis (maint. Mlie) | 12 | [emipa606/SYRHarvestYield](https://github.com/emipa606/SYRHarvestYield) |
| Fuel Economy (Continued) | `mlie.fueleconomy` | Uuugggg (maint. Mlie) | 11 | [emipa606/FuelEconomy](https://github.com/emipa606/FuelEconomy) |
| Prisoners Should Fear Turrets | `mlie.prisonersshouldfearturrets` | Mlie | 11 | [emipa606/PrisonersShouldFearTurrets](https://github.com/emipa606/PrisonersShouldFearTurrets) |
| All Memories Fade | `mlie.allmemoriesfade` | Mlie | 10 | [emipa606/AllMemoriesFade](https://github.com/emipa606/AllMemoriesFade) |
| Prisoners Dont Have Keys | `mlie.prisonersdonthavekeys` | Mlie | 9 | [emipa606/PrisonersDontHaveKeys](https://github.com/emipa606/PrisonersDontHaveKeys) |
| Quality And Durability (Continued) | `mlie.qualityanddurability` | Amnabi (maint. Mlie) | 9 | [emipa606/QualityAndDurability](https://github.com/emipa606/QualityAndDurability) |
| BoomMod Expanded | `mlie.boommodexpanded` | Mlie | 8 | [emipa606/BoomModExpanded](https://github.com/emipa606/BoomModExpanded) |
| Haul Mined Chunks | `mlie.haulminedchunks` | Mlie | 8 | [emipa606/HaulMinedChunks](https://github.com/emipa606/HaulMinedChunks) |
| Some Like It Rotten | `mlie.somelikeitrotten` | Mlie | 8 | [emipa606/SomeLikeItRotten](https://github.com/emipa606/SomeLikeItRotten) |
| Dress for the Weather (Continued) | `mlie.dressfortheweather` | Daniel (maint. Mlie) | 6 | [emipa606/DressForTheWeather](https://github.com/emipa606/DressForTheWeather) |
| Drug Policy Fix (Continued) | `mlie.drugpolicyfix` | pelador (maint. Mlie) | 4 | [emipa606/DrugPolicyFix](https://github.com/emipa606/DrugPolicyFix) |
| Perspective: Buildings (Continued) | `mlie.perspectivebuildings` | Owlchemist (maint. Mlie) | 4 | [emipa606/PerspectiveBuildings](https://github.com/emipa606/PerspectiveBuildings) |
| Harvest When Butchering | `mlie.harvestwhenbutchering` | Mlie | 3 | [emipa606/HarvestWhenButchering](https://github.com/emipa606/HarvestWhenButchering) |
| Log After Def Error (Continued) | `mlie.logafterdeferror` | ordpus (maint. Mlie) | 3 | [emipa606/LogAfterDefError](https://github.com/emipa606/LogAfterDefError) |
| Move Interaction Cell | `mlie.moveinteractioncell` | Mlie | 3 | [emipa606/MoveInteractionCell](https://github.com/emipa606/MoveInteractionCell) |
| Prison Commons (Continued) | `mlie.prisoncommons` | Ben Lubar (maint. Mlie) | 3 | [emipa606/PrisonCommons](https://github.com/emipa606/PrisonCommons) |
| Drop All Inventory (Continued) | `ganja.dropinventory` | Captain Muscles | 2 | original seulement : CaptainMuscles/CM_Drop_Inventory |
| Emporium (Continued) | `mlie.emporium` | pelador (maint. Mlie) | 1 | [emipa606/Emporium](https://github.com/emipa606/Emporium) |
| Plants Are Fun | `mlie.plantsarefun` | Mlie | 1 | [emipa606/PlantsAreFun](https://github.com/emipa606/PlantsAreFun) |

## Pistes (à décider)

1. **Inclure dans le pack** les 11 mods « mauvais » (`Inclusions.csv`, comme Smarter Visitors le 27/11) : 275 textes, peu de travail. Les deux mods à un seul texte se règlent en une ligne chacun.
2. **Mlie** : une PR groupée sur ses dépôts (il accepte les contributions, cf. Smarter Visitors). Elle corrigerait à la source ses 36 mods passables et ses 5 mauvais, environ 975 textes, au lieu de les reprendre dans le pack.
3. **RimPacts** : signaler à l'auteur les 199 textes manquants et l'écart aux termes officiels des factions. Sinon, l'inclure dans le pack : 7 613 textes, mais une traduction existante de bonne qualité à reprendre comme base.
4. Les mods « bons » restent exclus.

Rappel : l'exclusion se fonde aujourd'hui sur la couverture (≥ 95 %), pas sur la qualité. Pour en tenir compte, il faudrait ajouter à `Inventaire\README.md` une règle du type « un français embarqué jugé mauvais à la relecture est remplacé (`Inclusions.csv`) ».
