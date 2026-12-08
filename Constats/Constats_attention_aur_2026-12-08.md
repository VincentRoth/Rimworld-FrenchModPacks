# Constats du 08/12/2026 : Ancient Urban Ruins, textes périmés (lot 4)

Suite de [`Constats_attention_2026-12-08.md`](Constats_attention_2026-12-08.md), lot 4.

Mod : `xmb.ancienturbanruins.mo`. Ses 46 marques `ATTENTION` sont toutes des libellés d'objets dans `ThingDef/RangedIndustrial.xml`. Le mod n'a aucun `TODO`. Le constat général comptait 51 entrées : les autres ont été traitées avec le lot 2.

## Ce qui a changé

- **11 munitions** (`Bullet_*`) : le nouvel « anglais » est en chinois, par exemple « Hybird子弹 » ou « 5.56狂怒子弹 ». La traduction anglaise du mod a été remplie par erreur avec le texte chinois. Nos libellés (« balle hybride », « balle .338AP »…) restent justes : **on les garde** et on retire seulement leur marque.
- **35 armes** : les noms descriptifs deviennent des **désignations réelles**. Exemples :
  - *wave rifle* devient *ASVAL* ;
  - *custom carbine* devient *M4A1* ;
  - *Makarov pistol* devient *Makarov*.

## Proposition

### Noms d'armes

On garde la désignation telle quelle. C'est la règle du glossaire pour les noms de modèles (DMS, Fortifications, VWE).

On reprend la **graphie usuelle** seulement quand l'anglais la déforme :

| Anglais | Proposition |
|---|---|
| ASVAL | AS Val |
| AK101 | AK-101 |
| SR25 | SR-25 |
| MK17 | Mk 17 |
| MK18 338LM | Mk 18 .338 LM |
| ADAR215 | ADAR 2-15 |
| M4A1 Sopmod II | M4A1 SOPMOD II |
| DT MDR308 | DT MDR .308 |
| AK6.8 | AK 6.8 |
| SCAR6.8 | SCAR 6.8 |

« AK 6.8 » et « SCAR 6.8 » prennent une espace, comme « TKB 6.8 » et « RM 6.8 » dans le même mod.

**Autres cas :**
- *STM9 custom* → « STM9 personnalisé ». « Custom » est un mot anglais ordinaire, pas une désignation.
- *MPX lb* → « MPX LB ».
- Les autres désignations restent identiques : M7 Spear, M7 Spear CQB, MCX, MCX CQB, MCX M5A3, TKB 6.8, RM 6.8, M4A1, M4A1 CQB, M4A1/2U, VSS, R11, Hunter, M700, PKM, PKP, AVT, MPX, STM9, APS, Makarov, FN57, CP46.

### Libellés de tir (à décider)

Chaque arme a un libellé de tir, `verbs.Verb_Shoot.label`. Le jeu le copie du nom de l'arme dans le XML, avant que la traduction anglaise du mod ne remplace ce nom. En anglais, le tir garde donc l'**ancien** nom descriptif (*wave rifle*).

- **Option A (je la recommande).** Aligner les 35 libellés de tir sur les nouveaux noms, pour que la fiche d'info et le journal de combat donnent le même nom que l'objet. L'écart à l'anglais vient d'un oubli du mod.
- **Option B.** Garder les anciens noms traduits (« fusil Val »…), fidèles à l'anglais affiché.

Ces libellés ne sont pas marqués : leur anglais n'a pas changé. L'annexe suit l'option A.

### Le reste

- Les descriptions ne sont pas marquées et n'ont pas changé. Elles parlent encore de « fusil Spear » ou de « calibre 6.8 », ce qui reste juste.
- Les 46 marques sont retirées.

## Suite

Après validation :

1. appliquer l'annexe ;
2. lancer la typographie et l'audit `-Only` ;
3. synchroniser ce mod (`-Only`) ;
4. ajouter au glossaire une ligne « armes d'Ancient Urban Ruins : désignations réelles gardées » ;
5. commiter dans `out`.

## Fait le 08/12/2026 (option A validée par l'utilisateur)

