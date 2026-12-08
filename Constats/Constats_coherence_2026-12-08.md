# Constats du 08/12/2026 : même libellé anglais traduit différemment entre mods

Source : `Audit-Dette.ps1`, points « Cohérence entre mods » (une majorité d'au moins deux mods, 13 groupes) et « Cohérence entre mods, sans majorité » (50 groupes). Libellés courts (`label`, `labelPlural`, `verb`, `gerund`…) au même anglais, même type de def et même champ. Rien n'est corrigé : ce document classe les cas pour décision. Termes vérifiés dans `Officiel.csv` et `Glossaire.csv`.

Le contrôle tient : peu de bruit, et une bonne part du bruit vient d'objets différents qui portent le même mot anglais (cas B). Une limite : la majorité n'a pas toujours raison. Pour « operating at », 7 mods écrivent « utilisation de » et un seul « utilise », la forme officielle des gérondifs (« brasse », « dépèce »). Le constat suit donc l'officiel, puis la série de référence (VE), avant le nombre.

## A. Corriger (≈ 70 entrées)

| Anglais | Nous (mods à corriger) | Proposé | Raison |
|---|---|---|---|
| damaged sun lamp | lampe solaire endommagée (VFE Props) | lampe horticole endommagée | officiel *sun lamp* |
| devilstrand crate | caisse de soie du diable (VFE Props) | caisse de diabétoffe | officiel *devilstrand* (tissu) |
| damaged ancient hydroponics | ancienne culture hydroponique endommagée (VFE Props ×3) | ancien bassin hydroponique endommagé | officiel *hydroponics basin* (le bâtiment) |
| nutrient pipe ; ancient nutrient pump ; ancient nutrient solution storage tank | tuyau nutritif ; ancienne pompe nutritive ; ancienne cuve de solution nutritive (Ancient Hydroponic Farm) | conduite de nutriments ; ancienne pompe à nutriments ; ancienne cuve de stockage de solution nutritive | alignés sur VFE Props |
| skip (`VFEPD_SkipBlack`, benne hors service) | navette légère (VFE Props, libellé et description) | benne | contresens : *skip* = benne, comme Deep Storage |
| make psychic soothe / animal pulser, insanity / shock lance | fabriquer pulseur d'apaisement psychique… (Recipes of the Rim ×4) | fabriquer un artefact d'impulsion calmante / d'impulsion animale / de folie psychique / de perturbation psychique | noms officiels des objets |
| make glitterworld medicine | fabriquer un médicament ultratech (DMS Expedition) | fabriquer un médicament avancé | officiel |
| make psylink neuroformer | fabriquer un neuro-entraîneur… (More Archotech Garbage) | fabriquer un neuro-formateur de lien psychique | officiel |
| pen marker(s) around, no pen markers around | (aucun) enclos à proximité (VME Memes ×3) | (aucun) marqueur(s) d'enclos à proximité | officiel *pen marker* ; Alpha Memes l'a déjà |
| operating at (`gerund`) | utilisation de (DMS ×2, Fortifications ×5, CeleTech MkIII, RimThunder Core : 9 entrées, 7 mods) | utilise | forme officielle des gérondifs |
| operate machine | utiliser une machine (Fortress Industrial) | utiliser la machine | 6 mods contre 1 |
| cargo container | conteneur de ressources (Fortifications) | conteneur de fret | 3 mods contre 1 ; la description dit déjà « conteneur de fret » |
| concrete flagstone | — | voir C4 | |
| swarm missile | missile à essaim (DMS Mobile Dragoon ×2) | missile en essaim | glossaire (06/12), DMS laissé hors lot alors |
| smg bullet | balle de SMG (CeleTech MkIII ×3) | balle de pistolet-mitrailleur | officiel *machine pistol*, VWE |
| fuel capacity | Capacité de carburant (VVE Secondary Weapons ×17) | Capacité en carburant | aligné sur VVE Upgrades |
| javelin rocket | roquette de javelot (VGE 2) | roquette javelot | aligné sur VGE |
| 37mm anti-tank gun ; 105mm howitzer | canon antichar 37 mm ; obusier 105 mm (libellés d'arme `verbs`, Fortifications ×4) | canon antichar de 37 mm ; obusier de 105 mm | même mod, libellé du bâtiment |
| tall shelf | haute étagère (Deep Storage) | étagère haute | aligné sur Neat Storage |
| safe | coffre blindé (Deep Storage) | coffre-fort | glossaire (Neat Storage) |
| mech iff scrambler | brouilleur d'IFF mech (Alpha Genes) | brouilleur d'IFF de mécanoïde | Alpha Mechs ; « mech » hors série Aoba |
| combat boost | boost de combat (Spacer Vehicles ×2) | bonus de combat | anglicisme |
| chemfuel appliances | appareils à chemfuel (Chemfuel Appliances) | appareils au chemfuel | aligné sur ProgressionLESS |
| ferment ambrandy must into ambrandy | fermenter du moût d'ambrandy en ambrandy (More Archotech Garbage) | faire fermenter le moût d'ambrandy en ambrandy | aligné sur VBE |
| combat supply drop | largage de combat (DMS) | largage de ravitaillement de combat | aligné sur USAC |
| slob (trait) | crasse (Dubs Bad Hygiene) | négligé | un trait se lit comme un qualificatif ; aligné sur VTE |
| basic furniture | tables (Progression Furniture, texte périmé) | mobilier de base | l'anglais a changé ; aligné sur VFE Core |
| lts anomaly (onglet de recherche, même clé dans deux mods) | LTS anomalie (LTS Industrialization) | LTS Anomaly | nom du DLC gardé en anglais ; une même clé ne doit avoir qu'un texte |

## B. Garder (≈ 50 entrées)

Objets différents sous le même mot anglais, ou forme voulue :
- *skip* (Deep Storage « benne », Cosmic Monoliths « téléportation ») ; *stack* (cheminée d'un véhicule / pile de reliques) ; *hunter* (fusil / chasseur VGE) ; *grill* (calandre de véhicule) ; *storage* (onglet « rangement » des véhicules) ; *lightning* (« Lightning », nom de véhicule, et « foudre », projectile) ; *rider* (pilote de moto / cycliste) ; *enforcer* (factions différentes : « exécuteur », « sbire ») ; *withering* (rituel « dépérissement », glossaire / maladie des dryades « flétrissement ») ; *dormant* (état « dormance » / stade « dormant ») ; *strict* (précepte de formalité « strictes », accordé / « nudité stricte ») ; *active* (stade au féminin) ; *right leg* (« patte droite » des mécanoïdes DMS) ; *tank trap* (glossaire : « hérisson tchèque » pour VVE, « piège à chars » pour Fortifications) ; *sniper* (mécanoïde DMS « Sniper », nom de modèle / soldat USAC « tireur d'élite ») ; *damaged sun lamp* d'Ancient Hydroponic Farm et *devilstrand crate* : déjà justes.
- *main turret* : « tourelle princ. » dans DMS (limite stricte de 17 caractères) ; VVE dépasse avec « Tourelle principale » : dépassement de quelques caractères accepté.

## C. À décider

1. **gearbox** : « boîte de transmission » (5 mods) / « boîte de vitesses » (DMS Motorized ×2). « Boîte de vitesses » est le terme courant pour un véhicule. Proposition : « boîte de vitesses » partout (5 mods à reprendre), sinon aligner DMS sur la majorité.
2. **stun baton** : « matraque paralysante » (VWE Non-Lethal) / « matraque étourdissante » (DMS). L'officiel dit *stun* = « étourdissement ». Proposition : « matraque étourdissante » dans les deux.
3. **cook simple / fine / lavish stew** : « cuire un ragoût… » (VCE Stews) / « cuisiner un ragoût… » (More Archotech Garbage). L'officiel dit « cuisiner un plat simple ». Proposition : « cuisiner » dans les deux (VCE Stews à reprendre, 3 libellés).
4. **concrete flagstone** : « pavage en béton » (2 mods) / « dalle de béton brute » (VFE Classical). L'officiel dit « pavement en granite ». Proposition : « pavement en béton » dans les trois.
5. **berserk** (capacité) : « fou furieux » (VPE, forme officielle de la capacité Royalty) / « folie furieuse » (VPE Ragnarok Sentinel, forme de l'état mental). Proposition : « fou furieux » pour la capacité.
6. **aloe vera plant** : « aloe vera » (culture, VCE More Plants) / « aloès dents de tigre » (plante décorative, VPE Succulents). Ce sont deux plantes, mais « dents de tigre » n'est pas dans l'anglais. Proposition : « plant d'aloe vera » pour la plante décorative.
7. **caution sign** : « panneau de signalisation » (Simple Signs, glossaire) / « panneau de prudence » (Hot Spring, panneau de piscine). Proposition : « panneau d'avertissement » pour Hot Spring (garder Simple Signs).
8. **space** (affordance de terrain) : « spatial » (Gravtech) / « espace » (DMS Expedition, terme officiel du terrain). Proposition : « espace » dans les deux.

## Suite

Après validation : corrections dans `out\` (clés listées), `Fix-Typography.ps1`, `Audit-Dette.ps1`, ajout des cas B et C gardés à `Dette_gardes.csv`, `Sync-Translations.ps1 -Only` sur les mods touchés, commit dans `out\`. Réglage possible de l'audit : ne pas présenter comme « majorité » une forme contraire à l'officiel (gérondifs).

## Fait le 08/12/2026 (classement validé par l'utilisateur, propositions C retenues sauf C1)

- **C1** : *gearbox* garde « boîte de transmission » (choix de l'utilisateur) ; DMS Motorized aligné dessus (3 entrées, la Mule comprise).
- **A et C2 à C8** appliqués comme proposé : environ 105 textes dans 42 mods. Commit `fbb31134` dans `out\`.
- Ajouts trouvés en reprenant les termes dans les mêmes mods :
  - `jobString` de la recette du neuro-formateur (More Archotech Garbage) ;
  - description de la benne (VFE Props) ;
  - projet de recherche « matraque étourdissante » et ses `rulesStrings` (Progression Arsenal, ProgressionLESS Arsenal) ;
  - descriptions de Deep Storage (« étagère haute ») ;
  - projet « coffre-fort » (Progression Storage) ;
  - réglage de Ogre Stack (noms officiels des artefacts) ;
  - « capacité en carburant » dans Tweaks Galore et Vehicles Expanded (SEX) ;
  - variantes « béton romain » et « béton pressé » du pavement.
- Contresens corrigé au passage : le niveau de patch *Safe* de Vehicle Framework (Progression Vehicles, ProgressionLESS Vehicles) était traduit « Coffre blindé » ; il devient « Sûr ».
- Oubli du constat : la lettre de VGE 2 « Moteur de vaisseau » (*Gravship engine*) devient « Moteur à graviton » (officiel). *Ship part* (navire viking / pièce de vaisseau) est gardé.
- Cas B et C gardés : 47 lignes ajoutées à `Dette_gardes.csv`. Les points « Cohérence entre mods » ne relèvent plus rien ; pas de régression sur Officiel, Glossaire ni « ancient ».
- Typographie relancée (aucun changement), `Sync-Translations.ps1 -Only` sur les 42 mods. Contrôle en jeu : `Dette.md` §3.
