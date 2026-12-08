# Constats du 08/12/2026 : VPE sentinel, textes périmés (lot 3)

Suite de [`Constats_attention_2026-12-08.md`](Constats_attention_2026-12-08.md), lot 3.

Mods : cinq voies psychiques de Sentinel pour Vanilla Psycasts Expanded, avec 69 marques `ATTENTION` en tout :

| Mod | Marques |
|---|---|
| `vpe.anima.sentinel` | 24 |
| `vpe.fleshshaper.sentinel` | 9 |
| `vpe.biohazard.sentinel` | 10 |
| `vpe.umbra.sentinel` | 7 |
| `vpe.luminis.sentinel` | 19 |

`vpe.fleshshaper.sentinel` a aussi 25 `TODO`. Ils ne font pas partie de ce lot.

## Ce qui a changé

Les capacités ont été **repensées**, pas seulement réécrites.

- **Anima.** Tout tourne maintenant autour de l'**herbe anima de la région**, plus de l'arbre anima lointain :
  - l'harmonisation et l'esprit anima deviennent des améliorations passives ;
  - le lien anima consomme 20 herbes mûres et en crée jusqu'à trois ;
  - les particules et les feux follets peuvent se lancer automatiquement.
  - L'effet de la récolte anima, *Second-Mind*, s'appelle maintenant *Anima awakening*.
- **Biohazard.** Trois capacités changent :
  - *Manifest Acidic Smog* devient *Toxic wasteland*, une tempête toxique de plusieurs jours ;
  - *Clear skies* devient *Pollution breakdown*, par un satellite en orbite ;
  - la pompe devient un prototype de 7x7.
  - L'obus tox est téléporté au lieu d'être volé, et la mutation transforme les poumons en filtres.
- **Luminis.** Tout repose maintenant sur des **mécanites photophages** :
  - *Apocalypsis* devient *Passive: Light focus* ;
  - *Furari* devient *Upgrade: Light surge* ;
  - *Aeterna* devient *Radiance*, qui renforce la balise radieuse et la lumière salvatrice ;
  - *Aeterna noctis* et *Eternal night* deviennent *Photophagic eclipse*.
- **Umbra.** *Umbral Crest* et *Umbral Wings* deviennent *Umbral form (light)* et *Umbral form (dark)*. Les descriptions passent du « vous » à « les créatures touchées ».
- **Fleshshaper.** Les descriptions sont reformulées : biomasse souterraine, archites, bêtes de chair qui sortent du nid, arbre-héraut qui consomme les morts.

## Termes proposés

Ils sont vérifiés dans l'officiel et dans nos traductions.

**Nouveaux libellés :**

| Anglais | Proposition | Remarque |
|---|---|---|
| *Anima awakening* | éveil anima | |
| *Toxic wasteland* | désolation toxique | |
| *Pollution breakdown* | décomposition de la pollution | |
| *Proto-pollution pump* | proto-pompe à pollution | déjà le nom du bâtiment (`PollutionPumpSTNL`) |
| *Umbral form (light)* | forme d'ombre (lumière) | |
| *Umbral form (dark)* | forme d'ombre (obscurité) | |
| *Passive: Light focus* | passif : concentration lumineuse | forme « passif : … » déjà employée dans VPE |
| *Upgrade: Light surge* | amélioration : afflux de lumière | |
| *Radiance* | rayonnement | |
| *Photophagic eclipse* | éclipse photophage | |

**Termes repris de l'officiel ou de nos traductions :**

- **Psychisme :**
  - lancement automatique (VFE) ;
  - méditation naturelle (officiel `Natural`) ;
  - « Amélioration passive : débloquer cette capacité applique automatiquement ses effets. » (phrase déjà employée dans VPE).
- **Chair (Anomaly) :**
  - bête de chair ;
  - cœur de masse de chair ;
  - cracheur de masse de chair ;
  - viande difforme ;
  - arbre-héraut.
- **Toxines :**
  - accumulation toxique ;
  - résistance à l'environnement toxique ;
  - obus tox.
- **Lumière :**
  - trou d'épingle solaire ;
  - facteur d'apprentissage global ;
  - vitesse de recherche ;
  - coma de régénération ;
  - balise radieuse ;
  - lumière salvatrice ;
  - porte de téléportation (*skipgate*).
