# Constats du 08/12/2026 : Gravship Voyage, textes périmés (lot 3)

Suite de [`Constats_attention_2026-12-08.md`](Constats_attention_2026-12-08.md), lot 3.

Mod : `asunib.gravshipvoyage`. Il compte 345 entrées, dont 61 marquées `ATTENTION` dans 9 fichiers ; aucun `TODO`.

## Ce qui a changé

Le mod a été remanié ; ce n'est pas qu'une retouche de style.

- **La puce de personnalité.** Avant, c'était « un esprit » qu'on logeait dans le noyau ou dans une tête, et qui « conseille ». Maintenant :
  - implantée à la base du crâne, elle fait de son hôte un **méchanitor** qui commande les mécanoïdes de l'IA ;
  - on peut l'**extraire** d'une personne ou d'un cadavre ;
  - le noyau sert aussi de console de pilotage, et l'IA peut faire décoller le vaisseau sans rituel.
- **« Disparaître » (*going dark*).** Le vaisseau était lancé « vers un sort inconnu ». Maintenant, la colonie s'arrête et le vaisseau est **enregistré dans votre collection** pour être repiloté.
- **Interruptions de traversée** (5 textes). L'anglais est réorganisé, plus court, et chaque texte finit par « reprenez le voyage depuis la console de pilotage ».
- **Textes d'arrivée et générique.** Le ton est plus sobre : les phrases « Le vaisseau a tenu. Il faudra que cela suffise. » et « On le retrouvera. » sont retirées.
- **Options.** Les infobulles sont reformulées (« Activé : … », « Désactivé : … »), et « Skip the survey » remplace « Disable plotting ».

J'ai relu aussi les 284 entrées non marquées. Elles suivent l'anglais actuel et emploient déjà « IA » pour *persona* (« {0}, IA », quêtes de la puce). Je n'y touche pas.

## Termes (règles du glossaire et de l'officiel)

