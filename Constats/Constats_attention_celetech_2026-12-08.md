# Constats du 08/12/2026 : CeleTech Arsenal Expanded, textes périmés (lot 3)

Suite de [`Constats_attention_2026-12-08.md`](Constats_attention_2026-12-08.md), lot 3.

Mod : `senselessfearful.celetech.arsenal.expanded`. Il compte 153 entrées, dont 76 encore marquées `ATTENTION` ; les 6 autres marques ont été retirées au lot 2.

## Ce qui a changé

Les defs du mod sont écrites en russe. Notre français avait été fait sur ce russe, avant que l'outil ne lise l'anglais de `English\DefInjected`.

J'ai relu tout l'anglais actuel, Keyed compris (45 textes non marqués, déjà traduits sur l'anglais). Le français est **fidèle pour la grande majorité**. Il y a quatre sortes d'écarts.

## A. Corriger

### 1. Descriptions de gènes plus longues que l'anglais (3)

Le russe décrivait aussi les effets du gène ; l'anglais n'en garde que la première phrase, et le jeu affiche les effets à part. Je propose de retirer la phrase en trop :

- `CMC_Gene_SynthSkin` : retirer « Elle augmente la résistance aux infections et aux toxines et offre une légère protection. Toutefois, les fibres synthétiques ralentissent un peu les mouvements. »
- `CMC_Gene_OverloadResync` : retirer « En contrepartie, la sensibilité psychique diminue à cause du bruit constant des implants. »
- `CMC_Gene_NeuralSync` : retirer « Elle assure une grande précision et de la dextérité au combat, mais la charge constante sur le système nerveux rend l'esprit plus fragile. »

### 2. Libellés qui ne suivent pas l'anglais

| Clé | Anglais | Actuel | Proposé |
|---|---|---|---|
| `CMC_ArmSynergyII.label` (recherche) | advanced arm synchronization | synchronisation du bras II | synchronisation avancée du bras (31 car., repère 26) |
| `CMC_ImplantUpgradeBase.label` (recherche) | implant upgrade protocols | modernisation d'implants | protocoles d'amélioration d'implants |
| `CMC_UpgradeArmour.label` (recherche) | reinforced subdermal armour | armure sous-cutanée améliorée | armure sous-cutanée renforcée (l'état de santé, *upgraded*, reste « améliorée ») |
| `CMC_NetworkGhost` (trait) | network ghost | âme du réseau | spectre du réseau (« fantôme » est déjà pris par *system phantom*) |
| `CMC_OverclockedMind` (trait) | overclocked mind | esprit surchargé | esprit surcadencé (« surcharge » est le mécanisme du mod, *overload* ; *overclock* = « surcadencer » comme dans DMS) |
| `CMC_ExterminatusProtocol.label` | Exterminatus Protocol | protocole « Exterminatus » | protocole Exterminatus (sans guillemets, comme la « plateforme Exterminatus » et l'anglais) |

### 3. Descriptions à ajuster au nouvel anglais

- `CMC_TechnoMedic` : *They heal systems, not just bodies* → « {PAWN_nameDef} ne soigne pas seulement les corps, mais aussi les systèmes. » (actuel : « ne soigne pas le corps, mais le système »).
- `CMC_MasterOfOverload` : *Handles implants and equipment* → « manie implants et équipements » (actuel : « armes et appareils »).
- `CMC_ExterminatusPlatform.description` : *precision strike* → « frappe de précision » (actuel : « frappe ponctuelle »).
- `CMC_StormPrediction.description` : *Early anomaly detection* → « détection précoce des anomalies » (actuel : « des anomalies énergétiques »).

### 4. *upgrade* traduit de deux façons

Le mod emploie à la fois « moderniser / modernisation / modernisé » (14 fois) et « améliorer / amélioration / amélioré » (23 fois). Les libellés des recettes disent « améliorer », leurs descriptions « moderniser ».

Le glossaire a validé *upgrade* → « amélioration » (VVE, Sling). Je propose **« amélioration » partout** dans ce mod. Exemples :

- « Modernise l'armure sous-cutanée CeleTech installée. » → « Améliore l'armure sous-cutanée CeleTech installée. »
- « Version modernisée de l'armure sous-cutanée… » → « Version améliorée de l'armure sous-cutanée… »

## B. Garder

- Tous les autres textes marqués, notamment :
  - les traits (cyber-ingénieur, calcul froid, vampire énergétique, gardien de drones, fantôme du système…) ;
  - les recettes « (simplifié) » pour *streamlined* ;
  - le catalyseur xénobiologique ;
  - la surcharge et ses stades ;
  - le xénotype.
- `CMC_VoidNavigator` « navigateur spatial » : ici, *void* désigne l'espace (les étoiles), comme dans la règle « void » du 08/12.

## Suite

Après validation :

1. appliquer les corrections A1 à A4 et retirer les 76 marques ;
2. ajouter au glossaire *overclock* → « surcadencer » (DMS, CeleTech) ;
3. lancer la typographie et l'audit `-Only` ;
4. synchroniser ce mod (`-Only`) ;
5. commiter dans `out`.

## Fait le 08/12/2026 (propositions validées par l'utilisateur)

- Corrections A1 à A4 appliquées :
  - 3 gènes raccourcis ;
  - 6 libellés et 4 descriptions ajustés ;
  - plus aucune trace de « moderniser » : « amélioration » partout, avec l'élision « permet d'améliorer ».
- 78 marques `ATTENTION` retirées. Il y en avait 2 de plus que les 76 comptées : le relevé du lot 2 en avait attribué 6 à ce mod, alors qu'il n'en avait retiré que 4.
- Glossaire : *overclock / overclocked* → « surcadencer / surcadencé » (DMS Upgrades, CeleTech Arsenal Expanded).
- Typographie, audit `-Only` (aucun écart) et synchronisation `-Only` faits. Commit `a0341598` dans `out`.
