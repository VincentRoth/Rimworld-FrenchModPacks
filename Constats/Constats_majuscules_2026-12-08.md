# Constats du 08/12/2026 : libellés en majuscule

Source : `Audit-Dette.ps1`, point « Majuscules des libellés » (46 entrées, 13 mods). Le relevé signale un `label` qui commence par une majuscule alors que le jeu l'ajoute lui-même à l'affichage (`LabelCap`, `Conventions.md` §2). Rien n'est corrigé : ce document classe les cas pour décision. Casse de l'officiel vérifiée dans `Officiel.csv` par type de def :
- `GameConditionDef` : 0 majuscule sur 38 ;
- `MainButtonDef` : 0 sur 15 ;
- `AbilityDef` : 1 sur 105 ;
- `HediffDef` : 4 sur 574 ;
- `ResearchProjectDef` : 5 sur 164, dont « mechtech avancée » en minuscule ;
- `ThoughtDef` : 66 sur 1 295 ;
- `StatDef` : 31 sur 245.

Le contrôle tient : peu de bruit. La majuscule vient presque toujours de l'anglais (« Toxic wasteland », « Originium infection »), recopiée dans la traduction.

## A. Passer en minuscule (29 entrées)

| Mod | Type | Nous | Proposé |
|---|---|---|---|
| VPE Oripathy Sentinel | `AbilityDef` (14) | Infection à l'originium, Invoquer un cristal d'originite, Phase, Tempête oripathique, Monde mort, Colosse d'originium… | infection à l'originium, invoquer un cristal d'originite, phase, tempête oripathique… |
| VPE Biohazard Sentinel | `GameConditionDef` (2), `HediffDef` (1) | Dépollution, Désert toxique, Immunité à l'environnement toxique | dépollution, désert toxique, immunité à l'environnement toxique |
| Progression Robotics 2 | `ResearchProjectDef` (2) | Mechtech apex, Mechtech avancée | mechtech apex, mechtech avancée (officiel *high mechtech* : « mechtech avancée ») |
| Progression Storage | `ResearchProjectDef` (2) | Carton, Caisses d'armes | carton, caisses d'armes |
| Progression Power | `ResearchProjectDef` (1) | Lampe de secours | lampe de secours |
| VFE Core (VEF) | `StatDef` (2) | Énergie maximale du bouclier, Taux de régénération du bouclier | énergie maximale du bouclier, taux de régénération du bouclier |
| LTS Industrialization | `StatDef` (1) | Résistance IEM | résistance IEM |
| VPE Framework Sentinel | `StatDef` (1) | Efficacité de l'armure portée | efficacité de l'armure portée |
| DMS | `ThoughtDef` (1) | A reçu le titre de {TITLE} | a reçu le titre de {TITLE} |
| Dryads (Redmattis) | `ThoughtDef` (1) | Connexion Gauranlen | connexion Gauranlen (Gauranlen garde sa majuscule, comme l'officiel) |
| Stuff List | `MainButtonDef` (1) | Matériaux | matériaux |

## B. Garder (6 entrées)

- **Saray** (DMS Ancient Corps, ×4 : objet, PawnKind et deux stades) : nom de modèle de mécanoïde, comme Krepost ou Okhotnik (décision du 21/11/2026, `Conventions.md` §2).
- **Onglets de recherche au nom du mod** (`ResearchTabDef`) : « Rails and Roads of the Rim », « Reclaim, Reuse, Recycle ». Ce sont des titres gardés en anglais.

## C. À décider

1. **Compagnies de Fortified** (`Fortified.CompanyDef`, 11 entrées, DMS Ancient Corps : « Équipe antipersonnel », « Équipe antichar », « Équipe mixte lourde »…). Tous les libellés anglais de ce type sont en majuscules de titre (« Heavy Mixed Team »), signe que le mod les affiche tels quels, comme les camouflages `FFF_CamoDef` du même framework. Proposition : garder la majuscule et ajouter le type à la liste de l'audit des types affichés tels quels (`$capsTypes`, et `Conventions.md` §2). À vérifier en jeu.

## Suite

Après validation : corrections dans `out\`, ajout de `Fortified.CompanyDef` à `$capsTypes` et à `Conventions.md`, `Audit-Dette.ps1`, cas B dans `Dette_gardes.csv`, `Sync-Translations.ps1 -Only` sur les mods touchés, commit dans `out\`.

## Fait le 08/12/2026 (classement validé par l'utilisateur)

- **A** : 29 libellés passés en minuscule dans 11 mods. Commit `db5040c3` dans `out\`. Stuff List (`mlie.stufflist`) n'est dans aucune famille du pack : sa traduction reste dans `out\`.
- **C** : `Fortified.CompanyDef` ajouté aux types affichés tels quels (`$capsTypes` de `Audit-Dette.ps1`, `Conventions.md` §2) ; majuscule gardée, à vérifier en jeu.
- **B** : 6 lignes ajoutées à `Dette_gardes.csv`. Le point « Majuscules des libellés » ne relève plus rien.
- Typographie relancée (aucun changement), `Sync-Translations.ps1 -Only` sur les 10 mods du pack. Contrôle en jeu : `Dette.md` §3.
