# Constats du 07/12/2026 : « ancient » traduit « antique », termes écartés du glossaire

Source : `Audit-Dette.ps1`, points « Termes » (règle *ancient*, ajoutée à la demande de l'utilisateur après « mercenaires antiques ») et « Glossaire, terme écarté ». Rien n'est corrigé : ce document classe les cas pour décision.

## Ce que dit l'officiel

L'officiel traduit *ancient* par « ancien » environ 170 fois et par « antique » environ 20 fois. Les cas en « antique » sont des **noms d'objets ou de lieux** d'Odyssey et de Core :
- barrière de béton antique ;
- réverbère antique ;
- cheminée antique ;
- garnison antique ;
- carrière antique ;
- site de lancement antique ;
- raffinerie de chemfuel antique ;
- entrepôt antique (lieu) ;
- caisson d'hypersommeil antique ;
- capsule de largage antique ;
- Danger antique ;
- **mercenaires antiques** (site d'Odyssey *ancient mercenaries*).

Le reste (complexe ancien, ancien entrepôt pour le site, ancienne plateforme, structures anciennes, ancienne charge minière…) est en « ancien ».

Réglage de l'audit : ces noms officiels ne sont plus signalés, ni l'Antiquité (« judaïsme antique » : le « ï » échappait à la règle ; culture romaine ; gladius « à l'antique »). Le relevé passe de 55 à 45 pistes.

## A. Corriger : « ancien » (36 entrées)

| Mod | Nb | Nous | Proposé |
|---|---|---|---|
| VTE Variations (nom de style *Ancient Shelter*) | 7 | Abri antique | Abri ancien |
| Alpha Prefabs (`AP_Prefab_VaultBroadcast`) | 1 | … l'emplacement d'un abri antique. | … d'un abri ancien. |
| Go Explore (cités perdues, 3 lettres) | 3 | cette cité antique | cette cité ancienne |
| VGE 2 (`VGE_ActiveWarplatform`) | 1 | Une plateforme orbitale antique et autonome | Une ancienne plateforme orbitale autonome (officiel : « Ancienne plateforme ») |
| VBE (`VBE_Demoscener`) | 1 | … avec ces machines antiques | … avec ces vieilles machines |
| Ancient Mining Industry, Progression Arsenal (mini-tourelle à fusil) | 3 | mini-tourelle fusil antique ; d'après des plans antiques récupérés | mini-tourelle fusil ancienne ; d'après des plans anciens récupérés |
| Progression Scenarios (`Ferny_TribalVault`) | 1 | devant une chambre forte antique | devant une chambre forte ancienne |
| Psycasts² (`PS_AncientPsycasters`) | 1 | Un ordre antique de psycho-sensibles | Un ordre ancien de psycho-sensibles |
| Call for Intel | 1 | complexe antique | complexe ancien (officiel) |
| New Ritual Reward (*ancient shrine*) | 6 | autel antique | autel ancien (aucun nom officiel) |
| New Ritual Reward (*ancient warehouse*, *gravcore structure*) | 6 | structure antique (à cœur à graviton) | structure ancienne (à cœur à graviton) |
| Landing Zone | 3 | ruines antiques, structures antiques, Sites antiques | ruines anciennes, structures anciennes, Sites anciens |
| Outland Toxic Forest (bois pétrifié) | 1 | La base d'un arbre antique et colossal | La base d'un arbre ancien et colossal |

## B. Garder

- **Noms officiels** (non relevés désormais) : « barrière de béton antique », « réverbère antique » (VFE Props), « cheminée antique » (Landmark Icons), « mercenaires antiques » (Alpha Armoury ×2, New Ritual Reward ×2 : le site d'Odyssey ; voir C1).
- **Antiquité** : « judaïsme antique » (Alpha Memes), « Une culture antique » (culture romaine, VFE Classical), « courtes épées à l'antique » (gladius, Progression Arsenal).
- **Termes écartés : les 6 pistes sont des faux positifs**, à ajouter à `Dette_gardes.csv` :
  - « pion » (2 : `AM_Pawn`, `VFEPD_AM_Pawn`) : le pion d'échecs, pas un colon ;
  - « Tout en loisir », « Tout en temps libre » (Preset Work Schedules) : « tout » au sens de « entièrement », pas *anything* ;
  - « More Persona Traits, options générales / apparition… » (2) : nom du mod, « Persona » y reste.

## C. À décider

1. **« mercenaires antiques »** (4 entrées). Tu l'avais relevé comme erreur. C'est pourtant le nom officiel du site d'Odyssey (*ancient mercenaries* → « mercenaires antiques », `SitePartDef`), et nos textes désignent ce site. Proposition : garder, pour reprendre le nom que le joueur voit sur la carte. Si tu préfères « mercenaires anciens », il faudrait l'écrire au glossaire comme écart voulu ; l'officiel resterait « antiques » sur la carte.
2. **« Bibliothèque antique »** (8 entrées : nom des 4 scénarios Library de Progression Scenarios, `label` et `scenario.name`). Proposition : « Bibliothèque ancienne ». Il n'y a pas de nom officiel, et « antique » évoque ici l'Antiquité.
3. **« l'antique pouvoir du feu »** (Propaganda and Manifestos, brûler des livres). Le registre est littéraire et l'antéposition voulue. Proposition : garder.

## Suite

Après validation : correction dans `out\` (clés listées), puis `Fix-Typography.ps1`, `Audit-Dette.ps1 -Only`, ajout des cas B et C gardés à `Dette_gardes.csv`, `Sync-Translations.ps1 -Only` sur les mods touchés et commit dans `out\`.

## Fait le 07/12/2026 (classement validé par l'utilisateur, propositions C retenues)

- A corrigé dans `out\` : 45 textes de 13 mods (commit `accac772` de `out`), dont C2 « Bibliothèque ancienne » (8). C1 « mercenaires antiques » gardé (nom officiel du site d'Odyssey, non relevé par l'audit). C3 « l'antique pouvoir du feu » gardé.
- 7 entrées ajoutées à `Dette_gardes.csv` (6 termes écartés faux positifs, C3).
- `Fix-Typography.ps1` : rien à changer. `Sync-Translations.ps1 -Only` sur les 13 mods. Relevé complet : plus aucune piste « ancient » ni « terme écarté » hors cas gardés.
- Reste : contrôle en jeu (noms des scénarios Library, réglages de New Ritual Reward et Landing Zone).
