# Constats du 08/12/2026 : textes périmés, lot 5 (le reste)

Suite de [`Constats_attention_2026-12-08.md`](Constats_attention_2026-12-08.md), lot 5.

Il reste 115 marques `ATTENTION` dans 33 mods. Le constat général en annonçait environ 65 : le compte était sous-estimé. J'ai relu toutes les entrées, avec leur ancien anglais, leur nouvel anglais et notre français.

## Classement

- **19 marques à retirer sans changement.** L'anglais n'a changé que dans la forme (espaces, « powerarmor » → « power armor », « ColorOne » → « Color 1 »…), ou notre français suit déjà le nouveau texte (scénario de Citadel). Voir « Marques retirées sans changement ».
- **96 textes à retraduire** sur l'anglais actuel (annexe). Ce sont surtout :
  - **des phrases ajoutées** : régénération des hybrides de VGE, persona du bâton, mildiou, immunité au feu, une table holographique par vaisseau… ;
  - **des phrases retirées** : santé mentale chez VGE, ancien nom du PV4, échauffement partagé du neurophage, premier paragraphe de l'armure Pandora… ;
  - **des mécaniques changées** :
    - climatiseur de Dubs : 500 unités partagées au lieu d'une puissance réglable ;
    - colonne de Nephlite : chauffe aussi ;
    - météore de Gravcaster : ressource choisie ;
    - invocations de Horaxian : des groupes au lieu d'une créature ;
  - **deux capacités renommées dans Neurophage** :
    - *Psychic mimicry* devient *Passive: Neural engine* ;
    - *Psychic takeover* devient *Psionic disruption*, avec un nouvel effet.
  - **Vehicle Framework** : les messages nomment maintenant le véhicule (`{0_labelShort}`).

## Termes et choix à valider

