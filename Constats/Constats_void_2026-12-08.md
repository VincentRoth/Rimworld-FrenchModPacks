# Constats du 08/12/2026 : « void » traduit « vide »

Source : `Audit-Dette.ps1`, point « Termes ». Il relève 32 entrées « void traduit « vide » » (officiel Anomaly : « néant ») et 7 entrées « méca ». Rien n'est corrigé : ce document classe les cas pour décision.

L'officiel fait la distinction : le *void* d'Anomaly (entité, monolithe, culte, dimension grise) est le « néant » (monolithe du néant, embrasser le néant, orbe du néant…). Le vide de l'espace ou un vide affectif reste « vide ». Le relevé mélange les deux : sur 32 entrées, seules 11 relèvent du sens Anomaly.

## A. Corriger : sens Anomaly (11 entrées)

| Mod | Clé | Nous | Proposé |
|---|---|---|---|
| Better Distress Call, Void Universe | notes d'étude de l'obélisque dénaturé (`studyNotes.1.text`) | « un vide spatio-temporel… Le plan du vide… » | texte officiel d'Anomaly, repris tel quel (même anglais, vérifié dans `Data\Anomaly`) : « un point du néant spatio-temporel… Le néant est majoritairement constitué… » |
| Loading Progress | `PlacingVoidMonolith` | Placement du monolithe du vide | Placement du monolithe du néant (officiel) |
| Eternal Pawns | `FP_AnomalyChanceTooltip` | événement de contact avec le Vide | événement de contact avec le néant (comme « Le néant a touché » corrigé le 07/12) |
| VAE Aspirations | `VAspirE_BecomeInhuman.description` | dominé par les motifs psychiques du vide | … du néant (aspiration « devenir inhumain », sens Anomaly) |
| VPE Horaxian Sentinel | `VPE_Horaxian_Summon_Synergy_STNL` (libellé, nom) | synergie du vide | synergie du néant (voie Horaxienne, dieu du néant) |
| VWE | `VWE_VoidInscriptions` (état, trait d'arme : libellé, nom) | inscriptions du vide | inscriptions du néant (« glyphes non euclidiens qui murmurent », drain de stabilité mentale) |
| VWE | `VWE_VoidInscriptions.traitAdjectives.0` | vide | du néant (adjectif du nom d'arme unique ; « fusil vide » se lirait « sans munitions ») |

## B. Garder (21 entrées « vide » et 7 « méca »)

- **Vide de l'espace** : comète et pluie d'astéroïdes (VGE, ×4), vaisseau abandonné (VGE 2), port d'évacuation des eaux usées (Dubs Bad Hygiene), énergie du point zéro (« fluctuations quantiques du vide », DMS), « le vide entre les étoiles » (Astryl Psycasts ×2), « Le vide attendra » (Ship Holo AI), capacité de marcher dans le vide de l'espace (Void Universe, infusion occulte).
- **Vide au sens propre ou affectif** : « durci au vide » (trait d'arme scellé sous vide, Alpha Armoury), « laisse un vide plein de regrets » (Romance on the Rim), « le vide du néant » (histoire du cultivateur Archon, VRE Archon : le néant y est déjà).
- **Symboles de gènes** (fragments de noms de xénotypes) : « vide » pour la faim (Xenoforge, appétit du vide et métabolisme), pour l'espace (VGE 2, exosquelette scellé, sacs d'astrofuel) et pour la peau très noire (Alpha Genes). Le sens d'Anomaly n'y est pas.
- **« méca »** (7 entrées, Mechlink Reinforcement) : « neurofibre méca », terme validé au glossaire le 06/12/2026.

## Réglage de l'audit proposé

Pour que le contrôle ne relève plus que le sens Anomaly :
- ne pas signaler « vide » quand l'anglais parle de l'espace (*space, stars, vacuum, gravship, comet, asteroid, hull*) ;
- ne pas signaler les symboles de gènes (`symbolPack`) ;
- ne pas signaler un terme « méca » validé au glossaire pour ce mod (colonne `mods`).

Les cas restants (affectif, « durci au vide ») iraient dans `Dette_gardes.csv`.

## Suite

Après validation : corrections dans `out\`, réglage de l'audit, `Fix-Typography.ps1`, `Audit-Dette.ps1`, cas gardés dans `Dette_gardes.csv`, `Sync-Translations.ps1 -Only` sur les mods touchés, commit dans `out\`.

## Fait le 08/12/2026 (classement validé par l'utilisateur)

- **A** : 11 textes corrigés dans 7 mods. Commit `40aaae49` dans `out\`. Notes de l'obélisque dénaturé reprises de l'archive française d'Anomaly ; adjectif « du néant » pour l'arme unique de VWE (marque « Auto … à relire » retirée).
- **Audit** : `Audit-Dette.ps1` ne signale plus « vide » quand l'anglais parle de l'espace ni dans les symboles de gènes, ni « méca » dans un mod où le glossaire le valide (`$mecaOk`, lu dans `Glossaire.csv`). Relevé « Termes » : 39 → 6, puis 0 une fois les cas gardés.
- **B** restants : 6 lignes ajoutées à `Dette_gardes.csv` (faim, sous vide, vide affectif, « vide du néant » d'Archon, IA de vaisseau).
- Typographie relancée (aucun changement), `Sync-Translations.ps1 -Only` sur les 7 mods. Contrôle en jeu : `Dette.md` §3.