- Les 35 noms d'armes et leurs 35 libellés de tir sont appliqués. Les 46 marques `ATTENTION` sont retirées, munitions comprises.
- La typographie n'a rien changé, et le mod est synchronisé (`-Only`).
- L'audit `-Only` relevait 27 cas, tous voulus : 24 libellés en majuscule et 3 termes du glossaire attendus sur les libellés de tir, dont l'anglais garde l'ancien nom. Ils sont ajoutés à `Dette_gardes.csv`, et l'audit ne relève plus rien.
- La ligne du glossaire (« wave rifle / low visibility / general machine gun », 23/11) est remplacée par la règle des désignations réelles.
- Commit `4fff31b7` dans `out`.
- À vérifier en jeu (par l'utilisateur) : les noms d'armes dans la fiche d'info et le journal de combat.

## Annexe : noms d'armes (ancien anglais → nouvel anglais : français actuel → proposé)

- `AM_Spear68C` : *6.8 spear short rifle* → *M7 Spear CQB* : « fusil court Spear 6.8 » → « M7 Spear CQB »
- `AM_Spear68A` : *6.8 spear rifle* → *M7 Spear* : « fusil Spear 6.8 » → « M7 Spear »
- `AM_M5A3LT` : *Heavy Barrel Assault Rifle* → *MCX M5A3* : « fusil d'assaut à canon lourd » → « MCX M5A3 »
- `AM_TKB68A` : *6.8 bullpup short rifle* → *TKB 6.8* : « fusil court bullpup 6.8 » → « TKB 6.8 »
- `AM_AK68A` : *6.8 short rifle* → *AK6.8* : « fusil court 6.8 » → « AK 6.8 »
- `AM_MK68A` : *6.8 combat rifle* → *SCAR6.8* : « fusil de combat 6.8 » → « SCAR 6.8 »
- `AM_RM68A` : *6.8 bullpup rifle* → *RM 6.8* : « fusil bullpup 6.8 » → « RM 6.8 »
- `AM_MCX` : *rattler assault rifle* → *MCX* : « fusil d'assaut Rattler » → « MCX »
- `AM_MCXC` : *rattler short rifle* → *MCX CQB* : « fusil court Rattler » → « MCX CQB »
- `AM_ADAR` : *civilian rifle* → *ADAR215* : « fusil civil » → « ADAR 2-15 »
- `AM_M4A` : *custom carbine* → *M4A1* : « carabine personnalisée » → « M4A1 »
- `AM_M4ASOP` : *custom military rifle* → *M4A1 Sopmod II* : « fusil militaire personnalisé » → « M4A1 SOPMOD II »
- `AM_M4C` : *short assault rifle* → *M4A1 CQB* : « fusil d'assaut court » → « M4A1 CQB »
- `AM_M42U` : *low visibility short rifle* → *M4A1/2U* : « fusil court discret » → « M4A1/2U »
- `AM_AK101A` : *military standard rifle* → *AK101* : « fusil militaire standard » → « AK-101 »
- `AM_ASVAL` : *wave rifle* → *ASVAL* : « fusil Val » → « AS Val »
- `AM_VSS` : *vintorez special rifle* → *VSS* : « fusil spécial Vintorez » → « VSS »
- `AM_DTMDR` : *urban assault rifle* → *DT MDR308* : « fusil d'assaut urbain » → « DT MDR .308 »
- `AM_MK17A` : *combat rifle* → *MK17* : « fusil de combat » → « Mk 17 »
- `AM_R11A` : *DMR* → *R11* : « DMR » → « R11 »
- `AM_SR25A` : *close combat DMR* → *SR25* : « DMR de combat rapproché » → « SR-25 »
- `AM_Hunter` : *Hunter's rifle* → *Hunter* : « fusil de chasse » → « Hunter »
- `AM_M700A` : *custom sniper rifle* → *M700* : « fusil de précision personnalisé » → « M700 »
- `AM_MK18M` : *Mjölnir sniper rifle* → *MK18 338LM* : « fusil de précision Mjölnir » → « Mk 18 .338 LM »
- `AM_PKM` : *general machine gun* → *PKM* : « mitrailleuse polyvalente » → « PKM »
- `AM_PKP` : *modified machine gun* → *PKP* : « mitrailleuse modifiée » → « PKP »
- `AM_AVT` : *old auto rifle* → *AVT* : « vieux fusil automatique » → « AVT »
- `AM_MPX` : *copperhead SMG* → *MPX* : « pistolet-mitrailleur Copperhead » → « MPX »
- `AM_MPXL` : *copperhead long SMG* → *MPX lb* : « pistolet-mitrailleur long Copperhead » → « MPX LB »
- `AM_STM` : *civilian carbine* → *STM9* : « carabine civile » → « STM9 »
- `AM_STMC` : *custom civilian carbine* → *STM9 custom* : « carabine civile personnalisée » → « STM9 personnalisé »
- `AM_APS` : *Stechkin pistol* → *APS* : « pistolet Stetchkine » → « APS »
- `AM_Makarov` : *Makarov pistol* → *Makarov* : « pistolet Makarov » → « Makarov »
- `AM_FNHG` : *armor piercing pistol* → *FN57* : « pistolet perforant » → « FN57 »
- `AM_CPHG` : *defense pistol* → *CP46* : « pistolet de défense » → « CP46 »