- **Genre de « mécanites » : féminin**, comme dans l'officiel (« mécanites fibreuses »). « Nanites » est aussi au féminin.
- **Noms portemanteaux :** *Animattunement*, *Animind*, *Animalink* et *Animalink neuroformer* ont remplacé *Anima Attunement*, *Anima Mind*, etc. Je garde « harmonisation anima », « esprit anima », « lien anima » et « neuro-formateur de lien anima », qui restent clairs.

## Proposition

- **61 textes** sont retraduits sur l'anglais actuel ; la liste complète est en annexe.
- **8 libellés ne changent pas** : seule la forme de leur anglais a changé (les portemanteaux ci-dessus). On retire seulement leur marque.
- **`VPE_EternalNightSTNL` existe dans deux fichiers** de `vpe.luminis.sentinel` : `GameConditionDef` (texte long) et `WeatherDef` (texte court). L'application se fait par dossier de type de def, pas seulement par clé.
- Les 69 marques sont retirées.

## Hors lot (signalé)

Ces textes ne sont pas marqués : leur anglais n'a pas changé. Ils pourraient sembler désuets après le remaniement, mais je n'y touche pas.

- Les clés Keyed de réglages de `vpe.luminis.sentinel` citent encore « Apocalypsis/furari/ultima/aeterna luminis ».
- La capacité ultime garde le nom *Apocalypsis luminis* (`VPE_UltimaLuminisSTNL.label`).

## Suite

Après validation :

1. appliquer l'annexe ;
2. lancer la typographie et l'audit `-Only` ;
3. synchroniser ces 5 mods (`-Only`) ;
4. commiter dans `out`.

## Fait le 08/12/2026 (propositions validées par l'utilisateur)