| Point | Proposition | Source |
|---|---|---|
| DMS Synthetic : *Armiman* devient *Army man* | garder « Armiman » | glossaire (noms d'unités DMS inchangés) ; les recettes du mod disent encore « Armiman » |
| Frontier : *infantry autocannon* | canon automatique d'infanterie | officiel *autocannon* = « canon automatique » |
| Geomancer : *overhead mountain*, *thin rock* | plafond rocheux épais, plafond de pierre fin | officiel `RoofDef` ; corrige aussi l'ancien « montagne au-dessus » |
| Hydromancer : *blighted crops* | cultures atteintes de mildiou | officiel *blight* = « mildiou » |
| Citadel : *simple meals* / *stews* | 8 plats simples, 8 ragoûts simples | officiel « plat simple » |
| Citadel : formes d'ordre | « Pyrolyse… », « Recycle l'acier des matériaux. », « Cuisine 8 ragoûts simples. » | troisième personne, comme les autres `jobString` du mod |
| Aoba Framework : *special environment bill* | ordre à environnement spécial | Conventions (*bill* = « ordre ») |
| Neurophage : *Passive: Neural engine* | passif : moteur neuronal | forme « passif : … » de VPE |
| Neurophage : *Psionic disruption* | perturbation psionique | |
| Neurophage : *Evolution: Psionic proxy* | Évolution : relais psionique | |
| VGE : *hell blast* (Cthrumbo) | « rayon d'infernosphère » | nom de la capacité dans notre traduction de VGE (`GR_HellsphereBlast`) |
| Bâton psychique (Lyn) : texte de persona | texte de nos autres armes à persona | traduction déjà faite (« Cette arme a une conscience… », Grav Hammer) |
| Space Services : *orbital ship crash* | écrasement de vaisseau orbital | |
| Horaxian : *Fleshmass nucleus* | noyau de chair | officiel |

## Marques retirées sans changement (19)

- **DMS Mobile Dragoon :**
  - `DMSMD_Scenario` : message de départ et description ;
  - `DMS_Module_AT34_Core`, `DMS_Apparel_AT34_Core` ;
- **DMS Motorized :**
  - `DMS_Mule_ATV.properties.roles.2.label` (« passager arrière ») ;
  - nœud A.R.E.S. du Chameleon ;
- **DMS Synthetic :** `DMS_Mech_Armiman.label` (voir le tableau) ;
- **Citadel :**
  - `FTC_Wall_Flame_Gun` : nom et description ;
  - `FTC_LostFortress` : description et `scenario.description`, déjà sur le nouveau texte ;
- **Better Needs Tab :** `BNT_ResetConfirm`, `BNT_ResetThoughtsConfirm` ;
- **Vehicle Framework :** `VF_DisembarkAllPawns`, `VF_ColorOne`, `VF_ColorTwo`, `VF_ColorThree` ;
- **VPE Horaxian :** `VPE_VOIDpulse` ;
- **VPE Veincaster :** `VPE_ConcentratedAssault_STNL`.

## Application

Le script remplace chaque texte **dans son fichier**, et non seulement par sa clé. La même clé peut en effet exister dans une variante CE, comme `FTC_Wall_Flame` dans `FTC_Bunker_CE.xml`. Un essai à blanc a déjà été fait : les 96 clés sont trouvées, et les 115 marques seront retirées dans 56 fichiers.

## Suite

Après validation :

1. appliquer l'annexe ;
2. lancer la typographie et l'audit `-Only` sur les 33 mods ;
3. synchroniser ceux qui sont dans `Families.json` (`-Only`) ;
4. commiter dans `out` ;
5. clore le relais des textes périmés dans `Dette.md`, puisque toutes les marques seront traitées.

## Fait le 08/12/2026 (propositions validées par l'utilisateur)

- Les 96 textes de l'annexe sont appliqués, chacun dans son fichier. Les 115 marques `ATTENTION` sont retirées dans 56 fichiers. Il ne reste **aucune marque** dans `out`.
- La typographie a corrigé 19 textes. L'audit `-Only` sur les 33 mods ne relève rien. Les 33 mods sont synchronisés (`-Only`).
- Commit `cdb4532e` dans `out`.
- Le relais « Anglais de `English\DefInjected` ignoré avant le 02/12 » passe de `Dette.md` à `Dette_historique.md` (§2).
- À vérifier en jeu (par l'utilisateur) : les messages de Vehicle Framework qui nomment le véhicule (`{0_labelShort}`), et les deux capacités renommées de Neurophage.

## Annexe : textes proposés


### `aoba.deadmanswitch.mobiledragoon`

- `DMS_Module_RelayAntenna.description` : Un module d'antenne qui étend la portée de contrôle sur les méchas alliés. Bien que la portée de contrôle soit relativement limitée, elle suffit pour coordonner l'infanterie autour du châssis.
- `DMS_Apparel_RelayAntenna.description` : Un module d'antenne qui étend la portée de contrôle sur les méchas alliés. Bien que la portée de contrôle soit relativement limitée, elle suffit pour coordonner l'infanterie autour du châssis.
- `DMS_Apparel_PV4_Core.description` : Un ancien modèle de Dragoon, célèbre pour le risque de démembrer les pilotes peu habiles pendant le pilotage. Il remonte à l'intervention armée de la flotte coloniale lors de la crise de Zartha. \n\n Selon la légende, un groupement blindé équipé de ce type de Dragoon a anéanti en trois jours seulement une armée plusieurs fois supérieure. Retiré du service et remplacé par des modèles plus sûrs il y a près d'un siècle, il circule rarement dans les mondes périphériques. Mais sa conception extrêmement compacte lui donne des performances que même les Dragoons modernes ne peuvent égaler. \n\n Pour assurer la sécurité du pilote, il faut que celui-ci porte une tenue de pilote spécialisée.
- `DMS_Apparel_PV8_Core.description` : Une armure assistée lourdement armée, ou « Dragoon », utilisée par la force opérationnelle de l'armée coloniale. C'est probablement le plus gros équipement d'infanterie déployé par la flotte coloniale à la surface de cette planète. Son blindage extrêmement épais et son puissant système d'alimentation permettent à la garnison au sol de conserver une puissance de feu mobile suffisante pour faire face aux troubles du projet de colonisation.

### `aoba.deadmanswitch.motorized`

- `DMS_Chelydridae_MainBattleTank_Blueprint.description` : Le véhicule de combat principal automatisé actuellement en service dans la flotte coloniale est conçu pour mener en théorie un combat autonome entièrement létal. Toutefois, par crainte pour sa fiabilité dans un environnement de communication hostile sur le champ de bataille, un espace dédié à deux membres d'équipage a été prévu dans le compartiment arrière.
- `DMS_Chelydridae_MainBattleTank.description` : Le véhicule de combat principal automatisé actuellement en service dans la flotte coloniale est conçu pour mener en théorie un combat autonome entièrement létal. Toutefois, par crainte pour sa fiabilité dans un environnement de communication hostile sur le champ de bataille, un espace dédié à deux membres d'équipage a été prévu dans le compartiment arrière.
- `DMS_Mule_ATV_Blueprint.description` : Une plateforme mobile légère utilisée pour la manutention tout-terrain et le transport sur de courtes distances. Les modèles de production de ce type remontent à l'époque d'avant la colonisation spatiale, mais le nom exact reste inconnu.
- `DMS_Mule_ATV.description` : Une plateforme mobile légère utilisée pour la manutention tout-terrain et le transport sur de courtes distances. Les modèles de production de ce type remontent à l'époque d'avant la colonisation spatiale, mais le nom exact reste inconnu.
- `DMS_Chameleon_UpgradeTree.nodes.1.description` : Remplacer la mitrailleuse légère par défaut par une mitrailleuse lourde Kord
- `DMS_Chameleon_UpgradeTree.nodes.2.description` : Remplacer la mitrailleuse légère par défaut par la mitrailleuse lourde multitube GAU-19/A
- `DMS_Chelydridae_UpgradeTree.nodes.0.description` : Remplacer le poste d'arme de la tourelle par un M61. Le GAU-4/M61 « Vulcan » est un redoutable système Gatling télécommandé monté sur véhicule, utilisé par l'armée. D'une efficacité exceptionnelle, il excelle en défense aérienne, en tir de suppression au sol et dans l'interception d'aéronefs lents volant près du sol. Ses munitions à noyau d'acier sont assez faciles à obtenir, mais il épuise très vite sa réserve interne.
- `DMS_Mule_UpgradeTree.nodes.0.description` : Le Mustang est une plateforme de combat autonome légère servant à coordonner les attaques d'infanterie grâce au C2IS (systèmes d'information de commandement et de contrôle). Ce système de conduite de tir exploite les modifications existantes de la plateforme et est piloté par des algorithmes prédéfinis, une configuration courante de la première génération d'automatroïdes.

### `aoba.exosuit.framework`

- `MF_FuelCellBoost.description` : La pile à carburant fournit de l'énergie supplémentaire aux systèmes de l'exosuit, ce qui augmente la vitesse de déplacement et de travail.
- `MF_Building_AutoRepairArm.description` : Un dispositif de réparation automatisé qui répare automatiquement l'exosuit placé sur la baie de maintenance ciblée. Nécessite de l'énergie.

### `aoba.fortress.frontier`

- `FT_HeavyMachinegun.description` : Une mitrailleuse lourde refroidie par eau, montée sur trépied. Simple et pratique mais assez lourde, elle a besoin d'un tireur pour être servie et déployée.
- `FT_InfantryAutoCannon.label` : canon automatique d'infanterie
- `FT_Gun_InfantryAutoCannon.label` : canon automatique d'infanterie
- `FT_Gun_InfantryAutoCannon.verbs.Verb_ShootCE.label` : canon automatique d'infanterie

### `aoba.fortress.industrial.citadel`

- `FT_ExtractChemFuelByCorpses.jobString` : Pyrolyse de la matière organique pour en tirer du chemfuel.
- `FT_ExtractChemFuelByJunks.description` : Pyrolyser 4 kilogrammes de matériaux divers pour en tirer 7 chemfuel. La ferraille doit être faite de matériaux combustibles qui ne se fondent pas.
- `FT_ExtractChemFuelByJunks.jobString` : Pyrolyse des matériaux divers pour en tirer du chemfuel.
- `FT_ExtractChemFuelByJunksPlus.description` : Pyrolyser 28 kilogrammes de matériaux divers pour en tirer 35 chemfuel. La ferraille doit être faite de matériaux combustibles qui ne se fondent pas.
- `FT_ExtractChemFuelByJunksPlus.jobString` : Pyrolyse des matériaux divers pour en tirer du chemfuel.
- `FT_ExtractSteelByJunks.description` : Fondre 8 kilogrammes de ferraille pour en récupérer les ressources. La ferraille doit être faite de matériaux qui se fondent.
- `FT_ExtractSteelByJunks.jobString` : Recycle l'acier des matériaux.
- `FT_ExtractSteelByJunksPlus.description` : Recycler 32 kilogrammes de ferraille pour en récupérer les ressources. La ferraille doit être faite de matériaux qui se fondent.
- `FT_ExtractSteelByJunksPlus.jobString` : Recycle l'acier des matériaux.
- `FTC_KitchenCookMealSimple.description` : Cuisiner 8 plats simples à partir d'un seul ingrédient.
- `FTC_KitchenCookMealSimple.jobString` : Cuisine 8 ragoûts simples.
- `FTC_Wall_Flame.description` : Un bunker à lance-flammes fixe, à demi enterré, qui forme une fortification permanente. Le tireur peut servir l'arme à l'intérieur en toute sécurité.\n\nC'est un ouvrage permanent : choisissez bien son emplacement.

### `aoba.framework`

- `FFF_EnvironmentalBill.label` : ordre à environnement spécial
- `FFF_EnvironmentalBill.helpText` : Certaines recettes ne peuvent être utilisées que si le bâtiment de production est dans le vide, dans un environnement propre ou en microgravité.\n\nLes exigences d'environnement d'une recette sont indiquées dans sa fiche d'info.
- `FFF_DoAutonomousBill.reportString` : travaille sur une machine autonome.
- `FFF_FinishAutonomousBill.reportString` : termine le processus.
- `FFF_DoAutonomousBill.label` : fabriquer sur une machine autonome

### `aoba.motorization.engine`

- `Make_EngineAssemble_Medium.description` : Assembler un moteur moyen, couramment utilisé par les chars, les camions et les avions lourds.

### `b4ttl3m3ds.betterneedstab`

- `BNT_BulkColorBorderTip` : Ouvre les réglages de barre de ces besoins : couleur de la barre et de l'icône, plus le style de barre commun à toutes les barres.
- `BNT_ThoughtAdditionalSettingsTitle` : Effets

### `cruesoe.progressionlessfurniture`

- `Ferny_Column.description` : Vous permet de travailler le bois en murs, portes, colonnes, sols, ponts et terrasses, et en assemblages qui servent à construire les meubles.

### `dubwise.dubsbadhygiene`

- `AirConOutdoorUnit.description` : Unité de climatisation multisplit. À placer dehors et à raccorder à des unités intérieures ou de chambre froide. Fournit 500 unités de refroidissement, réparties entre les unités intérieures qui en demandent encore. La consommation d'énergie suit le refroidissement réellement fourni.
- `LowCoolingCap` : Refroidissement insuffisant. Construisez d'autres unités extérieures.

### `gravship.tactical.holotable`

- `GFE_TacticalHolotable.description` : Une table tactique holographique qui s'adapte aux besoins d'un vaisseau. Sélectionnez l'option appropriée pour soutenir le vaisseau ou son équipage. Un seul effet de table holographique peut être actif à la fois par vaisseau.

### `jdubarb.spaceservices`

- `JDB_SpaceServices_VEE_SpaceBattle_ShuttleHazard.label` : danger de navette : écrasement de vaisseau orbital (VEE)
- `JDB_SpaceServices_VEE_SpaceBattle_ShuttleHazard.reason` : débris d'un vaisseau orbital écrasé

### `kupa.alphagenesintegrated`

- `AGI_EnableXenotypesDescription` : Choisissez les xénotypes qui reçoivent les modifications d'Alpha Genes. Elles prennent effet après un redémarrage du jeu et s'appliquent aux personnages nouvellement générés.

### `lovelydovey.sex.witheuterpe`

- `SEX_IntimacyLogging_Description` : Si activé, Intimacy et ses sous-mods écrivent des informations utiles dans le journal.

### `lyn.magicalconversionstaff`

- `VPWE_MeleeWeapon_PsyfocusStaffBladelink.description` : Un bâton ultratech parcouru de matériaux de concentration psychique. Il peut non seulement tirer une puissante charge magique, mais aussi accroître la sensibilité psychique et la dissipation de l'échauffement neuronal de son porteur, qui peut ainsi utiliser davantage ses pouvoirs psychiques. \nCette arme a une conscience qui ne peut se lier qu'à une seule personne. Le porteur et l'arme intelligente peuvent synchroniser leurs réflexes et attaquer avec une vitesse, une précision et une créativité effrayantes. Une fois liée à un porteur, la conscience de l'arme refuse d'être maniée par quelqu'un d'autre.

### `mrk.dignifieddeparture`

- `MRK_WalkToDepartureEdge.reportString` : parcourt le dernier bout de chemin à travers la colonie.
- `MRK_EscortToDepartureEdge.reportString` : accompagne TargetA en sécurité hors de la colonie.

### `nephlite.orbitaltradecolumn`

- `IceColumnMod.description` : Une colonne utilitaire qui fait office à la fois de grand climatiseur et de chauffage. Elle refroidit la pièce jusqu'à la température cible quand il fait trop chaud, et la réchauffe jusqu'à cette température quand il fait trop froid. Idéale pour les chambres froides et les congélateurs.

### `orion.hospitality`

- `CharmGuest.reportString` : tente de nouer des amitiés entre TargetA et vos colons.
- `GuestBedCount.stages.enough_beds.description` : Il y a assez de lits d'invités pour nous tous.

### `oskarpotocki.vanillafactionsexpanded.core`

- `VEF_AcidBuildup.description` : Une projection d'acide qui continue de causer des brûlures longtemps après l'attaque. Peut être soignée pour retirer l'acide et arrêter la brûlure.

### `oskarpotocki.vfe.pirates`

- `VFEP_GauntletDrop.textEnemy` : Un groupe de {0} de {1} est arrivé à bord de vaisseaux gauntlet qui s'écrasent sur votre colonie.
- `VFEP_GauntletStrat.arrivalTextEnemy` : Les vaisseaux gauntlet fournissent un tir de couverture et doivent être détruits immédiatement.

### `riko.controlspine`

- `RKCS_PandoraArmor.description` : Seul un porteur doté d'un rachis de contrôle peut s'y connecter : des prothèses de contention escamotables se déploient pour remplacer ses deux jambes, et un agent de luciferium à libération lente modifié lui est injecté en continu pour combler son besoin de luciferium. Le porteur devient dépendant au luciferium ; une fois l'armure retirée, l'approvisionnement cesse et le compte à rebours du sevrage commence.\n\nSans rachis de contrôle, on ne peut pas s'y connecter et sa protection n'est que d'un quart de la normale.

### `smashphil.vehicleframework`

- `ParatrooperDrop.textWillArrive` : Les {0_pawnsPluralDef} arriveront par les airs.
- `VF_HaulPawnToVehicle` : Charger dans {0_labelShort}
- `VF_NotEnoughCrew` : Pas assez de colons pour faire fonctionner {0_labelShort}.
- `VF_CannotFit` : {0_labelShort} ne peut pas atteindre la destination. Pas assez de place.
- `VF_NoPathForVehicle` : {0_labelShort} ne peut pas atteindre la destination.
- `VF_ManhunterTargetsVehicleTooltip` : Les animaux chasseurs d'hommes ciblent ce véhicule si un colon est à bord. Vide, il n'est pas ciblé.

### `vanillaexpanded.vgeneticse`

- `GR_CraftCosmicHorrorsExcavator.description` : Fabrique un excavateur de génome pour extraire les génomes d'animaux apprivoisés ou morts. Cet excavateur peut extraire les génomes de Cosmic Horrors des entités d'Anomaly.
- `GR_EldritchBoomalope.description` : Cette entité polymorphe est faite d'un ichor brun clair et ressemble à une bave amorphe. Elle semble extrêmement résistante et très difficile à abattre. Sa peau semble faite d'une substance puissamment acide, capable de dissoudre la chair humaine au moindre contact.\n\n<color=#E5E54C>Effet en jeu :</color> explose à sa mort dans une très puissante déflagration psionique. On peut aussi déclencher cette explosion sur ordre, mais elle blessera aussi la créature ! Régénère lentement sa santé.
- `GR_EldritchChicken.description` : Un amalgame impie de champignon, de crustacé, d'insecte et... de poulet. Peut-on même considérer cette créature comme vraiment vivante ?\n\n<color=#E5E54C>Effet en jeu :</color> ce poulet psionique pond BEAUCOUP d'œufs violets. Que demander de plus ?
- `GR_EldritchInsectoid.description` : Cette créature gorgée, semblable à une tique, a une masse grouillante de tentacules à la place de la tête et perçoit son environnement en combinant toucher et écholocation. Elle a perdu la capacité de s'enfouir sous terre, mais peut lancer de puissantes attaques psioniques.\n\n<color=#E5E54C>Effet en jeu :</color> tous les hybrides insectoïdes ont une bonne armure et aucune sensibilité aux toxines, mais ils sont toujours stériles et ne peuvent pas se reproduire, même si un débloqueur de fertilité a servi à les créer. Produit de la gelée d'insecte indicible, une nourriture très nourrissante et agréable.
- `GR_EldritchThrumbo.description` : Iä ! Iä ! Cthrumbo fhtagn ! Ph'nglui mglw'nfah Cthrumbo Rimworld wgah'nagl fhtagn ! Une créature gigantesque semblable à un calmar, qui se nourrit de peur et de cauchemars. La légende dit que le cthrumbo indicible est en réalité la créature la plus sage de l'univers : s'il choisissait de parler, il ferait simplement fondre l'esprit de tous ceux qui l'entourent.\n\n<color=#E5E54C>Effet en jeu :</color> tous les hybrides colossaux attaquent très lentement, mais frappent très fort et possèdent une armure naturelle. Capacité « rayon d'infernosphère » : deux fois par jour, le cthrumbo peut tirer un rayon d'infernosphère dévastateur.
- `GR_EldritchWolf.description` : Le dos de ce loup à l'air sauvage est une masse indistincte de tentacules et d'yeux malveillants, qui se déplacent sans cesse avant d'être réabsorbés dans sa peau.\n\n<color=#E5E54C>Effet en jeu :</color> tous les hybrides canins ont la capacité « poussée d'adrénaline », qui leur permet de se déplacer à 200 % de leur vitesse pendant un court moment, avant d'être fatigués et plus lents pendant une demi-journée. Cette créature n'a pas beaucoup de santé, mais elle est presque insensible aux dégâts et régénère lentement sa santé.
- `GR_Cathulhu.description` : On se demande sérieusement qui a l'idée de jouer avec des choses qui dépassent l'entendement. Un poulpe s'est-il déjà accroché à votre visage pour essayer de descendre dans votre gorge ? Eh bien, vous allez pouvoir le découvrir, avec une bonne dose de dents, de griffes et de boules de poils en prime.\n\nUn hybride félin aux gènes indicibles récessifs. Comparable à un grand félin ordinaire, comme une panthère, mais sa morsure ne se contente pas d'aveugler : le contact persistant de ses tentacules provoque aussi des accès de folie. Curieusement, il adore aussi caresser son maître avec ces mêmes tentacules, sans sortir les dents. Oh, je n'ai pas précisé qu'il a des dents le long de ces tentacules ?\n\n<color=#E5E54C>Effet en jeu :</color> comme tous les hybrides de chat, il esquive mieux au corps à corps et ses câlins sont plus fréquents. Ses morsures provoquent l'asphyxie, et il régénère lentement sa santé.

### `vanillaexpanded.vpsycastse`

- `VPE_Darkness.description` : Choisissez une zone où générer un orbe de ténèbres totalement opaque, dont la durée dépend de la sensibilité psychique du lanceur. L'orbe bloque la lumière dans la zone.

### `vpe.deadlife.sentinel`

- `VPE_ShamblerWipeSTNL.description` : Dissipe les archites de résurrection qui animent les zombies alliés de la région, ce qui les tue une fois de plus.
- `VPE_CorpseEmergenceSTNL.description` : Transforme le cadavre ciblé en poussière de résurrection et l'absorbe pour gagner en tolérance à la douleur et en capacité de régénération.
- `VPE_zombifySTNL.description` : Fait muter la créature ciblée en zombie qui combattra pour la faction du lanceur.
- `VPE_DeadlifecloudSTNL.description` : Matérialise un obus de résurrection qui fuit, pour relever à distance des créatures tombées.

### `vpe.geomancer.sentinel`

- `VPE_GeoAegisSTNL.description` : Téléporte au-dessus de l'endroit ciblé un bloc pris à une montagne lointaine, qui fait office de plafond rocheux épais.\n\nUtilisée dans une pièce, cette capacité remplace tout plafond de pierre fin et tout toit ordinaire par un plafond rocheux épais.

### `vpe.gravcaster.sentinel`

- `VPE_FallingSkyALTSTNL.description` : Détourne un météore contenant la ressource choisie pour le faire s'écraser à l'endroit ciblé ; son cœur peut ensuite être miné pour en obtenir le contenu.\n\nLe coût de chaque matériau proposé dépend à la fois du facteur de coût en concentration psychique du lanceur et de la valeur marchande de la ressource.

### `vpe.horaxian.sentinel`

- `VPE_BabyFleshSummonSTNL.description` : Fait surgir du néant un essaim de digipointes pour submerger les ennemis.
- `VPE_FleshSummonSTNL.description` : Invoque du néant un essaim de robustopointes.
- `VPE_BigFleshSummonSTNL.description` : Matérialise une meute d'entités faites de chair difforme.
- `VPE_MassiveFleshSummonSTNL.description` : Invoque deux amalgores à l'endroit ciblé ; blessés ou tués, ils produisent des rejetons hostiles.
- `VPE_NoctolSummonSTNL.description` : Fait surgir du néant un essaim de noctols pour combattre les ennemis du lanceur.
- `VPE_GorehulkSummonSTNL.description` : Invoque une meute de mastomonstres pour attaquer les ennemis du lanceur.
- `VPE_MetalhorrorIMP.description` : Invoque du néant une horde d'horreurs métalliques, qui attaquent les ennemis sans relâche.
- `VPE_DevourerSummonSTNL.description` : Fait surgir du néant une horde de dévoreurs, qui consomment rapidement les créatures ennemies.
- `VPE_ghoulSummonSTNL.description` : Arrache au néant un groupe de goules sauvages pour combattre les ennemis du lanceur.
- `VPE_ChimeraSummonSTNL.description` : Invoque une meute de chimères enragées, qui deviennent plus rapides quand elles subissent des dégâts.
- `VPE_NociosphereSummonSTNL.description` : Matérialise une nociosphère venue du néant. Cette entité peut être étudiée pour percer ses secrets.
- `VPE_FleshmassNucleusSummonSTNL.description` : Invoque un noyau de chair, une masse de chair difforme qui produit régulièrement de la viande difforme.

### `vpe.hydromancer.sentinel`

- `VPE_PurifyingTideSTNL.description` : Purifie la cible de ses maladies et infections en purgeant son corps des bactéries étrangères.\nCette capacité peut guérir les cultures atteintes de mildiou.
- `VPE_TorrentialRainSTNL.description` : Attire jusqu'à vous un orage lointain : la pluie provoque des inondations et éteint les incendies, tout en ralentissant les créatures qui ne sont pas sous un toit.\n\nLes créatures touchées par cette condition ne peuvent pas prendre feu.

### `vpe.neurophage.sentinel`

- `VPE_Neurophage_NeuralString_Controlled_STNL.description` : Ce psycho-sensible est sous l'influence d'un neurophage, dont il reçoit :\n\n- niveaux de compétence\n- tous les besoins sauf nourriture, sommeil et luciferium\n- traits\n- idéologie\n- faction\n\nLe coût en échauffement neuronal de ce neuro-drone augmente avec sa sensibilité psychique.
- `VPE_Neurophage_PsychicMimicry_STNL.label` : passif : moteur neuronal
- `VPE_Neurophage_NeuralString_STNL.description` : Prend le contrôle d'un autre psycho-sensible de niveau de lien psychique inférieur ou égal à celui du lanceur pour en faire un neuro-drone.\n\nLe neuro-contrôleur partage ceci avec ses drones :\n\n- niveaux de compétence\n- tous les besoins sauf nourriture, sommeil et luciferium\n- traits\n- idéologie\n- faction\n\nLes neuro-drones ont un coût d'entretien minimal en échauffement neuronal, qui augmente avec leur propre sensibilité psychique et ne peut pas descendre sous 50.\n\nCette capacité consomme un nombre de niveaux de neurophagie égal au niveau de lien psychique de la cible pour la convertir.\n\nÉvolution : relais psionique\nCondition d'évolution : le neuro-contrôleur atteint le niveau 20 de lien psychique\n\nPermet au neuro-contrôleur d'utiliser ses drones pour étendre la portée et la ligne de vue de ses pouvoirs psychiques à distance.\nLa portée supplémentaire accordée par ce passif dépend de la portée de base de la capacité. Les capacités au toucher ne sont pas concernées.
- `VPE_Neurophage_PsychicTakeover_STNL.label` : perturbation psionique
- `VPE_Neurophage_PsychicTakeover_STNL.description` : Libère une forte concentration de rayonnement psionique : les ennemis proches sont étourdis et subissent des dégâts accrus selon leur niveau de lien psychique.\n\nLes entités invisibles redeviennent visibles et ne peuvent plus se rendre invisibles pendant la durée de cette capacité.

### `vpe.oripathy.sentinel`

- `oripathySTNL.description` : Infection par une maladie chronique qui réduit les statistiques de la personne infectée mais augmente sa sensibilité psychique, jusqu'à la mort ou jusqu'à ce qu'un ori-inhibiteur remette à zéro la progression de l'infection. Le remède se trouve peut-être dans son pouvoir.
