<#
.SYNOPSIS
    Copies the finished French translations from TranslationExtractTool\out into the pack's mods,
    then regenerates each mod's LoadFolders.xml and About\About.xml.

.DESCRIPTION
    For every mod listed in Families.json, reads
        <OutRoot>\<packageId>\Languages\French
    and writes the translated entries to
        <family folder>\Translations\<packageId>\Languages\French\DefInjected\<Type>\<packageId>\<file>
        <family folder>\Translations\<packageId>\Languages\French\Keyed\<packageId>\<file>

    Entries still set to the placeholder (TODO) are NOT copied (with their comments), so an
    untranslated entry never replaces the English text in game. Files left with no entry are skipped.
    A mod folder only gets a LoadFolders line (IfModActive="<packageId>") when it has at least one
    translated entry. Re-running rebuilds everything from OutRoot (the destination is cleared first).

    Unique file paths: a family is ONE RimWorld mod, and the game loads a given relative file path
    only once per mod (LoadedLanguage.TryRegisterFileIfNew), whatever the load folder. Each load folder
    therefore writes its files under a sub-folder named after itself (the game reads DefInjected\<Type>
    and Keyed recursively), so two translated mods never hide each other's files.

    Keys patched by another mod: when the mod that owns a def (O) and a mod whose patch changes that
    text (P, extractor file Patches_*.xml) both have a translation for the same key, the key would be
    loaded twice (the last one wins for a text, a list throws and drops the rest of the file). Instead:
      - O's translation goes to Translations\<O>-sans-<P>   IfModActive="O" IfModNotActive="P"
      - P's translation goes to Translations\<O>-avec-<P>   IfModActive="O" IfModActiveAll="P"
        (in O's family, next to the text it replaces)
    so the text matching the player's active mods is loaded, and only once.

    Reads only OutRoot; writes only inside this pack folder.

.PARAMETER OutRoot
    Folder holding the extractor output. Default: ..\TranslationExtractTool\out

.PARAMETER Placeholder
    Placeholder used by the extractor (default TODO).

.PARAMETER WhatIf
    Prints the counts without writing anything.

.EXAMPLE
    .\Sync-Translations.ps1 -WhatIf
    .\Sync-Translations.ps1
#>
[CmdletBinding()]
param(
    [string]$OutRoot,
    [string]$Placeholder = 'TODO',
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutRoot) { $OutRoot = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool\out' }
$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$utf8 = New-Object System.Text.UTF8Encoding($false)
$descFr = Get-Content (Join-Path $root 'Descriptions.fr.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$wsFile = Join-Path $root 'WorkshopIds.json'
$wsIds = if (Test-Path $wsFile) { Get-Content $wsFile -Raw -Encoding UTF8 | ConvertFrom-Json } else { $null }
function Get-WorkshopUrl([string]$packageId) {
    if (-not $wsIds) { return $null }
    $p = $wsIds.PSObject.Properties[$packageId.ToLowerInvariant()]
    if ($p) { return "https://steamcommunity.com/sharedfiles/filedetails/?id=$($p.Value)" } else { return $null }
}

function Esc([string]$s) { $s.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;').Replace('"', '&quot;') }

function Test-Todo($el) {
    $lis = @($el.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
    if ($lis.Count -gt 0) { return @($lis | Where-Object { $_.InnerText.Trim() -eq $Placeholder }).Count -gt 0 }
    return ($el.InnerText.Trim() -eq $Placeholder) -or ($el.InnerText.Trim() -eq '')
}

# "DefInjected\GeneDef\X.xml" -> type folder ("GeneDef"), or $null for Keyed and others
function Get-DefType([string]$rel) { $p = $rel -split '\\'; if ($p[0] -eq 'DefInjected' -and $p.Count -ge 3) { $p[1] } else { $null } }

# path under Languages\French, with the load folder's own sub-folder inserted (unique relative path)
function Get-UniqueRel([string]$rel, [string]$sub) {
    $p = [System.Collections.Generic.List[string]]($rel -split '\\')
    $at = if ($p[0] -eq 'DefInjected' -and $p.Count -ge 3) { 2 } else { 1 }
    $p.Insert($at, $sub)
    return ($p -join '\')
}

# ---------- 1. index of translated DefInjected keys, to find keys patched by another mod ----------
$famOf = @{}
foreach ($fam in $families) { foreach ($m in $fam.mods) { $famOf[$m.packageId.ToLowerInvariant()] = $fam.folder } }
$index = @{}   # "Type|key" -> list of @{ pkg; patch }
foreach ($fam in $families) {
    foreach ($m in $fam.mods) {
        $pkg = $m.packageId.ToLowerInvariant()
        $di = Join-Path $OutRoot "$pkg\Languages\French\DefInjected"
        if (-not (Test-Path $di)) { continue }
        foreach ($f in Get-ChildItem $di -Recurse -Filter *.xml) {
            $doc = New-Object System.Xml.XmlDocument
            try { $doc.Load($f.FullName) } catch { continue }
            $type = $f.Directory.Name
            foreach ($el in @($doc.DocumentElement.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })) {
                if (Test-Todo $el) { continue }
                $k = "$type|$($el.Name)"
                if (-not $index.ContainsKey($k)) { $index[$k] = New-Object System.Collections.Generic.List[object] }
                $index[$k].Add(@{ pkg = $pkg; patch = $f.Name.StartsWith('Patches_') })
            }
        }
    }
}
# plan: "pkg|Type|key" -> bucket (family, load folder, conditions)
$plan = @{}
$conflicts = 0
foreach ($kv in $index.GetEnumerator()) {
    $owners = @($kv.Value | Where-Object { -not $_.patch } | ForEach-Object { $_.pkg } | Select-Object -Unique)
    $patchers = @($kv.Value | Where-Object { $_.patch } | ForEach-Object { $_.pkg } | Where-Object { $owners -notcontains $_ } | Select-Object -Unique | Sort-Object)
    if ($owners.Count -eq 0 -or $patchers.Count -eq 0) { continue }
    $conflicts++
    $type, $key = $kv.Key -split '\|', 2
    $o = $owners[0]
    foreach ($ow in $owners) {
        $plan["$ow|$type|$key"] = @{ fam = $famOf[$ow]; folder = "$ow-sans-$($patchers -join '+')"; any = $ow; all = $null; not = ($patchers -join ',') }
    }
    foreach ($p in $patchers) {
        $plan["$p|$type|$key"] = @{ fam = $famOf[$o]; folder = "$o-avec-$p"; any = ($owners -join ','); all = $p; not = $null }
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
    $kept = 0; $dropped = 0; $moved = 0
    $rootEl = $doc.DocumentElement
    $type = Get-DefType $rel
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
        $b = if ($type) { $plan["$pkg|$type|$($el.Name)"] } else { $null }
        if ($b) {
            if (-not $buckets.ContainsKey($b.fam)) { $buckets[$b.fam] = @{} }
            if (-not $buckets[$b.fam].ContainsKey($b.folder)) { $buckets[$b.fam][$b.folder] = @{ any = $b.any; all = $b.all; not = $b.not; files = @{} } }
            $files = $buckets[$b.fam][$b.folder].files
            $brel = Get-UniqueRel $rel $b.folder
            if (-not $files.ContainsKey($brel)) { $files[$brel] = New-LangDoc }
            $bd = $files[$brel]
            foreach ($n in $lead) { if ($n.NodeType -eq 'Comment') { [void]$bd.DocumentElement.AppendChild($bd.CreateTextNode("`r`n  ")); [void]$bd.DocumentElement.AppendChild($bd.ImportNode($n, $true)) } ; $rootEl.RemoveChild($n) | Out-Null }
            [void]$bd.DocumentElement.AppendChild($bd.CreateTextNode("`r`n  "))
            [void]$bd.DocumentElement.AppendChild($bd.ImportNode($el, $true))
            $rootEl.RemoveChild($el) | Out-Null
            $moved++; continue
        }
        $kept++
    }
    if ($kept -gt 0 -and -not $WhatIf) { Save-Doc $doc (Join-Path $trDir "$pkg\Languages\French\$(Get-UniqueRel $rel $pkg)") }
    return @($kept, $dropped, $moved)
}

$summary = @()
$activeOf = @{}
foreach ($fam in $families) {
    $famDir = Join-Path $root $fam.folder
    $trDir = Join-Path $famDir 'Translations'
    if (-not $WhatIf) {
        if (Test-Path $trDir) { Remove-Item $trDir -Recurse -Force }
        New-Item -ItemType Directory -Force (Join-Path $famDir 'About') | Out-Null
    }
    $active = @()
    foreach ($m in $fam.mods) {
        $pkg = $m.packageId.ToLowerInvariant()
        $srcLang = Join-Path $OutRoot "$pkg\Languages\French"
        $kept = 0; $dropped = 0; $moved = 0
        if (Test-Path $srcLang) {
            foreach ($f in Get-ChildItem $srcLang -Recurse -Filter *.xml) {
                $rel = $f.FullName.Substring($srcLang.Length).TrimStart('\')
                $r = Filter-File $f.FullName $rel $pkg $trDir
                $kept += $r[0]; $dropped += $r[1]; $moved += $r[2]
            }
        } else { Write-Warning "No extractor output for $($m.packageId)" }
        if ($kept -gt 0) { $active += $m.packageId }
        $summary += [pscustomobject]@{ Mod = $fam.folder; PackageId = $m.packageId; Translated = $kept + $moved; Todo = $dropped; Conditional = $moved }
    }
    $activeOf[$fam.folder] = $active
}

if (-not $WhatIf) {
    foreach ($fam in $families) {
        $famDir = Join-Path $root $fam.folder
        $trDir = Join-Path $famDir 'Translations'
        $fb = if ($buckets.ContainsKey($fam.folder)) { $buckets[$fam.folder] } else { @{} }
        foreach ($folder in $fb.Keys) { foreach ($rel in $fb[$folder].files.Keys) { Save-Doc $fb[$folder].files[$rel] (Join-Path $trDir "$folder\Languages\French\$rel") } }

        # LoadFolders.xml
        $lf = New-Object System.Text.StringBuilder
        [void]$lf.AppendLine('<?xml version="1.0" encoding="utf-8"?>')
        [void]$lf.AppendLine('<loadFolders>')
        [void]$lf.AppendLine('  <v1.6>')
        foreach ($id in $activeOf[$fam.folder]) { [void]$lf.AppendLine("    <li IfModActive=`"$(Esc $id)`">Translations/$id</li>") }
        foreach ($folder in ($fb.Keys | Sort-Object)) {
            $b = $fb[$folder]
            $attrs = "IfModActive=`"$(Esc $b.any)`""
            if ($b.all) { $attrs += " IfModActiveAll=`"$(Esc $b.all)`"" }
            if ($b.not) { $attrs += " IfModNotActive=`"$(Esc $b.not)`"" }
            [void]$lf.AppendLine("    <li $attrs>Translations/$folder</li>")
        }
        [void]$lf.AppendLine('  </v1.6>')
        [void]$lf.AppendLine('</loadFolders>')
        [System.IO.File]::WriteAllText((Join-Path $famDir 'LoadFolders.xml'), $lf.ToString(), $utf8)

        # About.xml
        $names = ($fam.mods | ForEach-Object { '* ' + $_.name }) -join "`n"
        $summaryFr = [string]$descFr.families.($fam.folder)
        if (-not $summaryFr) { Write-Warning "No French summary for $($fam.folder) in Descriptions.fr.json"; $summaryFr = [string]$fam.summary }
        $desc = "$summaryFr`n`n$($descFr.intro.about)`n`n$($descFr.intro.covered)`n$names"

        # Steam_Description.txt : texte au format Steam (BBCode), a coller dans la description du Workshop.
        # Pas de liens dans About.xml : le jeu n'affiche pas le BBCode et les URL n'y sont pas cliquables.
        $st = New-Object System.Text.StringBuilder
        [void]$st.AppendLine("[h1]$($fam.name -replace 'French translations - ', $descFr.intro.titlePrefix)[/h1]")
        [void]$st.AppendLine($summaryFr)
        [void]$st.AppendLine('')
        [void]$st.AppendLine($descFr.intro.steamNote)
        [void]$st.AppendLine('')
        [void]$st.AppendLine("[b]$($descFr.intro.steamCovered)[/b]")
        [void]$st.AppendLine('[list]')
        foreach ($m in $fam.mods) {
            $u = Get-WorkshopUrl $m.packageId
            if ($u) { [void]$st.AppendLine("[*] [url=$u]$($m.name)[/url]") } else { [void]$st.AppendLine("[*] $($m.name)") }
        }
        [void]$st.AppendLine('[/list]')
        [System.IO.File]::WriteAllText((Join-Path $famDir 'Steam_Description.txt'), $st.ToString(), $utf8)
        $ab = New-Object System.Text.StringBuilder
        [void]$ab.AppendLine('<?xml version="1.0" encoding="utf-8"?>')
        [void]$ab.AppendLine('<ModMetaData>')
        [void]$ab.AppendLine("  <packageId>$(Esc $fam.packageId)</packageId>")
        [void]$ab.AppendLine("  <name>$(Esc $fam.name)</name>")
        [void]$ab.AppendLine('  <author>Dibolic</author>')
        [void]$ab.AppendLine("  <description>$(Esc $desc)</description>")
        [void]$ab.AppendLine('  <supportedVersions>')
        [void]$ab.AppendLine('    <li>1.6</li>')
        [void]$ab.AppendLine('  </supportedVersions>')
        [void]$ab.AppendLine('  <loadAfter>')
        foreach ($m in $fam.mods) { [void]$ab.AppendLine("    <li>$(Esc $m.packageId)</li>") }
        [void]$ab.AppendLine('  </loadAfter>')
        [void]$ab.AppendLine('</ModMetaData>')
        [System.IO.File]::WriteAllText((Join-Path $famDir 'About\About.xml'), $ab.ToString(), $utf8)
    }
}

$summary | Where-Object { $_.Translated -gt 0 -or $_.Todo -gt 0 } | Format-Table -AutoSize
$t = ($summary | Measure-Object Translated -Sum).Sum
$d = ($summary | Measure-Object Todo -Sum).Sum
$c = ($summary | Measure-Object Conditional -Sum).Sum
Write-Host "Translated entries: $t   Still TODO (not copied): $d" -ForegroundColor Cyan
Write-Host "Keys patched by another mod: $conflicts (entries in conditional folders: $c)" -ForegroundColor Cyan
if ($WhatIf) { Write-Host '(dry run, nothing was written)' -ForegroundColor Yellow }