- Les 61 textes de l'annexe sont appliqués, chacun dans le dossier de son type de def. Les 69 marques `ATTENTION` sont retirées.
- La typographie a posé les espaces insécables dans 30 textes. L'audit `-Only` ne relève rien. Les 5 mods sont synchronisés (`-Only`).
- Commit `9c4705da` dans `out`.
- À vérifier en jeu (par l'utilisateur) : les nouveaux noms dans l'arbre des voies Anima, Biohazard et Luminis, et l'éclipse photophage (condition et météo).

## Annexe : textes proposés

Format : `dossier de type de def` / `clé` : texte proposé. Les paires `description` / `tooltip` de voie ont le même texte.


### `vpe.anima.sentinel`

- VEF.Abilities.AbilityDef / `VPE_AnimattuneSTNL.description` : Amélioration passive : débloquer cette capacité applique automatiquement ses effets.\n\nToutes les heures, l'herbe anima proche du lanceur pousse de 10 % de sa sensibilité psychique.\n\nDébloque le type de méditation naturelle si l'animancien ne l'a pas, ce qui lui permet de méditer devant l'arbre anima pour faire pousser de l'herbe.
- VEF.Abilities.AbilityDef / `VPE_AnimameditateSTNL.description` : Permet au lanceur d'entrer en résonance avec l'énergie anima ambiante pour régénérer sa concentration psychique manquante.\n\nL'expérience psychique gagnée par cette capacité augmente avec la quantité d'herbe anima dans la région, jusqu'à 100 % à partir de 20 herbes anima.
- VEF.Abilities.AbilityDef / `VPE_SummonmoteSTNL.description` : Matérialise psychiquement une particule d'énergie anima, que tout psycho-sensible peut convertir en 25 % de concentration psychique.\n\nActiver le lancement automatique produit des particules dès que l'animancien peut en payer le coût.
- VEF.Abilities.AbilityDef / `VPE_AnimaMindSTNL.description` : Amélioration passive : débloquer cette capacité applique automatiquement ses effets.\n\nPermet une résonance passive avec l'herbe anima de la région. Plus il y a d'herbe anima près du lanceur, plus sa sensibilité psychique augmente fortement.
- VEF.Abilities.AbilityDef / `VPE_SummonWispSTNL.description` : Matérialise psychiquement un feu follet d'énergie anima, que tout psycho-sensible peut convertir en 100 % de concentration psychique.\n\nActiver le lancement automatique produit des feux follets dès que l'animancien peut en payer le coût.
- VEF.Abilities.AbilityDef / `VPE_SummonpsylinkSTNL.description` : Matérialise psychiquement un lien anima en consommant au moins 20 herbes anima mûres de la région. Un lien anima permet à une autre personne de développer des pouvoirs psychiques, et fait monter de niveau le psycho-sensible qui l'utilise.\n\nLe nombre de liens anima créés augmente avec la sensibilité psychique du lanceur, jusqu'à trois par utilisation.
- VEF.Abilities.AbilityDef / `VPE_AnimaReapSTNL.description` : Absorbe de force l'essence de la créature ciblée, qui meurt sur le coup ; le lanceur est renforcé par cette nouvelle source d'énergie. Fait aussi pousser 5 herbes anima autour d'un arbre anima de la région pris au hasard.
- HediffDef / `AnimaAttunedSTNL.description` : Toutes les heures, cet animancien fait mûrir l'herbe anima immature de la région de 10 % de sa sensibilité psychique actuelle.
- HediffDef / `AnimaMindSTNL.description` : L'esprit de cette créature est accordé au flux ambiant d'énergie anima : l'herbe anima de la région augmente fortement sa sensibilité psychique.
- HediffDef / `AnimareaperSTNL.label` : éveil anima
- HediffDef / `AnimareaperSTNL.labelNoun` : éveil anima
- HediffDef / `AnimareaperSTNL.description` : Cet animancien a absorbé l'énergie d'une créature et s'en sert pour se renforcer.
- ThingDef / `AnimaMoteSTNL.description` : Le produit d'un psycho-sensible qui matérialise son énergie psychique en particule d'énergie anima ; sert à restaurer la concentration psychique.
- ThingDef / `AnimaWispSTNL.description` : Le produit d'un psycho-sensible qui matérialise son énergie psychique en feu follet d'énergie anima ; sert à restaurer la concentration psychique.
- VanillaPsycastsExpanded.PsycasterPathDef / `VPE_AnimaSTNL.description` : Les animanciens puisent leur pouvoir dans l'énergie anima ambiante du monde. Ils peuvent produire des particules et des feux follets d'énergie psychique pour mettre de la concentration psychique en réserve. Ils peuvent aussi produire leur propre forme de lien psychique, pour créer de nouveaux psycho-sensibles ou renforcer ceux qui existent.
- VanillaPsycastsExpanded.PsycasterPathDef / `VPE_AnimaSTNL.tooltip` : Les animanciens puisent leur pouvoir dans l'énergie anima ambiante du monde. Ils peuvent produire des particules et des feux follets d'énergie psychique pour mettre de la concentration psychique en réserve. Ils peuvent aussi produire leur propre forme de lien psychique, pour créer de nouveaux psycho-sensibles ou renforcer ceux qui existent.

### `vpe.fleshshaper.sentinel`

- VEF.Abilities.AbilityDef / `VPE_FleshwallSTNL.description` : Façonne la biomasse souterraine en un mur de chair difforme.
- VEF.Abilities.AbilityDef / `VPE_FleshbulbSTNL.description` : Façonne la biomasse en un bulbe bioluminescent de chair difforme.
- VEF.Abilities.AbilityDef / `VPE_FleshmancerregenSTNL.description` : Injecte à la cible des archites tisse-chair, qui soignent lentement les créatures touchées.
- VEF.Abilities.AbilityDef / `FleshmassHiveSMNSTNL.description` : Accumule de la biomasse et la tord en un nid de masse de chair. Avec le temps, des bêtes de chair en sortent pour le défendre.
- VEF.Abilities.AbilityDef / `VPE_FleshmassregenspawnSTNL.description` : Rassemble de la biomasse et la façonne en cœur de masse de chair miniature, qu'on peut consommer pour une régénération accrue pendant une journée.
- VEF.Abilities.AbilityDef / `FleshmassSpitterSTNL.description` : Accumule de la biomasse et la tisse en cracheur de masse de chair, qui crache régulièrement de l'acide sur les ennemis proches.
- VEF.Abilities.AbilityDef / `VPE_SustenanceTNL.description` : Façonne directement dans la cible un nœud de viande de masse de chair qui se nourrit d'énergie psychique ; ce nœud comble le besoin de manger de la cible.
- VEF.Abilities.AbilityDef / `VPE_HarbingertreespawnSTNL.description` : Provoque psychiquement la pousse d'un arbre-héraut, qui consomme la chair des morts pour produire de la viande difforme.
- VEF.Abilities.AbilityDef / `FleshmassMeatNodeSTNL.description` : Provoque à l'endroit ciblé la pousse d'une excroissance tumorale, qui produit des morceaux de viande difforme avec le temps.

### `vpe.biohazard.sentinel`

- VEF.Abilities.AbilityDef / `VPE_ToxglandsSTNL.description` : Fait muter la cible pour lui donner la capacité de cracher du gaz tox. La cible garde sa résistance à l'environnement toxique.
- VEF.Abilities.AbilityDef / `VPE_AcidSmogSTNL.label` : désolation toxique
- VEF.Abilities.AbilityDef / `VPE_AcidSmogSTNL.description` : Provoque une tempête toxique dans la région : en quelques jours, elle pollue entièrement les zones sans toit, et les créatures exposées subissent une accumulation toxique.
- VEF.Abilities.AbilityDef / `VPE_ToxShellSTNL.description` : Téléporte un obus tox directement sur la zone ciblée pour la remplir vite de gaz toxique.
- VEF.Abilities.AbilityDef / `VPE_DeadreactorSTNL.description` : Téléporte sur la zone ciblée un réacteur nucléaire qui fuit, pris dans une ruine lointaine ; il pollue vite les environs et provoque une pluie toxique dans la région.
- VEF.Abilities.AbilityDef / `VPE_ToxImmuneSTNL.description` : Fait muter les poumons de la cible en filtres à toxines organiques, ce qui l'immunise contre les toxines de l'environnement mais réduit l'efficacité de sa respiration.
- VEF.Abilities.AbilityDef / `VPE_PollutionPumpSTNL.label` : proto-pompe à pollution
- VEF.Abilities.AbilityDef / `VPE_PollutionPumpSTNL.description` : Téléporte un prototype de pompe à pollution sur la zone ciblée.\n\nCette pompe décompose la pollution et utilise une partie des matériaux récoltés pour s'alimenter.\n\nCe modèle est assez grand : il faut une zone de 7x7 pour le poser.
- VEF.Abilities.AbilityDef / `VPE_ClearweatherSTNL.label` : décomposition de la pollution
- VEF.Abilities.AbilityDef / `VPE_ClearweatherSTNL.description` : Fait neutraliser par un satellite en orbite les particules de pollution de la région en quelques jours ; les zones polluées doivent être à ciel ouvert.

### `vpe.umbra.sentinel`

- VEF.Abilities.AbilityDef / `VPE_ConcealSkipSTNL.description` : Le lanceur se transforme en ombre et surgit à l'endroit ciblé ; les alliés proches sont enveloppés d'obscurité quand il se reforme, ce qui les rend invisibles.
- HediffDef / `VPE_HuntingMarkSTNL.description` : Une marque psychique affaiblit cette créature ; les créatures touchées doivent rester dans la lumière pour atténuer son effet.
- HediffDef / `VPE_ShadowFangSTNL.description` : Cette personne est mordue par des crocs d'énergie psychique : les créatures touchées doivent gagner la source de lumière la plus proche ou mourir en essayant.
- HediffDef / `VPE_UmbralFormDaySTNL.label` : forme d'ombre (lumière)
- HediffDef / `VPE_UmbralFormDaySTNL.labelNoun` : forme d'ombre (lumière)
- HediffDef / `VPE_UmbralFormNightSTNL.label` : forme d'ombre (obscurité)
- HediffDef / `VPE_UmbralFormNightSTNL.labelNoun` : forme d'ombre (obscurité)

### `vpe.luminis.sentinel`

- VEF.Abilities.AbilityDef / `VPE_FlashSkipSTNL.description` : Déconstruit le lanceur, qui réapparaît à l'endroit ciblé dans un vif éclair de lumière ; les créatures proches du point d'arrivée sont étourdies un court moment.
- VEF.Abilities.AbilityDef / `VPE_SavingLightSTNL.description` : Soigne les plaies du blessé en les scellant avec des mécanites photophages, qui empêchent la plaie de saigner.
- VEF.Abilities.AbilityDef / `VPE_SolarFlareSTNL.description` : Libère une petite colonie de mécanites photophages dans la région ; en consommant la lumière ambiante, ces mécanites émettent un rayonnement qui brouille l'électronique proche.
- VEF.Abilities.AbilityDef / `VPE_SolarRiftSTNL.description` : Crée dans l'espace une porte de téléportation à grande échelle reliée directement au soleil ; la faille laisse passer la lumière du soleil, qui atteint la planète même la nuit.
- VEF.Abilities.AbilityDef / `VPE_EnlightenSTNL.description` : Donne psychiquement à la cible de meilleures capacités d'apprentissage, une conscience et une sensibilité psychique accrues pendant une journée.
- VEF.Abilities.AbilityDef / `VPE_ApocalypsisLuminisSTNL.label` : passif : concentration lumineuse
- VEF.Abilities.AbilityDef / `VPE_ApocalypsisLuminisSTNL.description` : Amélioration passive : débloquer cette capacité applique automatiquement ses effets.\n\nPermet au lanceur de tirer de la concentration psychique de la lumière ambiante ; l'efficacité dépend de son exposition à la lumière.
- VEF.Abilities.AbilityDef / `VPE_FurariLuminisSTNL.label` : amélioration : afflux de lumière
- VEF.Abilities.AbilityDef / `VPE_FurariLuminisSTNL.description` : Amélioration de la concentration lumineuse : elle augmente maintenant :\n- la conscience ;\n- le facteur d'apprentissage global ;\n- la vitesse de recherche.\n\nL'effet de ce passif augmente avec le niveau de lumière à la position du lanceur.\n\nDe plus, chaque attaque inflige à sa cible un coup supplémentaire de 10 points de dégâts, dont le type dépend de l'attaque.
- VEF.Abilities.AbilityDef / `VPE_SunBeamSTNL.description` : Libère une forte concentration de mécanites photophages au-dessus de la zone ciblée ; ces mécanites se repaissent de la lumière disponible et libèrent l'énergie stockée pour brûler la zone.
- VEF.Abilities.AbilityDef / `VPE_UltimaLuminisSTNL.description` : Libère une forte concentration de mécanites photophages au-dessus de la zone ciblée ; ces mécanites se repaissent de la lumière disponible et libèrent l'énergie stockée pour vitrifier la zone. Elles se dérèglent ensuite et se reproduisent pour se répandre sur toute la planète jusqu'à épuisement de leur énergie : la nuit règne partout jusqu'à leur disparition.\n\nTout ce qui se trouve dans le rayon intérieur de cette capacité est anéanti ; dans le rayon extérieur, les dégâts sont lourds.\n\nL'éclipse photophage qui suit empêche la lumière du soleil d'atteindre la planète. Les trous d'épingle solaires actifs sont consommés par ces mécanites et se dissipent, et certaines capacités qui reposent sur la lumière sont indisponibles.
- VEF.Abilities.AbilityDef / `VPE_AeternaLuminisSTNL.label` : rayonnement
- VEF.Abilities.AbilityDef / `VPE_AeternaLuminisSTNL.description` : Renforcement de capacité : quand elle est active, la balise radieuse émet une lumière maximale autour du lanceur et accorde aussi les effets d'afflux de lumière aux alliés proches. Ils perdent l'afflux de lumière quand la balise radieuse prend fin.\n\nRenforcement de capacité : lumière salvatrice soigne maintenant les membres manquants si toutes les plaies de la cible ont été soignées. La cible tombe alors dans un court coma de régénération, d'autant plus court qu'il y a de lumière à sa position.
- GameConditionDef / `VPE_EternalNightSTNL.label` : éclipse photophage
- GameConditionDef / `VPE_EternalNightSTNL.description` : Une multitude de mécanites photophages microscopiques masquent le soleil et empêchent toute lumière naturelle d'atteindre la planète.\n\nDe plus, ces mécanites traquent toute lumière du soleil qu'elles trouvent et la consomment jusqu'à la dernière. Les trous d'épingle solaires sont donc indisponibles tant que cette condition dure.
- WeatherDef / `VPE_EternalNightSTNL.label` : éclipse photophage
- WeatherDef / `VPE_EternalNightSTNL.description` : Des mécanites photophages empêchent la lumière du soleil d'atteindre la planète.
- VanillaPsycastsExpanded.PsycasterPathDef / `VPE_LuminisSTNL.description` : Les psycho-sensibles luminis manipulent des nanites photophages pour transformer le monde qui les entoure. Ces nanites sont d'ordinaire maniées en faible densité, ce qui écarte presque tout risque quand on les nourrit de lumière ambiante ; si leur population atteignait un seuil critique, elles plongeraient le monde dans l'obscurité.
- VanillaPsycastsExpanded.PsycasterPathDef / `VPE_LuminisSTNL.tooltip` : Les psycho-sensibles luminis manipulent des nanites photophages pour transformer le monde qui les entoure. Ces nanites sont d'ordinaire maniées en faible densité, ce qui écarte presque tout risque quand on les nourrit de lumière ambiante ; si leur population atteignait un seuil critique, elles plongeraient le monde dans l'obscurité.