- ***persona* (l'IA de la puce)** → « IA » ; la puce → « puce de personnalité ». C'est le terme déjà employé dans le mod, sur le modèle de l'officiel « noyau IA de personnalité ». Le glossaire écarte « persona ».
  - Exemple : *Persona: {0}* → « IA : {0} ». L'IA est au féminin (« implantée », « installée »).
- **Verbes de la puce :**
  - *seat* → « installer » (dans le noyau) ;
  - *implant* → « implanter » (dans une personne) ;
  - *extract* → « extraire ».
- ***survey*** → « relevés », comme la section d'options « Relevés » et « Faire un relevé ». *Skip the survey* → « Passer les relevés ».
- **Rituel** : *launch ritual* → « rituel de lancement » (officiel : « lancement du vaisseau »).
- **Termes officiels gardés** : « noyau central d'ordinateur de bord », « console de pilotage », « capteur » (*sensor cluster*), « caisson d'hypersommeil », « mal du caisson », « récupérateurs ».

## Proposition

- 58 textes sont retraduits sur l'anglais actuel ; la liste complète est en annexe.
- 3 textes ne changent pas : `AsuNib_Sky_MaydayLateText`, `AsuNib_Voyage_NoFileChosen` et `AsuNib_Voyage_FreshCrewDesc`. Leur anglais n'a changé que dans la forme. On retire seulement leur marque.
- Les 61 marques sont retirées.

## Suite

Après validation :

1. appliquer l'annexe ;
2. lancer la typographie et l'audit `-Only` ;
3. synchroniser ce mod (`-Only`) ;
4. commiter dans `out`.

## Annexe : textes proposés

Les clés `AsuNib_VoyageArrival.description` et `.scenario.description` ont le même texte. Il en va de même pour les deux états de santé et l'objet de la puce.

- `Ship_Engine.description` : Un propulseur Johnson-Tanaka sans réaction, capable de lancer un vaisseau en orbite et de ramper à travers les vastes étendues entre les étoiles.\n\nSur la sous-structure d'un vaisseau, il agit comme un propulseur qui étend considérablement sa portée. Un vaisseau peut en monter jusqu'à deux. Une traversée entre les étoiles en exige au moins un.
- `AsuNib_Voyage_PersonaChip.description` : Un éclat de substrat archotech abritant une unique IA de personnalité.\n\nInstallée dans le noyau central d'ordinateur de bord, l'IA peut piloter un vaisseau pendant une traversée de plusieurs décennies, tandis que l'équipage dort. Implantée à la base du crâne d'une personne, la puce fait de son hôte un méchanitor qui commande les mécanoïdes de l'IA. L'IA conseille aussi son hôte.
- `AsuNib_Voyage_PersonaChipCarrier.description` : Une puce de personnalité implantée à la base du crâne. Son IA conseille l'hôte, qui commande grâce à elle les mécanoïdes de l'IA.
- `AsuNib_Voyage_PersonaChipCarrier.descriptionShort` : Une puce de personnalité implantée à la base du crâne.
- `AsuNib_Voyage_InstallChip.reportString` : déplace la puce de personnalité vers TargetB.
- `AsuNib_Voyage_ExtractChip.reportString` : extrait la puce de personnalité de TargetA.
- `AsuNib_Voyage_ReturnChip.reportString` : déplace la puce de personnalité vers TargetA.
- `AsuNib_Voyage_ReplacementChip.root.nodes.WorldObjectTimeout.node.nodes.Letter.text.slateRef` : La puce a été déplacée ailleurs. La quête [resolvedQuestName] a expiré.
- `AsuNib_VoyageArrival.description` : Vos colons se réveillent à bord d'un vaisseau qui a cessé d'émettre il y a des générations, emportant tout ce qu'il restait à sa colonie.\n\nNécessite un fichier de voyage. Un vaisseau qui disparaît y est enregistré automatiquement.
- `AsuNib_VoyageArrival.scenario.description` : Vos colons se réveillent à bord d'un vaisseau qui a cessé d'émettre il y a des générations, emportant tout ce qu'il restait à sa colonie.\n\nNécessite un fichier de voyage. Un vaisseau qui disparaît y est enregistré automatiquement.
- `ShipCryptosleep.discoveredLetterText` : Une traversée dure des décennies. Les colons placés dans des caissons d'hypersommeil ne vieillissent pas pendant la traversée.\n\nQuiconque est scellé dans un caisson arrive inchangé. Les caissons s'ouvrent à l'atterrissage et leurs occupants se réveillent avec le mal du caisson. Quiconque reste éveillé vieillit pendant la traversée. Certains peuvent mourir avant l'arrivée.\n\nAvant de décoller :\n  -Scellez dans des caissons d'hypersommeil tous ceux que vous pouvez.\n  -Laissez un colon éveillé pour piloter, ou installez une puce de personnalité dans le noyau central d'ordinateur de bord.\n  -Vérifiez l'écran de départ. Il indique qui dort et qui ne dort pas.
- `ShipComputerCore.discoveredLetterText` : Le noyau central d'ordinateur de bord abrite une puce de personnalité. Sur un vaisseau, le noyau sert aussi de console de pilotage. Son IA peut faire décoller et piloter le vaisseau sans personne aux commandes.\n\nL'IA commande ses propres mécanoïdes. Implantez la puce dans un colon pour en faire un méchanitor qui commande ces mécanoïdes. L'IA ne peut piloter le vaisseau que depuis le noyau.\n\nPour déplacer la puce :\n  -Sélectionnez un colon et faites un clic droit sur le noyau.\n  -Retirez la puce, ou implantez-la dans ce colon.\n  -Faites un clic droit sur une personne ou un cadavre qui porte la puce pour l'extraire.\n  -Faites un clic droit sur le noyau pour l'y réinstaller.
- `AsuNib_Sky_MaydayJoinText` : Les récupérateurs ont été vaincus. Les survivants du vaisseau {SHIP} vous doivent la vie. Leur colonie, {COLONY}, n'a jamais existé dans ce monde : ils n'ont nulle part où aller.\n\nSi vous acceptez, ils rejoindront votre colonie. Si vous refusez, ils resteront avec leur vaisseau et vous enverront ce qu'ils peuvent épargner.
- `AsuNib_Voyage_GoingDark` : Disparaître lance le vaisseau sans destination. Cette colonie s'arrête ici. Le vaisseau est enregistré dans votre collection pour pouvoir être piloté de nouveau.
- `AsuNib_Voyage_WhoEndures` : Quiconque est scellé dans un caisson d'hypersommeil traverse en dormant, sans changer. Quiconque reste éveillé en vit chaque année, ce à quoi très peu de xénotypes survivent.
- `AsuNib_Voyage_ArrivedText` : {PAWN_nameDef} est {PAWN_gender ? le premier réveillé : la première réveillée}. Les voyants des caissons sont ambrés et l'air a un goût de vieux métal. Derrière le hublot s'étend un ciel que personne à bord n'a jamais vu.\n\n{PAWN_gender ? Il est absent : Elle est absente} depuis {YEARS}. Ceux de son équipage restés derrière sont morts depuis longtemps. Ce qu'ils ont bâti a disparu.
- `AsuNib_Voyage_ArrivedTextShort` : {PAWN_nameDef} est {PAWN_gender ? le premier réveillé : la première réveillée}. Les voyants des caissons sont ambrés. Derrière le hublot s'étend un ciel que personne à bord n'a jamais vu.\n\n{PAWN_gender ? Il est absent : Elle est absente} depuis {YEARS}. Ceux de son équipage restés derrière ont cessé d'attendre à présent.
- `AsuNib_Voyage_ArrivedTextMiddle` : {PAWN_nameDef} est {PAWN_gender ? le premier réveillé : la première réveillée}. Les voyants des caissons sont ambrés et l'air a un goût de vieux métal. Derrière le hublot s'étend un ciel que personne à bord n'a jamais vu.\n\n{PAWN_gender ? Il est absent : Elle est absente} depuis {YEARS}. Ceux de son équipage restés derrière sont vieux à présent, ou morts. Ce qu'ils ont bâti appartient à quelqu'un d'autre.
- `AsuNib_Voyage_ArrivedTextEmpty` : Le vaisseau s'est posé de lui-même. Personne à bord n'est éveillé.\n\nCela fait {YEARS} qu'il est parti.
- `AsuNib_Voyage_CreditsIntro` : {0} a disparu de ce monde.\n\n{1} a décollé avec ce qu'il restait à la colonie. Tout ce qui ne tenait pas à bord a été laissé sur place.
- `AsuNib_Voyage_CreditsEnding` : {0} poursuit sa route vers un autre monde.
- `AsuNib_Voyage_StageArrivalDesc` : Faites descendre l'un des {0} vaisseaux qui attendent encore au-dessus de ce monde.
- `AsuNib_Voyage_FleetInTheHold` : Le reste de la flotte attend au-dessus de ce monde :\n\n{0}\n\nUtilisez Préparer l'arrivée sur n'importe quelle console de pilotage pour faire descendre le vaisseau suivant et choisir où il se pose.
- `AsuNib_Voyage_PickShipDesc` : Vos colons se réveillent à bord de ce vaisseau à la fin de la traversée.
- `AsuNib_Voyage_PickFleetDesc` : Toutes les coques de la flotte font la traversée ensemble.
- `AsuNib_Voyage_PreservedBody` : {SHIP} est parti avec tout ce qu'il avait à bord. Il a été enregistré dans votre collection.
- `AsuNib_Voyage_BearingFlyOn` : Rendez-vous à un nouvel endroit pour faire un autre relevé.
- `AsuNib_Voyage_SetBeltOnTip` : Désactivé : chaque traversée arrive à destination.
- `AsuNib_Voyage_SetBeltChanceTip` : Tirée au sort une fois par traversée.
- `AsuNib_Voyage_SetSurveyOn` : Passer les relevés
- `AsuNib_Voyage_SetSurveyOnTip` : Activé : un vaisseau équipé d'un propulseur Johnson-Tanaka peut partir sans tracer de traversée.
- `AsuNib_Voyage_PlottedText` : Le capteur a tracé une route vers un autre monde. Le tracé vaut pour une seule traversée.\n\nAvant de décoller :\n  - Installez une puce de personnalité dans le noyau central d'ordinateur de bord, ou laissez un colon éveillé pour piloter. Seule une IA peut piloter le vaisseau quand toute la colonie dort.\n  - Construisez un propulseur Johnson-Tanaka si le vaisseau n'en a pas.\n  - Scellez tous les autres dans des caissons d'hypersommeil. Quiconque reste éveillé vieillit pendant toute la traversée.
- `AsuNib_Voyage_ChipSeatedLine` : IA : {0}
- `AsuNib_Voyage_ChipHoused` : IA : {0} (implantée dans {1})
- `AsuNib_Voyage_ChipLoose` : IA : {0} (puce libre)
- `AsuNib_Voyage_ChipNone` : IA : aucune
- `AsuNib_Voyage_AutopilotDesc` : Faire décoller le vaisseau avec son IA aux commandes. Aucun rituel de lancement n'a lieu.
- `AsuNib_Voyage_NotReadyNoPlot` : Aucune traversée n'a été tracée.
- `AsuNib_Voyage_ChipToSelf` : Implanter {0} dans {1}
- `AsuNib_Voyage_ChipToCore` : Installer {0} dans le noyau
- `AsuNib_Voyage_ChipUnseatSelf` : Extraire {0}
- `AsuNib_Voyage_ChipExtract` : Extraire {0} de {1}
- `AsuNib_Voyage_ChipInCorpse` : {0} est toujours implantée dans le corps de {1}.
- `AsuNib_Voyage_LocateLoose` : La puce de {0} traîne quelque part, libre.
- `AsuNib_Voyage_LocateDesc` : {0} est implantée dans {1}.
- `AsuNib_Voyage_ConnectDesc` : Placer un mécanoïde de la colonie sous le contrôle de {0}.
- `AsuNib_Voyage_ChipReturn` : Installer {0} dans le noyau
- `AsuNib_Voyage_LiftBlockedQuest` : Le travail n'est pas terminé ici.
- `AsuNib_Voyage_LiftBlockedHostiles` : Des hostiles sont encore là.
- `AsuNib_Voyage_DepartDesc` : Quitter ce monde pour un autre. La traversée peut durer des décennies. Il n'y a pas de retour possible.
- `AsuNib_Voyage_BeltDescBreakdown` : Le voyage a été interrompu {ELAPSED} ans après le début de la traversée. {CARETAKER} a posé {SHIP} sur {ROCK}. Les systèmes de secours ont réveillé autant de membres d'équipage que possible avant de tomber en panne.\n\nLe cap n'a pas changé. Il reste {REMAINING} ans de traversée.\n\nRéparez les systèmes endommagés avec les matériaux à bord, puis reprenez le voyage depuis la console de pilotage.
- `AsuNib_Voyage_BeltDescHijackers` : Le voyage a été interrompu {ELAPSED} ans après le début de la traversée. {CARETAKER} a posé {SHIP} sur {ROCK}. Un autre équipage se trouvait déjà parmi ces rochers et a vu le vaisseau arriver. Les systèmes de secours ont réveillé autant de membres d'équipage que possible avant de tomber en panne.\n\nLe cap n'a pas changé. Il reste {REMAINING} ans de traversée.\n\nTuez l'autre équipage, puis reprenez le voyage depuis la console de pilotage.
- `AsuNib_Voyage_BeltDescHive` : Le voyage a été interrompu {ELAPSED} ans après le début de la traversée. {CARETAKER} a posé {SHIP} sur {ROCK}. Une ruche mécanoïde dormait sous la surface ; l'atterrissage l'a réveillée. Les systèmes de secours ont réveillé autant de membres d'équipage que possible avant de tomber en panne.\n\nLe cap n'a pas changé. Il reste {REMAINING} ans de traversée.\n\nDétruisez les mécanoïdes, puis reprenez le voyage depuis la console de pilotage.
- `AsuNib_Voyage_BeltDescSalvage` : Le voyage a été interrompu {ELAPSED} ans après le début de la traversée. {CARETAKER} a posé {SHIP} sur {ROCK}. Un autre vaisseau s'est écrasé ici il y a longtemps. Les systèmes de secours ont réveillé autant de membres d'équipage que possible avant de tomber en panne. La soute ne contient pas les pièces nécessaires aux réparations.\n\nLe cap n'a pas changé. Il reste {REMAINING} ans de traversée.\n\nDépouillez l'épave pour récupérer des pièces et réparez le vaisseau, puis reprenez le voyage depuis la console de pilotage.
- `AsuNib_Voyage_BeltDescInterception` : Le voyage a été interrompu {ELAPSED} ans après le début de la traversée. {CARETAKER} a posé {SHIP} sur {ROCK}. {HUNTER} Le vaisseau ne peut pas décoller tant qu'il est verrouillé.\n\nLe cap n'a pas changé. Il reste {REMAINING} ans de traversée.\n\nDétruisez ce qui maintient le verrouillage, puis reprenez le voyage depuis la console de pilotage.
- `AsuNib_Voyage_RepoUploadConfirm` : Partager {SHIP} sous le nom {AUTHOR} ?\n\nToute la coque est partagée, y compris son équipage, leurs histoires et leurs relations. Votre liste de mods l'est aussi, pour que les autres puissent savoir s'ils peuvent le charger.
- `AsuNib_Voyage_RepoUrlNote` : Parcourez les vaisseaux d'un autre dépôt, par exemple celui d'un pack de mods.
- `AsuNib_Voyage_HunterUnknown` : Un autre vaisseau est là. Il ne laissera pas le vôtre partir.

## Fait le 08/12/2026 (propositions validées par l'utilisateur)

- Les 58 textes de l'annexe sont appliqués et les 61 marques `ATTENTION` retirées.
- La typographie a posé les espaces insécables dans 13 textes. L'audit `-Only` ne relève rien. Le mod est synchronisé (`-Only`).
- Commit `c1860172` dans `out`.
