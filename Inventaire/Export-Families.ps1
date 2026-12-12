<#
.SYNOPSIS
    Rebuilds Families.json (and the family summaries of Descriptions.fr.json) from Inventaire_mods.csv.

.DESCRIPTION
    One family per value of the "famille" column. A mod is listed when its status says it has to be
    translated (à traduire, FR embarqué incomplet / à mesurer), or when it is already listed in the
    current Families.json (so existing work is never dropped). A listed mod that is no longer in the
    inventory (uninstalled, or deactivated outside a covered series) keeps its current family.
    Family titles and summaries come from the $meta table below; a family missing from it gets a
    generic title. Mods are sorted by name. Only writes Families.json and Descriptions.fr.json.

.EXAMPLE
    .\Inventaire\Export-Families.ps1 -WhatIf
    .\Inventaire\Export-Families.ps1
#>
[CmdletBinding()]
param([switch]$WhatIf)

$ErrorActionPreference = 'Stop'
$pack = Split-Path $PSScriptRoot -Parent
$famFile = Join-Path $pack 'Families.json'
$descFile = Join-Path $pack 'Descriptions.fr.json'

# order = order in Families.json; t = title suffix ("Traductions françaises - <t>"); fr = French summary
# (the five largest mods are appended); en = short English summary (fallback only).
$meta = [ordered]@{
    VanillaExpanded = @{ t = 'Vanilla Expanded'; en = 'French translations for the Vanilla Expanded series and its add-ons.'
        fr = "Traductions françaises de la série Vanilla Expanded (hors Psycasts, Gravship et Vehicles, rangés par thème) et des add-ons qui s'appuient dessus" }
    Alpha = @{ t = 'Alpha'; en = 'French translations for the Alpha series by Sarg Bjornson (except Alpha Vehicles, with the vehicle mods).'
        fr = "Traductions françaises de la série Alpha de Sarg Bjornson (hors Alpha Vehicles, rangés avec les véhicules)" }
    Aoba = @{ t = "AOBA (Dead Man's Switch, Cinders, Exosuit, Fortifications)"; en = "French translations for AOBA and Bread MO mods: The Dead Man's Switch, Cinders of the Embergarden, Exosuit Framework, Fortifications and their add-ons."
        fr = "Traductions françaises des mods d'AOBA et de (Bread) MO : The Dead Man's Switch, Cinders of the Embergarden, Exosuit Framework, Fortifications, la série « Ancient … », et leurs extensions" }
    HighTech = @{ t = 'Haute technologie'; en = 'French translations for large high-tech mods: CeleTech Arsenal MKIII and its extensions, Sunset Technology, Fray of the Fog, Ushankas Hacking Expansion.'
        fr = "Traductions françaises de grands mods de haute technologie : CeleTech Arsenal MKIII et ses extensions, Sunset Technology, Fray of the Fog, Ushankas Hacking Expansion" }
    Progression = @{ t = 'Progression'; en = 'French translations for the Progression (ferny) and ProgressionLESS (Cruesoe) series.'
        fr = "Traductions françaises des séries Progression (ferny) et ProgressionLESS (Cruesoe), et des autres mods de ferny" }
    Psycasts = @{ t = 'Psycasts'; en = 'French translations for Vanilla Psycasts Expanded, its paths and other psycast mods.'
        fr = "Traductions françaises de Vanilla Psycasts Expanded, de ses chemins et d'autres mods de psycasts" }
    Odyssey = @{ t = 'Odyssey'; en = 'French translations for mods around the Odyssey DLC (gravships, space, shuttles).'
        fr = "Traductions françaises de mods autour du DLC Odyssey (gravships, espace, navettes)" }
    Anomaly = @{ t = 'Anomaly'; en = 'French translations for mods around the Anomaly DLC.'
        fr = "Traductions françaises de mods autour du DLC Anomaly (entités, monolithe, creepjoiners…)" }
    Biotech = @{ t = 'Biotech (gènes, mécanoïdes, enfants)'; en = 'French translations for Biotech-related mods: genes and xenotypes, mechanoids, children.'
        fr = "Traductions françaises de mods autour du DLC Biotech : gènes et xénotypes, mécanitors et mécanoïdes, enfants" }
    Vehicules = @{ t = 'Véhicules'; en = 'French translations for Vehicle Framework, Vanilla Vehicles Expanded, Alpha Vehicles, RimThunder and other vehicle mods.'
        fr = "Traductions françaises de Vehicle Framework, Vanilla Vehicles Expanded, Alpha Vehicles, RimThunder et d'autres mods de véhicules" }
    Medecine = @{ t = 'Médecine et implants'; en = 'French translations for medical, implant, prosthetic and biosculpter mods.'
        fr = "Traductions françaises de mods de médecine, d'implants, de prothèses et du biosculpteur" }
    Equipement = @{ t = 'Armes et équipement'; en = 'French translations for weapon, armour, apparel and equipment mods.'
        fr = "Traductions françaises de mods d'armes, d'armures, de vêtements et d'équipement" }
    Construction = @{ t = 'Construction et mobilier'; en = 'French translations for building, floor, furniture, power and storage mods.'
        fr = "Traductions françaises de mods de construction, de sols, de mobilier, d'énergie et de stockage" }
    Production = @{ t = 'Production et travail'; en = 'French translations for production, crafting and work mods.'
        fr = "Traductions françaises de mods de production, de fabrication et de travail" }
    Factions = @{ t = 'Factions, quêtes et commerce'; en = 'French translations for faction, quest, event, trade and prisoner mods.'
        fr = "Traductions françaises de mods de factions, de quêtes, d'événements, de commerce, d'invités et de prison" }
    Colons = @{ t = 'Colons'; en = 'French translations for colonist mods: romance, hygiene, appearance, skills, combat behaviour.'
        fr = "Traductions françaises de mods sur les colons : romance, hygiène, apparence, compétences, comportement au combat" }
    Ideologie = @{ t = 'Idéologie'; en = 'French translations for Ideology-related mods: memes, precepts, styles, rituals.'
        fr = "Traductions françaises de mods autour de l'idéologie : mèmes, préceptes, styles, rituels" }
    Biomes = @{ t = 'Biomes, plantes et animaux'; en = 'French translations for biome, plant, world and animal mods.'
        fr = "Traductions françaises de mods de biomes, de plantes, du monde et des animaux" }
    Medieval = @{ t = "Médiéval et fantastique"; en = "French translations for medieval and fantasy mods: Dark Ages, monsters, medieval tools and outfits, magic."
        fr = "Traductions françaises de mods médiévaux et fantastiques : Dark Ages, bêtes et monstres, outils et tenues médiévales, magie" }
    Interface = @{ t = 'Interface'; en = 'French translations for interface, information and quality-of-life mods.'
        fr = "Traductions françaises de mods d'interface, d'information et de confort de jeu" }
    Other = @{ t = 'Autres mods'; en = 'French translations for various other mods.'
        fr = "Traductions françaises de mods divers" }
}

