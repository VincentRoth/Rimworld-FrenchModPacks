<#
.SYNOPSIS
    Copies the finished French translations from TranslationExtractTool\out into the pack's mods,
    then regenerates each mod's LoadFolders.xml and About\About.xml.

.DESCRIPTION
    For every mod listed in Families.json, reads
        <OutRoot>\<packageId>\Languages\French
    and writes the translated entries to
        <family folder>\<GameVersion>\T\<code>\Languages\French\DefInjected\<Type>\<code>\<file>
        <family folder>\<GameVersion>\T\<code>\Languages\French\Keyed\<code>\<file>
    (below, "T\" means "<GameVersion>\T\"). The LoadFolders.xml blocks of other game versions (frozen
    translations in <family folder>\<version>\T; none since 1.6 was removed on 09/12/2026) are kept verbatim;
    About.xml declares every version found in LoadFolders.xml.
    where <code> = 6 hex chars of SHA1(packageId) (or of the condition label for the folders below).
    Short names keep installed paths under 255 characters (Windows limit without long paths; a Workshop
    install already uses ~80); a file name is shortened if still needed. LoadFolders.xml has a comment
    with the readable name above each line.

    Entries still set to the placeholder (TODO) are NOT copied (with their comments), so an
    untranslated entry never replaces the English text in game. Files left with no entry are skipped.
    A mod folder only gets a LoadFolders line (IfModActive="<packageId>") when it has at least one
    translated entry or one translated image. Re-running rebuilds everything from OutRoot (the
    destination is cleared first).

    Translated images: <OutRoot>\<packageId>\Textures\** (*.png, *.dds) is copied to
        <family folder>\T\<code>\Textures\**
    with the SAME relative path as in the translated mod (no <code> sub-folder: the image must have
    the original path to replace it). The game takes a texture from the last loaded mod that has it
    (ContentFinder.Get walks the running mods backwards); the family loads after the mod (loadAfter)
    and the folder is only loaded when the mod is active (IfModActive), so the image replaces the
    original only for that mod.

    Word files: <OutRoot>\<packageId>\Languages\French\Strings\** (*.txt, written by the extractor, one
    "word // EN: word" per line) is copied to <family folder>\T\<code>\Languages\French\Strings\**, at the
    same relative path (the game finds a word file by that path, active language first, then English).
    A file with a line still at the placeholder is NOT copied (the English list stays in use). Two mods of
    one family with the same relative path: only the first is copied (the game reads a path once per mod).

    Patch by English text: <OutRoot>\<packageId>\Patches\DFP_TextPatch.xml (list elements without translation handle
    added by a patch to another mod's def) is copied with each {{key}} replaced by the translation of
    Languages\French\Keyed\DFP_TextPatch.xml (itself not copied); operations still at the placeholder are left out.
    Patches: <OutRoot>\<packageId>\Patches\*.xml (written by the extractor for the XML Extensions menus whose defName
    has a dot: they add tKey fields, the texts are Keyed entries) is copied to <family folder>\T\<code>\Patches\<code>\**
    when the mod has at least one translated entry.

    A key that is not a valid XML name is written <rep><path>key</path><trans>text</trans></rep> by the extractor
    (form read by the game); it is handled like any other entry.

    Unique file paths: a family is ONE RimWorld mod, and the game loads a given relative file path
    only once per mod (LoadedLanguage.TryRegisterFileIfNew), whatever the load folder. Each load folder
    therefore writes its files under a sub-folder named after itself (the game reads DefInjected\<Type>
    and Keyed recursively), so two translated mods never hide each other's files.

    Keys patched by another mod: when the mod that owns a def (O) and a mod whose patch changes that
    text (P, extractor file Patches_*.xml) both have a translation for the same key, the key would be
    loaded twice (the last one wins for a text, a list throws and drops the rest of the file). Instead:
      - O's translation goes to T\<code of "O sans P">   IfModActive="O" IfModNotActive="P"
      - P's translation goes to T\<code of "O avec P">   IfModActive="O" IfModActiveAll="P"
        (in O's family, next to the text it replaces)
    so the text matching the player's active mods is loaded, and only once.

    Conditional variants (extractor: <OutRoot>\<O>\Variantes\<X>\Languages\French = O's texts when the mod X is
    active, e.g. Combat Extended): the base translation of such a key goes to T\<code of "O sans X1 + X2">
    (IfModNotActive), each distinct variant text to T\<code of "O avec X…"> (IfModActive="<X with this text>"
    IfModActiveAll="O"); different texts for one key exclude each other in order (IfModNotActive).

    Defs removed by another mod (Inventaire\Defs_retirees.csv, e.g. EPOE parts removed by MSE2, which also
    maps their old defNames to vanilla defs): their keys go to T\<code of "O sans P">, so the translation is
    never applied to the vanilla def the game renames them to.

    Keys defined by several mods (same def in two mods, no patch, e.g. Progression and ProgressionLESS):
      - same English text: one translation (the most frequent, see Inventaire\Cles_communes_a_harmoniser.csv
        when they differ) goes to T\<code of "commun O1 + O2">  IfModActive="O1,O2" (any of them)
      - different English texts: for each pair of mods, the winner is (1) the one named in
        Inventaire\Priorites_cles.csv, else (2) none if the mods are mutually exclusive (incompatibleWith:
        each keeps its text), else (3) the one declared to load after the other (loadAfter, loadBefore,
        dependency), whose def replaces the other in game. A beaten mod's translation goes to
        T\<code of "M sans W">  IfModActive="M" IfModNotActive="W". Undecided pairs stay in each mod (the
        game keeps the last one loaded). All are listed in Inventaire\Cles_texte_anglais_different.csv
        (column "resolution").
    A conditional folder needed by mods of several families is written in each family; the copy of the
    i-th family also has IfModNotActive=<packs of the earlier families>, so it is loaded once whatever
    packs the player uses.

    About.xml loadAfter: the mods of the family, then the third-party French translations installed
    (Inventaire\Traductions_tierces_cibles.csv, written by New-Inventaire.ps1): the mega-packs ($MegaPacks:
    Qux qux.traductions, Bobi bobi.tradfr) for every family, installed or not, any other one when it targets a
    mod of the family. The pack is then loaded after them
    and its translation wins when both are active.

    Reads only OutRoot; writes only inside this pack folder.

.PARAMETER OutRoot
    Folder holding the extractor output. Default: ..\TranslationExtractTool\out

.PARAMETER Placeholder
    Placeholder used by the extractor (default TODO).

.PARAMETER WhatIf
    Prints the counts without writing anything.

.PARAMETER Only
    Comma-separated packageIds: only these mods are re-copied (their T\<code> folder, Languages and
    Textures, and the conditional folders that involve them). The other mods' folders are left as they
    are. Everything is still computed for all mods, so the LoadFolders.xml / About.xml of the families
    holding these mods stay complete; other families are not touched. Ex.:
    .\Sync-Translations.ps1 -Only vanillaexpanded.vfepropsanddecor

.PARAMETER AboutOnly
    Regenerates only About.xml and Steam_Description.txt of every family (covered mods, third-party
    translations in loadAfter, descriptions, Workshop links), in a few seconds, without re-copying any
    translation. Also handles a mod removed from a family in Families.json: its LoadFolders.xml line and
    its T\<code> folder are removed. Warns when a full sync or -Only is still needed: a mod moved to another
    family (to copy it there), a conditional folder naming a mod that left the pack.
    Ex.: .\Sync-Translations.ps1 -AboutOnly

.EXAMPLE
    .\Sync-Translations.ps1 -WhatIf
    .\Sync-Translations.ps1
#>
[CmdletBinding()]
param(
    [string]$OutRoot,
    [string]$Placeholder = 'TODO',
    [switch]$WhatIf,
    [string]$Only,
    [switch]$AboutOnly
)

$ErrorActionPreference = 'Stop'
# Game version written by this script. Translations are copied to <family>\<GameVersion>\T\<code> and listed in the
# <v<GameVersion>> block of LoadFolders.xml. The blocks of other versions (a translation frozen in <family>\<version>\T
# when the game moves on) are kept as they are, and every version found in LoadFolders.xml is declared in About.xml.
# The frozen 1.6 translation (06/12/2026, out\ commit be654c5e) was removed before the first publication (09/12/2026):
# it is still in the pack's git history.
$GameVersion = '1.7'
$TrRoot = "$GameVersion\T"      # under the family folder
$TrUrl = "$GameVersion/T"       # same, as written in LoadFolders.xml
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutRoot) { $OutRoot = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool\out' }
$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$utf8 = New-Object System.Text.UTF8Encoding($false)
$descFr = Get-Content (Join-Path $root 'Descriptions.fr.json') -Raw -Encoding UTF8 | ConvertFrom-Json
# third-party French translations installed (from New-Inventaire.ps1): the families load after them (About.xml loadAfter)
# Third-party French mega-packs covering many mods: every family loads after them (Qux; Bobi's « Megapack Traduction FR »,
# workshop 3848098956, added on 09/12/2026 at the user's request)
$MegaPacks = @('qux.traductions', 'bobi.tradfr')
$tierTrad = @()
$tierFile = Join-Path $root 'Inventaire\Traductions_tierces_cibles.csv'
if (Test-Path $tierFile) {
    $tierTrad = @(Import-Csv $tierFile -Delimiter ';' -Encoding UTF8 | Where-Object { $_.packageId } | ForEach-Object {
        $id = $_.packageId.ToLowerInvariant()
        [pscustomobject]@{ id = $id; qux = ($MegaPacks -contains $id); targets = @($_.cibles -split ',' | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ }) }
    })
} else { Write-Warning "No $tierFile (run Inventaire\New-Inventaire.ps1 -SkipScan -SkipMeasure): third-party translations not added to loadAfter" }
# the mega-packs are loaded before every family even when not installed here (loadAfter of a missing mod is ignored)
foreach ($mp in $MegaPacks) { if (-not @($tierTrad | Where-Object { $_.id -eq $mp }).Count) { $tierTrad += [pscustomobject]@{ id = $mp; qux = $true; targets = @() } } }
# -Only: set of packageIds to re-copy (empty = all)
$onlySet = @{}
if ($Only) {
    foreach ($o in ($Only -split ',')) { if ($o.Trim()) { $onlySet[$o.Trim().ToLowerInvariant()] = $true } }
    $known = @{}; foreach ($fam in $families) { foreach ($m in $fam.mods) { $known[$m.packageId.ToLowerInvariant()] = $fam.folder } }
    foreach ($o in @($onlySet.Keys)) { if (-not $known.ContainsKey($o)) { throw "-Only : $o n'est dans aucune famille de Families.json" } }
}
function Test-Selected([string]$pkg) { return ($onlySet.Count -eq 0) -or $onlySet.ContainsKey($pkg.ToLowerInvariant()) }
# a conditional folder (bucket) is rewritten when one of the mods named in its conditions is selected
function Test-BucketSelected($b) {
    if ($onlySet.Count -eq 0) { return $true }
    foreach ($id in (("$($b.any),$($b.all)") -split ',')) { if ($id.Trim() -and $onlySet.ContainsKey($id.Trim().ToLowerInvariant())) { return $true } }
    return $false
}
# Steam links: Workshop IDs of the collections (Collections\Ids_collections.csv) and of the published packs
# (<family>\About\PublishedFileId.txt). An unknown one stays LIEN_COLLECTION_<X> / LIEN_PACK_<X>: run -AboutOnly after each publication
$collCfg = Get-Content (Join-Path $root 'Collections\Descriptions_collections.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$collIds = @{}
$collFile = Join-Path $root 'Collections\Ids_collections.csv'
if (Test-Path $collFile) { foreach ($r in (Import-Csv $collFile -Delimiter ';' -Encoding UTF8)) { if ("$($r.workshopId)".Trim()) { $collIds[$r.collection.Trim()] = "$($r.workshopId)".Trim() } } }
$SteamMax = 8000   # Steam refuses a longer Workshop description (bytes, UTF-8)
$missingLinks = @{}
function Get-CollectionLink([string]$name) { if ($collIds[$name]) { "https://steamcommunity.com/sharedfiles/filedetails/?id=$($collIds[$name])" } else { $missingLinks["LIEN_COLLECTION_$name"] = $true; "LIEN_COLLECTION_$name" } }
function Get-PackLink([string]$name) {
    $pub = Join-Path $root "FrenchPack_$name\About\PublishedFileId.txt"
    if (Test-Path $pub) { "https://steamcommunity.com/sharedfiles/filedetails/?id=$((Get-Content $pub -Raw).Trim())" } else { $missingLinks["LIEN_PACK_$name"] = $true; "LIEN_PACK_$name" }
}
function Write-MissingLinks { if ($missingLinks.Count) { Write-Host "Steam_Description.txt, liens encore à remplir (Collections\Ids_collections.csv, About\PublishedFileId.txt) : $(@($missingLinks.Keys | Sort-Object) -join ', ')" } }

function Esc([string]$s) { $s.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;').Replace('"', '&quot;') }

# An entry left empty is translated when the English text is empty too (EN: comment above it).
function Test-EmptyEnglish($el) {
    $n = $el.PreviousSibling
    while ($n -and $n.NodeType -ne 'Element') {
        if ($n.NodeType -eq 'Comment' -and $n.Value.Trim().StartsWith('EN:')) { return $n.Value.Trim().Substring(3).Trim() -eq '' }
        $n = $n.PreviousSibling
    }
    return $false
}
# Key and value element of an entry, including the <rep><path>key</path><trans>text</trans></rep> form.
function Get-Key($el) { if ($el.Name -eq 'rep' -and $el.SelectSingleNode('path')) { return $el.SelectSingleNode('path').InnerText.Trim() } return $el.Name }
function Get-ValueNode($el) { if ($el.Name -eq 'rep' -and $el.SelectSingleNode('trans')) { return $el.SelectSingleNode('trans') } return $el }
function Test-Todo($el) {
    if ($el.Name -eq 'rep') { $v = (Get-ValueNode $el).InnerText.Trim(); return ($v -eq $Placeholder) -or ($v -eq '' -and -not (Test-EmptyEnglish $el)) }
    $lis = @($el.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
    if ($lis.Count -gt 0) { return @($lis | Where-Object { $_.InnerText.Trim() -eq $Placeholder }).Count -gt 0 }
    return ($el.InnerText.Trim() -eq $Placeholder) -or ($el.InnerText.Trim() -eq '' -and -not (Test-EmptyEnglish $el))
}

# "DefInjected\GeneDef\X.xml" -> type folder ("GeneDef"), or $null for Keyed and others
function Get-DefType([string]$rel) { $p = $rel -split '\\'; if ($p[0] -eq 'DefInjected' -and $p.Count -ge 3) { $p[1] } else { $null } }

# Short stable code (6 hex chars) used as load folder name and sub-folder: Windows paths are limited to
# 260 characters unless long paths are enabled, and a Workshop install already uses ~80 of them.
$sha = [System.Security.Cryptography.SHA1]::Create()
function Get-Short([string]$s) { (-join ($sha.ComputeHash([System.Text.Encoding]::UTF8.GetBytes($s.ToLowerInvariant())) | Select-Object -First 3 | ForEach-Object { $_.ToString('x2') })) }
$InstallPrefix = 80   # length of "C:\Program Files (x86)\Steam\steamapps\workshop\content\294100\<id>\"
$MaxPath = 255

# path under Languages\French, with the load folder's own sub-folder inserted (unique relative path);
# the file name is shortened when the installed path would get too long (file names do not matter to the game)
function Get-UniqueRel([string]$rel, [string]$sub) {
    $p = [System.Collections.Generic.List[string]]($rel -split '\\')
    $at = if ($p[0] -eq 'DefInjected' -and $p.Count -ge 3) { 2 } else { 1 }
    $p.Insert($at, $sub)
    $full = "$TrRoot\$sub\Languages\French\" + ($p -join '\')
    if ($InstallPrefix + $full.Length -gt $MaxPath) {
        $name = [System.IO.Path]::GetFileNameWithoutExtension($p[$p.Count - 1])
        $keep = [Math]::Max(4, $name.Length - ($InstallPrefix + $full.Length - $MaxPath) - 7)
        $p[$p.Count - 1] = $name.Substring(0, [Math]::Min($keep, $name.Length)) + '_' + (Get-Short $name) + '.xml'
    }
    return ($p -join '\')
}

# About.xml and Steam_Description.txt of a family (only Families.json, Descriptions.fr.json, Collections\ and the
# third-party translations list are read: used by the full sync and by -AboutOnly)
# blocks of LoadFolders.xml for the other game versions (frozen translations), kept verbatim: version -> raw text
function Get-OtherVersionBlocks([string]$famDir) {
    $res = [ordered]@{}
    $lfFile = Join-Path $famDir 'LoadFolders.xml'
    if (-not (Test-Path $lfFile)) { return $res }
    $txt = [System.IO.File]::ReadAllText($lfFile)
    foreach ($m in [regex]::Matches($txt, '(?s)[ \t]*<v(\d+\.\d+)>.*?</v\1>[ \t]*\r?\n?')) {
        if ($m.Groups[1].Value -ne $GameVersion) { $res[$m.Groups[1].Value] = $m.Value.TrimEnd() }
    }
    return $res
}
function Write-FamilyMeta($fam, [string]$famDir) {
    # About.xml
    $names = ($fam.mods | ForEach-Object { '* ' + $_.name }) -join "`n"
    $summaryFr = [string]$descFr.families.($fam.folder)
    if (-not $summaryFr) { Write-Warning "No French summary for $($fam.folder) in Descriptions.fr.json"; $summaryFr = [string]$fam.summary }
    $desc = "$summaryFr`n`n$($descFr.intro.about)`n`n$($descFr.intro.covered)`n$names"

    # Steam_Description.txt: BBCode text to paste in the Workshop description. It links to the Steam collection of the family,
    # and ends with a compact list of the mod names (one paragraph, no links, inside [noparse]: names like "[FSF] ..." stay
    # literal), so that the Workshop search finds the pack by the name of a translated mod (12/12/2026). Limit of Steam: 8,000
    # bytes; past it the list is cut with a count of the missing names and a warning (never silently).
    $short = $fam.folder -replace '^FrenchPack_', ''
    $fc = $collCfg.familles.$short
    if (-not $fc) { Write-Warning "$short : pas de texte dans Collections\Descriptions_collections.json, Steam_Description.txt non écrit" }
    else {
        $steam = ([string]$descFr.steam.modele).Replace('{RENVOIS}', [string]$descFr.steam.renvois.$short).Replace('{INTRO}', $fc.intro).Replace('{TITRE}', $fc.titre).Replace('{VERSION}', $GameVersion).Replace('{COLL}', (Get-CollectionLink $short))
        $steam = [regex]::Replace($steam, '\{COLL:([A-Za-z]+)\}', { param($m) Get-CollectionLink $m.Groups[1].Value })
        $steam = [regex]::Replace($steam, '\{PACK:([A-Za-z]+)\}', { param($m) Get-PackLink $m.Groups[1].Value })
        $steam = [regex]::Replace($steam, "\n{3,}", "`n`n").TrimEnd() + "`n"
        $list = @($fam.mods | ForEach-Object { ([string]$_.name).Trim() } | Where-Object { $_ } | Sort-Object -Unique)
        $head = "`n[hr][/hr]`n[h2]Liste des mods traduits[/h2]`n[noparse]"; $tail = "[/noparse]`n"
        $kept = $list.Count
        while ($kept -gt 0) {
            $more = if ($kept -lt $list.Count) { " … et $($list.Count - $kept) autres (voir la collection)" } else { "." }
            $cand = $steam + $head + (($list[0..($kept - 1)]) -join ", ") + $more + $tail
            if ($utf8.GetByteCount($cand) -le $SteamMax) { break }
            $kept--
        }
        if ($kept -gt 0) { $steam = $cand }
        if ($kept -lt $list.Count) { Write-Warning "$short : Steam_Description.txt, liste des mods coupée à $kept sur $($list.Count) (limite de Steam : $SteamMax octets)" }
        $bytes = $utf8.GetByteCount($steam); if ($bytes -gt $SteamMax) { Write-Warning "$short : Steam_Description.txt, $bytes octets (limite de Steam : $SteamMax)" }
        [System.IO.File]::WriteAllText((Join-Path $famDir 'Steam_Description.txt'), $steam, $utf8)
    }
    # the game sends this description to Steam when the mod is first uploaded: same limit
    if ($utf8.GetByteCount($desc) -gt $SteamMax) { Write-Warning "$short : description d'About.xml au-delà de $SteamMax octets (envoyée à Steam à la première publication)" }
    $ab = New-Object System.Text.StringBuilder
    [void]$ab.AppendLine('<?xml version="1.0" encoding="utf-8"?>')
    [void]$ab.AppendLine('<ModMetaData>')
    [void]$ab.AppendLine("  <packageId>$(Esc $fam.packageId)</packageId>")
    [void]$ab.AppendLine("  <name>$(Esc $fam.name)</name>")
    [void]$ab.AppendLine('  <author>Dibolic</author>')
    [void]$ab.AppendLine("  <description>$(Esc $desc)</description>")
    [void]$ab.AppendLine('  <supportedVersions>')
    $versions = @(@((Get-OtherVersionBlocks $famDir).Keys) + $GameVersion | Sort-Object { [version]$_ } -Unique)
    foreach ($v in $versions) { [void]$ab.AppendLine("    <li>$v</li>") }
    [void]$ab.AppendLine('  </supportedVersions>')
    [void]$ab.AppendLine('  <loadAfter>')
    foreach ($m in $fam.mods) { [void]$ab.AppendLine("    <li>$(Esc $m.packageId)</li>") }
    # third-party translations installed (Inventaire\Traductions_tierces_cibles.csv): the mega-packs for every family, the
    # others when they target a mod of the family, so that our translation is loaded last and wins
    $famIds = @{}; foreach ($m in $fam.mods) { $famIds[$m.packageId.ToLowerInvariant()] = $true }
    $tierAfter = @($tierTrad | Where-Object { $_.qux -or @($_.targets | Where-Object { $famIds[$_] }).Count } | ForEach-Object id | Where-Object { -not $famIds[$_] })
    if ($tierAfter.Count) { [void]$ab.AppendLine('    <!-- traductions tierces -->') }
    foreach ($id in $tierAfter) { [void]$ab.AppendLine("    <li>$(Esc $id)</li>") }
    [void]$ab.AppendLine('  </loadAfter>')
    [void]$ab.AppendLine('</ModMetaData>')
    [System.IO.File]::WriteAllText((Join-Path $famDir 'About\About.xml'), $ab.ToString(), $utf8)
}

# ---------- -AboutOnly: metadata and removed mods, no translation is re-copied ----------
if ($AboutOnly) {
    if ($Only) { throw '-AboutOnly et -Only ne se combinent pas.' }
    $inFamily = @{}; foreach ($fam in $families) { foreach ($m in $fam.mods) { $inFamily[$m.packageId.ToLowerInvariant()] = $fam.folder } }
    $needFull = @(); $needOnly = @(); $removedAll = @(); $condFolders = @()
    foreach ($fam in $families) {
        $famDir = Join-Path $root $fam.folder
        if (-not (Test-Path $famDir)) { Write-Warning "$($fam.folder) : dossier absent, lancer la synchro complète (ou -Only sur ses mods)"; continue }
        $lfFile = Join-Path $famDir 'LoadFolders.xml'
        if (Test-Path $lfFile) {
            $lines = [System.Collections.Generic.List[string]]([System.IO.File]::ReadAllLines($lfFile))
            $removed = @()
            # only the block of this sync's version: the other versions' blocks are frozen
            $vStart = -1; $vEnd = -1
            for ($i = 0; $i -lt $lines.Count; $i++) {
                if ($lines[$i].Trim() -eq "<v$GameVersion>") { $vStart = $i }
                elseif ($lines[$i].Trim() -eq "</v$GameVersion>") { $vEnd = $i }
            }
            for ($i = $vEnd - 1; $i -gt $vStart; $i--) {
                $m = [regex]::Match($lines[$i], '^\s*<li (.*)>' + [regex]::Escape($TrUrl) + '/([0-9a-f]+)</li>\s*$')
                if (-not $m.Success) { continue }
                $attrs = $m.Groups[1].Value; $code = $m.Groups[2].Value
                $ids = @([regex]::Matches($attrs, 'IfMod\w+="([^"]*)"') | ForEach-Object { $_.Groups[1].Value -split ',' } | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ })
                $simple = [regex]::Match($attrs, '^IfModActive="([^",]+)"$')
                if ($simple.Success -and (Get-Short $simple.Groups[1].Value) -eq $code) {
                    # one mod's own folder
                    $id = $simple.Groups[1].Value.ToLowerInvariant()
                    if ($inFamily[$id] -eq $fam.folder) { continue }
                    if ($inFamily[$id]) { $needOnly += $id }   # moved to another family: its translation must be copied there
                    $removed += $id
                    if ($i -gt 0 -and $lines[$i - 1] -match '^\s*<!--') { $lines.RemoveAt($i); $lines.RemoveAt($i - 1); $i-- } else { $lines.RemoveAt($i) }
                    $old = Join-Path $famDir "$TrRoot\$code"
                    if (-not $WhatIf -and (Test-Path $old)) { Remove-Item $old -Recurse -Force }
                } elseif ($ids.Count) {
                    # conditional folder (patch, shared key, priority): checked after the loop against the mods that left
                    # the pack in this run. A mod outside Families.json is not enough: the patching mod P of « O sans P » /
                    # « O avec P » is usually not translated by the pack (ex. fluffy.worktab), and the folder is valid.
                    $condFolders += [pscustomobject]@{ path = "$($fam.folder)\$TrRoot\$code"; ids = $ids }
                }
            }
            if ($removed.Count) {
                $removedAll += $removed
                Write-Host "$($fam.folder) : retiré(s) de LoadFolders.xml et $TrRoot\ : $($removed -join ', ')" -ForegroundColor Yellow
                if (-not $WhatIf) { [System.IO.File]::WriteAllLines($lfFile, $lines, $utf8) }
            }
        }
        if (-not $WhatIf) { New-Item -ItemType Directory -Force (Join-Path $famDir 'About') | Out-Null; Write-FamilyMeta $fam $famDir }
    }
    # conditional folders naming a mod removed from a family in this run (left the pack or moved): recomputing them needs the full sync
    $removedSet = @{}; foreach ($id in $removedAll) { $removedSet[$id] = $true }
    foreach ($c in $condFolders) { if (@($c.ids | Where-Object { $removedSet[$_] }).Count) { $needFull += $c.path } }
    if ($needOnly.Count) { Write-Warning "Mod(s) changé(s) de famille, à recopier : .\Sync-Translations.ps1 -Only '$(($needOnly | Select-Object -Unique) -join ',')'" }
    if ($needFull.Count) { Write-Warning "Dossiers conditionnels liés à un mod retiré (synchro complète nécessaire) : $($needFull -join ', ')" }
    Write-MissingLinks
    Write-Host "About.xml et Steam_Description.txt régénérés pour $(@($families).Count) familles ; aucune traduction recopiée." -ForegroundColor Cyan
    if ($WhatIf) { Write-Host '(dry run, nothing was written)' -ForegroundColor Yellow }
    return
}

# ---------- 1. index of all DefInjected and Keyed keys (translated or not), to find keys patched or defined by several mods ----------
$famOf = @{}; $nameOf = @{}; $packOf = @{}
foreach ($fam in $families) {
    $packOf[$fam.folder] = $fam.packageId
    foreach ($m in $fam.mods) { $famOf[$m.packageId.ToLowerInvariant()] = $fam.folder; $nameOf[$m.packageId.ToLowerInvariant()] = $m.name }
}
# text of the "EN:" comment above an element (lists: the <li> lines joined with " | ")
function Get-En($el) {
    $prev = $el.PreviousSibling
    while ($prev -ne $null -and $prev.NodeType -ne 'Element') {
        if ($prev.NodeType -eq 'Comment') {
            $t = $prev.Value.Trim()
            if ($t.StartsWith('EN:')) { return (($t.Substring(3).Trim() -split '\r?\n' | ForEach-Object { ($_.Trim() -replace '^<li>(.*)</li>$', '$1') } | Where-Object { $_ -ne '' }) -join ' | ') }
        }
        $prev = $prev.PreviousSibling
    }
    return $null
}
$index = New-Object System.Collections.Hashtable ([StringComparer]::Ordinal)  # case-sensitive, like the game (defs that only differ by case)
# "Type|key" -> list of @{ pkg; patch; en; tr; val }
foreach ($fam in $families) {
    foreach ($m in $fam.mods) {
        $pkg = $m.packageId.ToLowerInvariant()
        # DefInjected (type = folder name) and Keyed (type "Keyed", since 09/12/2026: for a Keyed key the last file loaded
        # wins silently, cf. Conventions.md §9, so a key of two mods is split like a DefInjected key)
        $files = @()
        $di = Join-Path $OutRoot "$pkg\Languages\French\DefInjected"
        if (Test-Path $di) { $files += @(Get-ChildItem $di -Recurse -Filter *.xml | ForEach-Object { @{ f = $_; type = $_.Directory.Name } }) }
        $ki = Join-Path $OutRoot "$pkg\Languages\French\Keyed"
        if (Test-Path $ki) { $files += @(Get-ChildItem $ki -Recurse -Filter *.xml | Where-Object { $_.Name -ne 'DFP_TextPatch.xml' } | ForEach-Object { @{ f = $_; type = 'Keyed' } }) }
        foreach ($fi in $files) {
            $f = $fi.f
            $doc = New-Object System.Xml.XmlDocument
            try { $doc.Load($f.FullName) } catch { continue }
            $type = $fi.type
            foreach ($el in @($doc.DocumentElement.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })) {
                $k = "$type|$(Get-Key $el)"
                if (-not $index.ContainsKey($k)) { $index[$k] = New-Object System.Collections.Generic.List[object] }
                $tr = -not (Test-Todo $el)
                $index[$k].Add(@{ pkg = $pkg; patch = $f.Name.StartsWith('Patches_'); en = (Get-En $el); tr = $tr; val = $(if ($tr) { (Get-ValueNode $el).InnerXml.Trim() } else { '' }) })
            }
        }
    }
}
# plan: "pkg|Type|key" -> bucket @{ fams (first = main family); folder; label; any; all; not } or @{ drop = $true }
#   - keys patched by another mod: "O sans P" / "O avec P" (see the description above)
#   - keys defined by several mods with the same English text: ONE translation in a shared folder
#     "commun O1 + O2", loaded if any of them is active; the other copies are dropped
#   - keys defined by several mods with different English texts: left in each mod (listed in the CSV for a decision)
# A bucket used by several families is written in each of them; the copy in the i-th family is skipped
# (IfModNotActive) when the pack of an earlier family is active, so the entry is loaded once whatever packs are used.
$plan = New-Object System.Collections.Hashtable ([StringComparer]::Ordinal)
$conflicts = 0; $sharedKeys = 0; $diffRows = @(); $harmonize = @()

# Which translation wins when several mods define the same key with different English texts (read-only:
# Inventaire\work\inventory.csv from the inventory scan, the About.xml of the mods involved, and
# Inventaire\Priorites_cles.csv for explicit choices). Order of the rules:
#   1. explicit priority (Priorites_cles.csv);
#   2. mutually exclusive mods (incompatibleWith either way): no conflict, each keeps its text;
#   3. load order declared by the mods: the one that loads after the other (loadAfter, loadBefore,
#      dependency) wins, as its def replaces the other in game;
#   4. otherwise: undecided, left in each mod (the game keeps the last one loaded).
$modInfo = @{}
$invFile = Join-Path $root 'Inventaire\work\inventory.csv'
$WorkshopDir = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$GameModsDir = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Mods'
if (Test-Path $invFile) {
    foreach ($r in Import-Csv $invFile -Delimiter ';' -Encoding UTF8) {
        $id = $r.packageId.ToLowerInvariant()
        if ($modInfo.ContainsKey($id) -and $modInfo[$id].src -eq 'local') { continue }   # the local copy wins (cf. Better Architect)
        $after = @(("$($r.deps),$($r.loadAfter)" -split ',') | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ })
        $dir = if ($r.source -eq 'local') { Join-Path $GameModsDir $r.dossier } else { Join-Path $WorkshopDir $r.dossier }
        $modInfo[$id] = @{ after = $after; dir = $dir; src = $r.source; about = $null }
    }
} else { Write-Warning "No inventory scan ($invFile): load order cannot settle keys with different English texts" }
function Get-AboutLists([string]$id) {
    $mi = $modInfo[$id]; if (-not $mi) { return @{ incompat = @(); before = @() } }
    if (-not $mi.about) {
        $mi.about = @{ incompat = @(); before = @() }
        $f = Join-Path $mi.dir 'About\About.xml'
        if (Test-Path $f) {
            try {
                $x = New-Object System.Xml.XmlDocument; $x.Load($f)
                $mi.about.incompat = @($x.SelectNodes('/ModMetaData/incompatibleWith/li') | ForEach-Object { $_.InnerText.Trim().ToLowerInvariant() })
                $mi.about.before = @($x.SelectNodes('/ModMetaData/loadBefore/li') | ForEach-Object { $_.InnerText.Trim().ToLowerInvariant() })
            } catch { }
        }
    }
    return $mi.about
}
$prio = @{}
$prioFile = Join-Path $root 'Inventaire\Priorites_cles.csv'
if (Test-Path $prioFile) { foreach ($r in Import-Csv $prioFile -Delimiter ';' -Encoding UTF8) { $prio["$($r.gagnant.ToLowerInvariant())|$($r.perdant.ToLowerInvariant())"] = $r.raison } }
# returns @{ w; l; why }, @{ excl = $true }, or $null (undecided)
function Get-Winner([string]$a, [string]$b) {
    if ($prio.ContainsKey("$a|$b")) { return @{ w = $a; l = $b; why = 'priorité' } }
    if ($prio.ContainsKey("$b|$a")) { return @{ w = $b; l = $a; why = 'priorité' } }
    $aa = Get-AboutLists $a; $ab = Get-AboutLists $b
    if ($aa.incompat -contains $b -or $ab.incompat -contains $a) { return @{ excl = $true } }
    $ia = $modInfo[$a]; $ib = $modInfo[$b]
    $aAfterB = ($ia -and $ia.after -contains $b) -or ($ab.before -contains $a)
    $bAfterA = ($ib -and $ib.after -contains $a) -or ($aa.before -contains $b)
    if ($aAfterB -and -not $bAfterA) { return @{ w = $a; l = $b; why = 'chargé après' } }
    if ($bAfterA -and -not $aAfterB) { return @{ w = $b; l = $a; why = 'chargé après' } }
    return $null
}
$diffStats = @{ excl = 0; won = 0; open = 0 }
foreach ($kv in $index.GetEnumerator()) {
    if ($kv.Value.Count -lt 2) { continue }
    $type, $key = $kv.Key -split '\|', 2
    $ownerEntries = @($kv.Value | Where-Object { -not $_.patch })
    $owners = @($ownerEntries | ForEach-Object { $_.pkg } | Select-Object -Unique | Sort-Object)
    $patchers = @($kv.Value | Where-Object { $_.patch -and $_.tr } | ForEach-Object { $_.pkg } | Where-Object { $owners -notcontains $_ } | Select-Object -Unique | Sort-Object)
    $ens = @($ownerEntries | ForEach-Object { [string]$_.en } | Select-Object -Unique)
    $shared = $owners.Count -ge 2 -and $ens.Count -eq 1
    $beaten = @{}   # owner -> owners whose text wins over it (its translation is then loaded only without them)
    if ($owners.Count -ge 2 -and -not $shared) {
        $res = @{}; foreach ($ow in $owners) { $res[$ow] = New-Object System.Collections.Generic.List[string]; $beaten[$ow] = New-Object System.Collections.Generic.List[string] }
        for ($i = 0; $i -lt $owners.Count; $i++) {
            for ($j = $i + 1; $j -lt $owners.Count; $j++) {
                $a = $owners[$i]; $b = $owners[$j]
                $wr = Get-Winner $a $b
                if (-not $wr) { $res[$a].Add("à décider face à $b"); $res[$b].Add("à décider face à $a"); $diffStats.open++ }
                elseif ($wr.excl) { $res[$a].Add("exclusif avec $b"); $res[$b].Add("exclusif avec $a"); $diffStats.excl++ }
                else { $res[$wr.w].Add("gagne face à $($wr.l) ($($wr.why))"); $res[$wr.l].Add("perd face à $($wr.w) ($($wr.why))"); $beaten[$wr.l].Add($wr.w); $diffStats.won++ }
            }
        }
        foreach ($e in ($ownerEntries | Sort-Object { $_.pkg })) {
            $diffRows += [pscustomobject]@{ cle = $key; type = $type; mod = $e.pkg; nom = $nameOf[$e.pkg]; famille = $famOf[$e.pkg]; resolution = ($res[$e.pkg] -join ' ; '); texte_en = $e.en; traduction = $e.val; liste = $(if ($e.en -match ' \| ') { 'oui' } else { '' }) }
        }
        # a translated owner beaten by another one: loaded only when the winners are not active
        if ($patchers.Count -eq 0) {
            foreach ($e in ($ownerEntries | Where-Object { $_.tr })) {
                $ws = @($beaten[$e.pkg] | Select-Object -Unique | Sort-Object)
                if ($ws.Count -eq 0) { continue }
                $lbl = "$($e.pkg) sans $($ws -join ' + ')"
                $plan["$($e.pkg)|$type|$key"] = @{ fams = @($famOf[$e.pkg]); folder = (Get-Short $lbl); label = $lbl; any = $e.pkg; all = $null; not = ($ws -join ',') }
            }
        }
    }
    if ($shared) {
        $trOwners = @($ownerEntries | Where-Object { $_.tr } | Sort-Object { $_.pkg })
        if ($trOwners.Count -gt 0) {
            $sharedKeys++
            $best = $trOwners | Group-Object { $_.val } | Sort-Object @{ e = { $_.Count }; Descending = $true } | Select-Object -First 1
            $chosen = $best.Group[0]
            if (@($trOwners | ForEach-Object { $_.val } | Select-Object -Unique).Count -gt 1) {
                $harmonize += [pscustomobject]@{ cle = "$type/$key"; texte_en = $ens[0]; retenu = "$($chosen.val) ($($chosen.pkg))"; autres = (($trOwners | Where-Object { $_.val -ne $chosen.val } | ForEach-Object { "$($_.val) ($($_.pkg))" }) -join ' / ') }
            }
            $lbl = "commun $($owners -join ' + ')" + $(if ($patchers.Count) { " sans $($patchers -join ' + ')" } else { '' })
            # fixed order (by name): all keys of one folder get the same conditions in each family
            $fams = @($owners | ForEach-Object { $famOf[$_] }) | Select-Object -Unique | Sort-Object
            $plan["$($chosen.pkg)|$type|$key"] = @{ fams = @($fams); folder = (Get-Short $lbl); label = $lbl; any = ($owners -join ','); all = $null; not = ($patchers -join ',') }
            foreach ($o in $trOwners) { if ($o.pkg -ne $chosen.pkg) { $plan["$($o.pkg)|$type|$key"] = @{ drop = $true } } }
        }
    }
    if ($owners.Count -eq 0 -or $patchers.Count -eq 0) { continue }
    $conflicts++
    $o = $owners[0]
    if (-not $shared) {
        foreach ($ow in $owners) {
            $nots = @(@($patchers) + @(if ($beaten.ContainsKey($ow)) { $beaten[$ow] }) | Select-Object -Unique)
            $lbl = "$ow sans $($nots -join ' + ')"
            $plan["$ow|$type|$key"] = @{ fams = @($famOf[$ow]); folder = (Get-Short $lbl); label = $lbl; any = $ow; all = $null; not = ($nots -join ',') }
        }
    }
    foreach ($p in $patchers) {
        $lbl = "$o avec $p"
        $fams = @($famOf[$o], $famOf[$p]) | Select-Object -Unique
        $plan["$p|$type|$key"] = @{ fams = @($fams); folder = (Get-Short $lbl); label = $lbl; any = ($owners -join ','); all = $p; not = $null }
    }
}

# Defs removed by another mod (Inventaire\Defs_retirees.csv: packageId;type;defName;retire_par;source), e.g. MSE2
# removes EPOE parts and maps their old defNames to vanilla defs (BackCompatibility: AdvancedPowerArm -> BionicArm):
# the game would then apply the EPOE translation to the vanilla def. The keys of these defs are loaded only when
# the remover is not active ("O sans P"); an entry already split for another reason gets the remover added.
$removed = @{}   # "pkg|Type|defName" -> remover packageIds
$remFile = Join-Path $root 'Inventaire\Defs_retirees.csv'
if (Test-Path $remFile) {
    foreach ($r in Import-Csv $remFile -Delimiter ';' -Encoding UTF8) {
        $rk = "$($r.packageId.ToLowerInvariant())|$($r.type)|$($r.defName)"
        if (-not $removed.ContainsKey($rk)) { $removed[$rk] = New-Object System.Collections.Generic.List[string] }
        $removed[$rk].Add($r.retire_par.ToLowerInvariant())
    }
}
$removedKeys = 0
if ($removed.Count) {
    foreach ($kv in $index.GetEnumerator()) {
        $type, $key = $kv.Key -split '\|', 2
        $defName = ($key -split '\.', 2)[0]
        foreach ($epkg in @($kv.Value | Where-Object { $_.tr } | ForEach-Object { $_.pkg } | Select-Object -Unique)) { $e = @{ pkg = $epkg }
            $rems = $removed["$($e.pkg)|$type|$defName"]
            if (-not $rems) { continue }
            $pk = "$($e.pkg)|$type|$key"
            $old = $plan[$pk]
            if ($old -and $old.drop) { continue }
            # shared with the remover itself (same def in both mods): the text exists whatever is active
            if ($old -and @($old.any -split ',' | Where-Object { $rems -contains $_ }).Count) { continue }
            $removedKeys++
            if ($old) {
                $nots = @(@($old.not -split ',' | Where-Object { $_ }) + @($rems) | Select-Object -Unique)
                $lbl = "$($old.label) sans $($rems -join ' + ')"
                $plan[$pk] = @{ fams = $old.fams; folder = (Get-Short $lbl); label = $lbl; any = $old.any; all = $old.all; not = ($nots -join ',') }
            } else {
                $lbl = "$($e.pkg) sans $($rems -join ' + ')"
                $plan[$pk] = @{ fams = @($famOf[$e.pkg]); folder = (Get-Short $lbl); label = $lbl; any = $e.pkg; all = $null; not = ($rems -join ',') }
            }
        }
    }
}

# Conditional variants (extractor: <OutRoot>\<O>\Variantes\<X>\Languages\French, the text of O's key when the mod X is
# active, e.g. Combat Extended): the base translation of such a key goes to "O sans X1 + X2" (IfModNotActive), and each
# distinct translated variant text to "O avec X…" (IfModActive="<the X with this text>" IfModActiveAll="O": any of them,
# and O). Variants with different texts for one key exclude each other in order (IfModNotActive = the X of the earlier
# texts), so the key is loaded once whatever mods are active. Variant entries still at TODO are ignored (the base text
# stays). A key already split for another reason (patched, shared, removed def) keeps that split and its variants are
# skipped (warning).
$variantEntries = New-Object System.Collections.Generic.List[object]   # @{ b = bucket; rel; el; lead }
$variantKeys = 0; $variantSkipped = 0
foreach ($fam in $families) {
    foreach ($m in $fam.mods) {
        $pkg = $m.packageId.ToLowerInvariant()
        $vroot = Join-Path $OutRoot "$pkg\Variantes"
        if (-not (Test-Path $vroot)) { continue }
        $byKey = @{}   # "Type|key" -> list of @{ x; val; rel; el; lead }
        foreach ($xd in Get-ChildItem $vroot -Directory) {
            $x = $xd.Name.ToLowerInvariant()
            $vl = Join-Path $xd.FullName 'Languages\French'
            if (-not (Test-Path $vl)) { continue }
            foreach ($f in Get-ChildItem $vl -Recurse -Filter *.xml) {
                $rel = $f.FullName.Substring($vl.Length).TrimStart('\')
                $type = Get-DefType $rel
                if (-not $type) { continue }
                $doc = New-Object System.Xml.XmlDocument; $doc.PreserveWhitespace = $true
                try { $doc.Load($f.FullName) } catch { continue }
                foreach ($el in @($doc.DocumentElement.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })) {
                    if (Test-Todo $el) { continue }
                    $lead = New-Object System.Collections.Generic.List[System.Xml.XmlNode]
                    $prev = $el.PreviousSibling
                    while ($prev -ne $null -and ($prev.NodeType -eq 'Comment' -or $prev.NodeType -eq 'Whitespace' -or $prev.NodeType -eq 'SignificantWhitespace')) { $lead.Insert(0, $prev); $prev = $prev.PreviousSibling }
                    $k = "$type|$(Get-Key $el)"
                    if (-not $byKey.ContainsKey($k)) { $byKey[$k] = New-Object System.Collections.Generic.List[object] }
                    $byKey[$k].Add(@{ x = $x; val = (Get-ValueNode $el).InnerXml.Trim(); rel = $rel; el = $el; lead = $lead })
                }
            }
        }
        foreach ($kv in $byKey.GetEnumerator()) {
            $pk = "$pkg|$($kv.Key)"
            # already in an "O sans P" folder (def removed or text patched by P): combined, P is excluded on both sides;
            # other splits (shared key "commun O1 + O2", "O avec P") cannot be combined with LoadFolders attributes
            $old = $plan[$pk]
            $baseNot = @()
            if ($old) {
                if ($old.drop -or $old.all -or $old.any -ne $pkg) { $variantSkipped++; Write-Warning "Variante ignorée (clé déjà répartie : $(if ($old.drop) { 'commune' } else { $old.label })) : $pkg $($kv.Key)"; continue }
                $baseNot = @($old.not -split ',' | Where-Object { $_ })
            }
            $variantKeys++
            $xs = @($kv.Value | ForEach-Object { $_.x } | Select-Object -Unique | Sort-Object)
            $nots = @(@($baseNot) + @($xs) | Select-Object -Unique)
            $lbl = "$pkg sans $($nots -join ' + ')"
            $plan[$pk] = @{ fams = @($famOf[$pkg]); folder = (Get-Short $lbl); label = $lbl; any = $pkg; all = $null; not = ($nots -join ',') }
            $earlier = @($baseNot)
            foreach ($g in ($kv.Value | Sort-Object { $_.x } | Group-Object { $_.val })) {
                $gx = @($g.Group | ForEach-Object { $_.x } | Select-Object -Unique | Sort-Object)
                $glbl = "$pkg avec $($gx -join ' + ')" + $(if ($earlier.Count) { " sans $($earlier -join ' + ')" } else { '' })
                $b = @{ fams = @($famOf[$pkg]); folder = (Get-Short $glbl); label = $glbl; any = ($gx -join ','); all = $pkg; not = ($earlier -join ',') }
                $e = $g.Group[0]
                $variantEntries.Add(@{ b = $b; rel = $e.rel; el = $e.el; lead = $e.lead })
                $earlier += $gx
            }
        }
    }
}

# ---------- 2. copy, splitting the planned entries out ----------
$buckets = @{}   # fam -> folder -> @{ any; all; not; files = @{ rel -> XmlDocument } }
function New-LangDoc() {
    $d = New-Object System.Xml.XmlDocument; $d.PreserveWhitespace = $true
    $d.LoadXml("<?xml version=`"1.0`" encoding=`"utf-8`"?>`r`n<LanguageData>`r`n</LanguageData>")
    return $d
}
function Save-Doc($doc, [string]$dst) {
    New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
    $ws = New-Object System.Xml.XmlWriterSettings
    $ws.Encoding = $utf8; $ws.Indent = $false; $ws.NewLineChars = "`r`n"
    $w = [System.Xml.XmlWriter]::Create($dst, $ws)
    try { $doc.Save($w) } finally { $w.Dispose() }
}

# Removes untranslated entries (and the comments right above them), moves planned entries to their
# bucket, writes the rest. Returns kept / dropped / moved counts.
function Filter-File([string]$src, [string]$rel, [string]$pkg, [string]$trDir) {
    $doc = New-Object System.Xml.XmlDocument
    $doc.PreserveWhitespace = $true
    $doc.Load($src)
    $kept = 0; $dropped = 0; $moved = 0; $dup = 0
    $rootEl = $doc.DocumentElement
    $type = Get-DefType $rel
    if (-not $type -and $rel -like 'Keyed\*') { $type = 'Keyed' }   # Keyed keys are split too (index above)
    foreach ($el in @($rootEl.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })) {
        # comments / whitespace belonging to this entry
        $lead = New-Object System.Collections.Generic.List[System.Xml.XmlNode]
        $prev = $el.PreviousSibling
        while ($prev -ne $null -and ($prev.NodeType -eq 'Comment' -or $prev.NodeType -eq 'Whitespace' -or $prev.NodeType -eq 'SignificantWhitespace')) { $lead.Insert(0, $prev); $prev = $prev.PreviousSibling }
        if (Test-Todo $el) {
            foreach ($n in $lead) { $rootEl.RemoveChild($n) | Out-Null }
            $rootEl.RemoveChild($el) | Out-Null
            $dropped++; continue
        }
        $b = if ($type) { $plan["$pkg|$type|$(Get-Key $el)"] } else { $null }
        if ($b -and $b.drop) {
            # same key and same English in another mod: its translation goes to the shared folder
            foreach ($n in $lead) { $rootEl.RemoveChild($n) | Out-Null }
            $rootEl.RemoveChild($el) | Out-Null
            $dup++; continue
        }
        if ($b) {
            $before = @()
            foreach ($fam in $b.fams) {
                if (-not $buckets.ContainsKey($fam)) { $buckets[$fam] = @{} }
                if (-not $buckets[$fam].ContainsKey($b.folder)) {
                    $not = @(@($b.not -split ',' | Where-Object { $_ }) + $before) -join ','
                    $buckets[$fam][$b.folder] = @{ label = $b.label; any = $b.any; all = $b.all; not = $not; files = @{} }
                }
                $files = $buckets[$fam][$b.folder].files
                $brel = Get-UniqueRel $rel $b.folder
                if (-not $files.ContainsKey($brel)) { $files[$brel] = New-LangDoc }
                $bd = $files[$brel]
                foreach ($n in $lead) { if ($n.NodeType -eq 'Comment') { [void]$bd.DocumentElement.AppendChild($bd.CreateTextNode("`r`n  ")); [void]$bd.DocumentElement.AppendChild($bd.ImportNode($n, $true)) } }
                [void]$bd.DocumentElement.AppendChild($bd.CreateTextNode("`r`n  "))
                [void]$bd.DocumentElement.AppendChild($bd.ImportNode($el, $true))
                $before += $packOf[$fam]
            }
            foreach ($n in $lead) { $rootEl.RemoveChild($n) | Out-Null }
            $rootEl.RemoveChild($el) | Out-Null
            $moved++; continue
        }
        $kept++
    }
    $h = Get-Short $pkg
    if ($kept -gt 0 -and -not $WhatIf -and (Test-Selected $pkg)) { Save-Doc $doc (Join-Path $trDir "$h\Languages\French\$(Get-UniqueRel $rel $h)") }
    return @($kept, $dropped, $moved, $dup)
}

$summary = @()
$activeOf = @{}
foreach ($fam in $families) {
    $famDir = Join-Path $root $fam.folder
    $trDir = Join-Path $famDir $TrRoot
    if (-not $WhatIf) {
        if ($onlySet.Count -eq 0) {
            foreach ($old in @($trDir, (Join-Path $famDir 'Translations'))) { if (Test-Path $old) { Remove-Item $old -Recurse -Force } }
        } else {
            # -Only: clear just the folders of the selected mods
            foreach ($m in $fam.mods) {
                $old = Join-Path $trDir (Get-Short $m.packageId.ToLowerInvariant())
                if ((Test-Selected $m.packageId) -and (Test-Path $old)) { Remove-Item $old -Recurse -Force }
            }
        }
        New-Item -ItemType Directory -Force (Join-Path $famDir 'About') | Out-Null
    }
    $active = @()
    $famStrings = @{}
    foreach ($m in $fam.mods) {
        $pkg = $m.packageId.ToLowerInvariant()
        $srcLang = Join-Path $OutRoot "$pkg\Languages\French"
        $kept = 0; $dropped = 0; $moved = 0; $dup = 0
        if (Test-Path $srcLang) {
            foreach ($f in Get-ChildItem $srcLang -Recurse -Filter *.xml) {
                $rel = $f.FullName.Substring($srcLang.Length).TrimStart('\')
                # texts of the patch by English text (TextPatches): written into the patch below, not read by the game as Keyed
                if ($rel -eq 'Keyed\DFP_TextPatch.xml') { continue }
                $r = Filter-File $f.FullName $rel $pkg $trDir
                $kept += $r[0]; $dropped += $r[1]; $moved += $r[2]; $dup += $r[3]
            }
        } else { Write-Warning "No extractor output for $($m.packageId)" }
        # translated images, same relative path as in the mod (see .DESCRIPTION)
        $tex = 0
        $srcTex = Join-Path $OutRoot "$pkg\Textures"
        if (Test-Path $srcTex) {
            foreach ($f in Get-ChildItem $srcTex -Recurse -File | Where-Object { $_.Extension -in '.png', '.dds' }) {
                $rel = $f.FullName.Substring($srcTex.Length).TrimStart('\')
                if (-not $WhatIf -and (Test-Selected $pkg)) {
                    $dst = Join-Path $trDir "$(Get-Short $pkg)\Textures\$rel"
                    New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
                    Copy-Item -LiteralPath $f.FullName -Destination $dst -Force
                }
                $tex++
            }
        }
        # patch by English text (TextPatches, list elements without handle added by a patch): each {{key}} replaced by the
        # translation of Keyed\DFP_TextPatch.xml, operations still at the placeholder left out
        $srcPat = Join-Path $OutRoot "$pkg\Patches"
        $tpOps = 0
        $tpSrc = Join-Path $srcPat 'DFP_TextPatch.xml'
        $tpKeyed = Join-Path $srcLang 'Keyed\DFP_TextPatch.xml'
        if ((Test-Path $tpSrc) -and (Test-Path $tpKeyed)) {
            # tp* names: PowerShell variables ignore case and this runs inside the loop on $m (the mods)
            $tpTr = @{}
            $tpKx = New-Object System.Xml.XmlDocument; $tpKx.Load($tpKeyed)
            foreach ($tpEl in $tpKx.DocumentElement.ChildNodes) {
                if ($tpEl.NodeType -ne 'Element') { continue }
                if ($tpEl.InnerText.Trim() -ne $Placeholder -and $tpEl.InnerText.Trim() -ne '') { $tpTr[$tpEl.Name] = $tpEl.InnerXml.Trim() }
            }
            $tpPx = New-Object System.Xml.XmlDocument; $tpPx.PreserveWhitespace = $true; $tpPx.Load($tpSrc)
            foreach ($tpOp in @($tpPx.DocumentElement.SelectNodes('Operation'))) {
                $tpV = $tpOp.SelectSingleNode('value')
                $tpM = [regex]::Match($tpV.InnerXml, '\{\{([^}]+)\}\}')
                if ($tpM.Success -and $tpTr.ContainsKey($tpM.Groups[1].Value)) {
                    $tpV.InnerXml = $tpV.InnerXml.Replace($tpM.Value, $tpTr[$tpM.Groups[1].Value]); $tpOps++
                } else { [void]$tpOp.ParentNode.RemoveChild($tpOp) }
            }
            if ($tpOps -gt 0 -and -not $WhatIf -and (Test-Selected $pkg)) {
                $tpDst = Join-Path $trDir "$(Get-Short $pkg)\Patches\$(Get-Short $pkg)\DFP_TextPatch.xml"
                New-Item -ItemType Directory -Force (Split-Path $tpDst) | Out-Null
                $tpWs = New-Object System.Xml.XmlWriterSettings; $tpWs.Encoding = New-Object System.Text.UTF8Encoding($true)
                $tpW = [System.Xml.XmlWriter]::Create($tpDst, $tpWs); $tpPx.Save($tpW); $tpW.Close()
            }
        }
        # other patches (tKey of XML Extensions menus): only useful with translated Keyed entries
        if ($kept -gt 0 -and (Test-Path $srcPat) -and -not $WhatIf -and (Test-Selected $pkg)) {
            foreach ($f in Get-ChildItem $srcPat -File -Filter *.xml | Where-Object { $_.Name -ne 'DFP_TextPatch.xml' }) {
                $dst = Join-Path $trDir "$(Get-Short $pkg)\Patches\$(Get-Short $pkg)\$($f.Name)"
                New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
                Copy-Item -LiteralPath $f.FullName -Destination $dst -Force
            }
        }
        # word files (Strings\**\*.txt): copied at the same relative path (the game looks them up by that path, in the
        # active language first); only files with no line left at the placeholder, else the English list stays in use
        $txt = 0; $txtTodo = 0
        $srcStr = Join-Path $srcLang 'Strings'
        if (Test-Path $srcStr) {
            foreach ($f in Get-ChildItem $srcStr -Recurse -File -Filter *.txt) {
                $rel = $f.FullName.Substring($srcStr.Length).TrimStart('\')
                $todoLine = @(Get-Content -LiteralPath $f.FullName -Encoding UTF8 | Where-Object { $_.Trim() -notlike '//*' -and ($_ -split '//')[0].Trim() -eq $Placeholder }).Count
                if ($todoLine -gt 0) { $txtTodo++; continue }
                # one family = one game mod: the same relative path is loaded only once per mod
                if ($famStrings.ContainsKey($rel)) { Write-Warning "Fichier de mots $rel fourni par $($famStrings[$rel]) et $($m.packageId) dans $($fam.folder) : seul le premier sera lu par le jeu"; continue }
                $famStrings[$rel] = $m.packageId
                if (-not $WhatIf -and (Test-Selected $pkg)) {
                    $dst = Join-Path $trDir "$(Get-Short $pkg)\Languages\French\Strings\$rel"
                    New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
                    Copy-Item -LiteralPath $f.FullName -Destination $dst -Force
                }
                $txt++
            }
        }
        if ($kept -gt 0 -or $tex -gt 0 -or $txt -gt 0 -or $tpOps -gt 0) { $active += $m.packageId }
        $summary += [pscustomobject]@{ Mod = $fam.folder; PackageId = $m.packageId; Translated = $kept + $moved + $dup; Todo = $dropped; Conditional = $moved; Shared = $dup; Images = $tex; WordFiles = $txt; WordFilesTodo = $txtTodo }
    }
    $activeOf[$fam.folder] = $active
}

# variant texts ("O avec X") into their conditional folders
foreach ($v in $variantEntries) {
    $b = $v.b
    foreach ($fam in $b.fams) {
        if (-not $buckets.ContainsKey($fam)) { $buckets[$fam] = @{} }
        if (-not $buckets[$fam].ContainsKey($b.folder)) { $buckets[$fam][$b.folder] = @{ label = $b.label; any = $b.any; all = $b.all; not = $b.not; files = @{} } }
        $files = $buckets[$fam][$b.folder].files
        $brel = Get-UniqueRel $v.rel $b.folder
        if (-not $files.ContainsKey($brel)) { $files[$brel] = New-LangDoc }
        $bd = $files[$brel]
        foreach ($n in $v.lead) {
            # the "Variante : …" header comment of the extractor file is not part of the entry
            if ($n.NodeType -eq 'Comment' -and -not $n.Value.Trim().StartsWith('Variante :')) { [void]$bd.DocumentElement.AppendChild($bd.CreateTextNode("`r`n  ")); [void]$bd.DocumentElement.AppendChild($bd.ImportNode($n, $true)) }
        }
        [void]$bd.DocumentElement.AppendChild($bd.CreateTextNode("`r`n  "))
        [void]$bd.DocumentElement.AppendChild($bd.ImportNode($v.el, $true))
    }
}

if (-not $WhatIf) {
    foreach ($fam in $families) {
        $famDir = Join-Path $root $fam.folder
        $trDir = Join-Path $famDir $TrRoot
        $fb = if ($buckets.ContainsKey($fam.folder)) { $buckets[$fam.folder] } else { @{} }
        if ($onlySet.Count -gt 0) {
            # -Only: touch only the families holding a selected mod or a conditional folder involving one
            $touched = @($fam.mods | Where-Object { Test-Selected $_.packageId }).Count -gt 0
            foreach ($folder in $fb.Keys) { if (Test-BucketSelected $fb[$folder]) { $touched = $true } }
            if (-not $touched) { continue }
        }
        foreach ($folder in $fb.Keys) {
            if (-not (Test-BucketSelected $fb[$folder])) { continue }
            if ($onlySet.Count -gt 0) { $old = Join-Path $trDir $folder; if (Test-Path $old) { Remove-Item $old -Recurse -Force } }
            foreach ($rel in $fb[$folder].files.Keys) { Save-Doc $fb[$folder].files[$rel] (Join-Path $trDir "$folder\Languages\French\$rel") }
        }

        # LoadFolders.xml
        $lf = New-Object System.Text.StringBuilder
        [void]$lf.AppendLine('<?xml version="1.0" encoding="utf-8"?>')
        [void]$lf.AppendLine('<loadFolders>')
        # blocks of the other game versions, kept verbatim (frozen translations)
        $others = Get-OtherVersionBlocks $famDir
        foreach ($v in @($others.Keys | Where-Object { [version]$_ -lt [version]$GameVersion } | Sort-Object { [version]$_ })) { [void]$lf.AppendLine($others[$v]) }
        [void]$lf.AppendLine("  <v$GameVersion>")
        foreach ($id in $activeOf[$fam.folder]) {
            [void]$lf.AppendLine("    <!-- $(Esc $id) -->")
            [void]$lf.AppendLine("    <li IfModActive=`"$(Esc $id)`">$TrUrl/$(Get-Short $id.ToLowerInvariant())</li>")
        }
        foreach ($folder in ($fb.Keys | Sort-Object)) {
            $b = $fb[$folder]
            $attrs = "IfModActive=`"$(Esc $b.any)`""
            if ($b.all) { $attrs += " IfModActiveAll=`"$(Esc $b.all)`"" }
            if ($b.not) { $attrs += " IfModNotActive=`"$(Esc $b.not)`"" }
            [void]$lf.AppendLine("    <!-- $(Esc $b.label) -->")
            [void]$lf.AppendLine("    <li $attrs>$TrUrl/$folder</li>")
        }
        [void]$lf.AppendLine("  </v$GameVersion>")
        foreach ($v in @($others.Keys | Where-Object { [version]$_ -gt [version]$GameVersion } | Sort-Object { [version]$_ })) { [void]$lf.AppendLine($others[$v]) }
        [void]$lf.AppendLine('</loadFolders>')
        [System.IO.File]::WriteAllText((Join-Path $famDir 'LoadFolders.xml'), $lf.ToString(), $utf8)

        Write-FamilyMeta $fam $famDir
    }
}

$summary | Where-Object { $_.Translated -gt 0 -or $_.Todo -gt 0 -or $_.Images -gt 0 } | Format-Table -AutoSize
$t = ($summary | Measure-Object Translated -Sum).Sum
$img = ($summary | Measure-Object Images -Sum).Sum
Write-Host "Translated images copied: $img ($(@($summary | Where-Object { $_.Images -gt 0 }).Count) mods)" -ForegroundColor Cyan
$wf = ($summary | Measure-Object WordFiles -Sum).Sum; $wft = ($summary | Measure-Object WordFilesTodo -Sum).Sum
Write-Host "Word files (Strings) copied: $wf ; still with TODO lines (not copied, English kept): $wft" -ForegroundColor Cyan
$d = ($summary | Measure-Object Todo -Sum).Sum
$c = ($summary | Measure-Object Conditional -Sum).Sum
Write-Host "Translated entries: $t   Still TODO (not copied): $d" -ForegroundColor Cyan
Write-Host "Keys patched by another mod: $conflicts (entries in conditional folders: $c)" -ForegroundColor Cyan
Write-Host "Keys of defs removed by another mod (Inventaire\Defs_retirees.csv): $removedKeys" -ForegroundColor Cyan
Write-Host "Keys with conditional variants (out\<id>\Variantes): $variantKeys ($($variantEntries.Count) variant texts) ; skipped (key already split): $variantSkipped" -ForegroundColor Cyan
$diffKeys = @($diffRows | ForEach-Object { "$($_.type)|$($_.cle)" } | Select-Object -Unique).Count
Write-Host "Keys defined by several mods with the same English: $sharedKeys translated, in shared folders ($($harmonize.Count) with different French)" -ForegroundColor Cyan
Write-Host "Keys defined by several mods with different English: $diffKeys (see Inventaire\Cles_texte_anglais_different.csv) - mod pairs: $($diffStats.won) settled (priority or load order), $($diffStats.excl) mutually exclusive, $($diffStats.open) undecided" -ForegroundColor Cyan
if (-not $WhatIf) {
    $diffRows | Sort-Object type, cle, mod | Export-Csv (Join-Path $root 'Inventaire\Cles_texte_anglais_different.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
    $harmonize | Sort-Object cle | Export-Csv (Join-Path $root 'Inventaire\Cles_communes_a_harmoniser.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
}
if ($WhatIf) { Write-Host '(dry run, nothing was written)' -ForegroundColor Yellow }
if ($onlySet.Count -gt 0) { Write-Host "(-Only : seuls $(@($onlySet.Keys) -join ', ') ont été recopiés ; LoadFolders.xml et About.xml régénérés pour leurs familles)" -ForegroundColor Yellow }
