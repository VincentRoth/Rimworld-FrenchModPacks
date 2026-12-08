# Constats du 08/12/2026 : Wall-mounted function furniture, textes périmés (lot 3)

Suite de [`Constats_attention_2026-12-08.md`](Constats_attention_2026-12-08.md), lot 3.

Mod : `wallmounted.functionfurniture`. Il a 7 marques `ATTENTION`, toutes sur des descriptions de `ThingDef`, et aucun `TODO`.

## Ce qui a changé

L'anglais a été réécrit plus précisément. Trois descriptions donnent des règles nouvelles :

- **Arroseur mural** : sa zone est maintenant chiffrée. C'est un rectangle de 7 cases de large sur 4 de profondeur, qui part du mur et compte sa propre case. Il suit le même programme d'arrosage qu'un arroseur ordinaire.
- **Moniteur de signes vitaux mural** : il doit être placé juste à côté du lit médicalisé.
- **Enceinte de télévision murale** : elle augmente la capacité récréative des télévisions proches. La limite de deux enceintes reliées est commune avec les enceintes standard.

Les quatre autres textes changent seulement de tournure : marqueur d'enclos, rideaux, haut-parleur et tableau noir. Le tableau noir précise que la limite de trois par bureau est commune aux deux modèles.

## Termes (officiel)

- lit médicalisé ;
- qualité des soins médicaux ;
- vitesse de réponse immunitaire ;
- capacité récréative (*recreation power*) ;
- tableau noir, bureau (*school desk*) ;
- marqueur d'enclos, rideaux, haut-parleur.

Notre traduction actuelle disait « vitesse d'immunisation ». Je la remplace par le terme officiel.

## Proposition

- Les 7 textes sont retraduits sur l'anglais actuel (annexe).
- Les 7 marques sont retirées.

## Suite

Après validation :

1. appliquer l'annexe ;
2. lancer la typographie et l'audit `-Only` ;
3. synchroniser ce mod (`-Only`) ;
4. commiter dans `out`.

## Fait le 08/12/2026 (propositions validées par l'utilisateur)

- Les 7 textes de l'annexe sont appliqués et les 7 marques `ATTENTION` retirées.
- La typographie a corrigé 1 texte. L'audit `-Only` ne relève rien. Le mod est synchronisé (`-Only`).
- Commit `416b9cfb` dans `out`.
- Le lot 3 est terminé. Restent les lots 4 (Ancient Urban Ruins) et 5.

## Annexe : textes proposés

- `WMFF_WallMountedPenMarker.description` : Un panneau mural qui désigne un enclos à animaux. Il doit être tourné vers une zone fermée par des clôtures, des barricades, des murs et des portes. Choisissez les animaux acceptés par chaque enclos, et les dresseurs les amèneront dans l'enclos approprié.
- `WMFF_WallDrape.description` : Des rideaux décoratifs en tissu, fixés au mur. Ils apportent de la beauté et comptent pour les exigences royales en rideaux.
- `WMFF_WallMountedLoudspeaker.description` : Un haut-parleur mural pour diffuser de la musique. Il fonctionne comme un haut-parleur standard pendant les fêtes dansantes, tout en laissant le sol dégagé.
- `WMFF_WallMountedBlackboard.description` : Une planche plate semblable à de la pierre, fixée au mur, sur laquelle on écrit à la craie. Elle donne le même bonus d'apprentissage qu'un tableau noir standard. Les tableaux noirs standard et muraux partagent une limite commune de trois par bureau.
- `WMFF_WallMountedTelevisionSpeaker.description` : Une enceinte de télévision murale alimentée. Elle augmente la capacité récréative des télévisions proches et partage avec les enceintes de télévision standard une limite commune de deux enceintes reliées.
- `WMFF_WallMountedVitalsmonitor.description` : Un moniteur de signes vitaux mural. Placé juste à côté d'un lit médicalisé, il augmente la qualité des soins médicaux, les chances de réussite des opérations et la vitesse de réponse immunitaire. Ne fonctionne qu'avec les lits médicalisés : les lits normaux n'en profitent pas. Relier plus d'un moniteur de signes vitaux à un même lit n'a aucun effet.
- `WMFF_WallMountedSprinkler.description` : Un arroseur mural qui arrose un rectangle de 7 cases de large sur 4 de profondeur, partant du mur et comprenant sa propre case. Les murs empêchent d'arroser les cases situées derrière eux. Il suit le même programme d'arrosage et donne le même bonus de croissance qu'un arroseur ordinaire. Les arbres ne sont pas concernés. Les arroseurs ordinaires et muraux dont les zones se chevauchent ne se cumulent pas.