$rows = Import-Csv (Join-Path $PSScriptRoot 'Inventaire_mods.csv') -Delimiter ';' -Encoding UTF8
$old = Get-Content $famFile -Raw -Encoding UTF8 | ConvertFrom-Json
$listed = @{}; foreach ($f in $old) { foreach ($m in $f.mods) { $listed[$m.packageId.ToLowerInvariant()] = $true } }
$keep = @($rows | Where-Object { $_.statut -match '(^|: )(à traduire|FR embarqué incomplet|FR embarqué : couverture)' -or $listed[$_.packageId] })
# Mods listed in Families.json but gone from the inventory (uninstalled, or deactivated outside a covered
# series) stay in their current family: the pack is published and other players may still use them.
$inInv = @{}; foreach ($r in $rows) { $inInv[$r.packageId] = $true }
$gone = foreach ($f in $old) {
    foreach ($m in $f.mods) {
        $id = $m.packageId.ToLowerInvariant()
        if (-not $inInv[$id]) { [pscustomobject]@{ packageId = $id; nom = $m.name; famille = $f.folder -replace '^FrenchPack_', ''; entrees = '0' } }
    }
}
if ($gone) { "Hors inventaire, gardés dans leur famille : $(@($gone).Count) ($((@($gone) | ForEach-Object nom) -join ', '))"; $keep += @($gone) }

$groups = @{}; foreach ($g in $keep | Group-Object famille) { $groups[$g.Name] = $g.Group }
$order = @($meta.Keys | Where-Object { $groups.ContainsKey($_) }) + @($groups.Keys | Where-Object { -not $meta.Contains($_) } | Sort-Object)

$fams = foreach ($k in $order) {
    $mm = $meta[$k]; if (-not $mm) { $mm = @{ t = $k; en = "French translations for $k mods."; fr = "Traductions françaises de mods ($k)" } }
    [pscustomobject][ordered]@{
        folder = "FrenchPack_$k"; packageId = "dibolic.FrenchModsPack.$k"; name = "Traductions françaises - $($mm.t)"; summary = $mm.en
        mods = @($groups[$k] | Sort-Object nom | ForEach-Object { [pscustomobject][ordered]@{ packageId = $_.packageId; name = $_.nom } })
    }
}

$desc = Get-Content $descFile -Raw -Encoding UTF8 | ConvertFrom-Json
$famDesc = [ordered]@{}
foreach ($k in $order) {
    $mm = $meta[$k]; $base = if ($mm) { $mm.fr } else { "Traductions françaises de mods ($k)" }
    $top = @($groups[$k] | Sort-Object { [int]$_.entrees } -Descending | Select-Object -First 5 | ForEach-Object nom)
    $famDesc["FrenchPack_$k"] = "$base. Principaux mods : $($top -join ', ')…"
}
$desc.families = [pscustomobject]$famDesc

foreach ($f in $fams) { '{0,-28} {1,4} mods' -f $f.folder, $f.mods.Count }
"Total : $(($fams | ForEach-Object { $_.mods.Count } | Measure-Object -Sum).Sum) mods, $(@($fams).Count) familles"
if ($WhatIf) { '(aperçu, rien n''est écrit)'; return }
$utf8 = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllText($famFile, (ConvertTo-Json @($fams) -Depth 5), $utf8)
[IO.File]::WriteAllText($descFile, ($desc | ConvertTo-Json -Depth 5), $utf8)
'Families.json et Descriptions.fr.json écrits.'
