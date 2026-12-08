# Constats du 08/12/2026 : derniers points de l'audit

Source : `Audit-Dette.ps1`, les quatre derniers points du relevé (18 entrées, 9 mods) :

- Descriptions de recherche (11) ;
- Accord au genre du colon (4) ;
- « mécha » hors série Aoba (2) ;
- Scénarios (1).

Rien n'est corrigé : ce document classe les cas pour décision. Les propositions ont été vérifiées dans `Officiel.csv`, le `Glossaire.csv` et le code du jeu.

## A. Corriger

### 1. Descriptions de recherche (11 entrées, 5 mods)

Ces descriptions commencent par un infinitif. L'officiel utilise d'autres tournures :

- « Vous permet de construire… » ;
- « Vous apprend à fabriquer… » ;
- un impératif : « Fabriquez… », « Construisez… ».

Proposition : passer à « Vous permet de… », et à « Vous apprend à… » pour les connaissances de R3 (en anglais *Knowledge how to…*).

| Mod | Clé | Actuel | Proposé |
|---|---|---|---|
| Progression: Storage | `Ferny_WeaponCrates` | Construire des caisses dédiées… | Vous permet de construire des caisses dédiées au stockage et au rangement des armes. |
| Progression: Power | `Ferny_EmergencyLight` | Construire une lampe de secours… | Vous permet de construire une lampe de secours… (suite inchangée) |
| ProgressionLESS: Arsenal, variante « avec Toxin Warcasket » | `Ferny_HazardWarcaskets` | Construire des sarcophages de guerre de risque, de barrage et toxiques. | Vous permet de construire des sarcophages de guerre de risque, de barrage et toxiques. |
| Reclaim Reuse Recycle (×3) | `R3_*Harvesting` | Savoir prélever sur les cadavres les pièces de complexité primitive / simple / avancée. | Vous apprend à prélever sur les cadavres les pièces de complexité primitive / simple / avancée. |
| Reclaim Reuse Recycle (×3) | `R3_*Refurbishment` | Savoir stériliser et remettre en état les pièces récupérées de complexité… | Vous apprend à stériliser et à remettre en état les pièces récupérées de complexité… |
| Mechlink Reinforcement | `ReinforcementSublinkStandardHy` | Modifier des mécaliens de rechange pour fournir de la bande passante mécanoïde supplémentaire à vos méchanitors. | Vous permet de modifier des mécaliens de rechange pour fournir de la bande passante mécanoïde supplémentaire à vos méchanitors. |
| Mechlink Reinforcement | `ReinforcementSublinkHighHy` | Modifier des mécaliens de rechange pour fournir encore plus de bande passante mécanoïde supplémentaire… | Vous permet de modifier des mécaliens de rechange pour fournir encore plus de bande passante mécanoïde à vos méchanitors. (« plus… supplémentaire » fait double emploi) |

À corriger en même temps, dans la **base** de `Ferny_HazardWarcaskets` (ProgressionLESS: Arsenal sans Toxin Warcasket) :

- Valeur actuelle : « Vous permet de construire des sarcophages de guerre de danger, de barrage et toxines. »
- Cette entrée est marquée `ATTENTION` : l'anglais est devenu *Build hazard and barrage warcaskets.*, car le modèle toxique est passé dans la variante.
- Le glossaire dit « de risque » pour *hazard*.
- Proposé : « Vous permet de construire des sarcophages de guerre de risque et de barrage. », et retirer le `ATTENTION`.

### 2. « mécha » hors série Aoba (2 entrées, More Mechanoid Work Modes)

Le glossaire dit : *mechanoid / mech* → « mécanoïde » ; « méca » seulement si la place manque ; jamais « mécha » hors Aoba.

| Clé | Actuel | Proposé |
|---|---|---|
| `WVC_MechsWork.label` (bouton de la barre du bas, repère 14 car.) | travail des méchas | travail des mécas (18 car.) |
| `WVC_MechsWork.description` | Choisissez quel mécha fait quels types de travail, et dans quel ordre. | Choisissez quel mécanoïde fait quels types de travail, et dans quel ordre. |

Pour le libellé, « travail des mécanoïdes » (22 car.) est trop long pour un bouton. « méca » est donc l'usage prévu par le glossaire quand la place manque. Dans ce cas, le mod est ajouté à la colonne `mods` de la ligne *mechanoid / mech*, pour que l'audit ne relève pas « méca ».

Autre possibilité : l'officiel garde « mechs » pour son propre bouton (`Mechs.label`), ce qui donnerait « travail des mechs ». Je ne la retiens pas, car le glossaire a écarté « mech ».

## B. Garder

### 3. Accord au genre du colon (4 entrées) : faux positifs

Dans chaque cas, le participe s'accorde avec un nom, pas avec le colon :

- **Pawn Editor**, `PawnEditor.GearCopied` : « L'équipement de {PAWN_nameDef} a été copié » (accord avec *équipement*).
- **Biosculpting Plus**, `BiosculpterImmunityCycleComplete_Fix` et `_Success` : « Le système immunitaire de {PAWN_labelShort} a été renforcé » (accord avec *système*).
- **Vanilla Animals Nature**, `DA_TadpoleBite.letterText` : « {PAWN_nameDef} s'est fait mordre ». *Fait* suivi d'un infinitif reste invariable.

### 4. Scénarios (1 entrée) : la règle de l'audit est trop large

**VFE Insectoids 2**, `VFEI2_MercenarySquad` : le libellé est « Nouvelle escouade » (*New Squad*) et `scenario.name` est « Mercenaires » (*Mercenaries*).

L'audit suppose que le jeu copie `label` dans `scenario.name`. Le code 1.6 le fait **seulement si `scenario.name` est vide** (`ScenarioDef.PostLoad`, vérifié en décompilant). Ici, le mod donne lui-même un nom anglais différent : les deux traductions sont fidèles et la liste des scénarios affiche « Mercenaires », comme l'anglais.

Proposition :

- garder ce cas ;
- régler l'audit pour qu'il ne relève l'écart que si les deux textes anglais sont identiques ;
- corriger le commentaire de `implicit-rules.json` (« copie label ») en « copie label si `scenario.name` est vide ».

## Suite

Après validation :

1. corriger les 12 textes du A (11 relevés et la base de `Ferny_HazardWarcaskets`) ;
2. mettre à jour la ligne *mechanoid / mech* du glossaire ;
3. régler l'audit (scénarios) ;
4. ajouter les 4 faux positifs d'accord au genre à `Dette_gardes.csv` ;
5. lancer la typographie, puis l'audit ;
6. synchroniser les mods touchés qui sont dans `Families.json` ;
7. commiter dans `out`.

## Fait le 08/12/2026 (propositions validées par l'utilisateur)

- 14 textes corrigés dans `out\` : les 11 descriptions de recherche relevées, la base de `Ferny_HazardWarcaskets` (« de risque et de barrage », `ATTENTION` retiré) et les 2 textes de WVC Work Modes. Commit `5958a94f` dans `out`.
- Glossaire : ligne *mechs work (bouton)* → « travail des mécas » pour WVC - Work Modes.
- Audit : la règle des scénarios ne relève l'écart que si `label` et `scenario.name` ont le même anglais. Commentaires de `implicit-rules.json` corrigés (copie seulement si le champ est vide).
- Les 4 faux positifs d'accord au genre sont ajoutés à `Dette_gardes.csv`.
- Typographie, puis audit complet : aucun écart relevé. Les six mods sont synchronisés (`-Only`).
- Reste : contrôle en jeu du bouton, dans `Dette.md` §3.
