<#
.SYNOPSIS
    Copies the finished French translations from TranslationExtractTool\out into the pack's mods,
    then regenerates each mod's LoadFolders.xml and About\About.xml.

.DESCRIPTION
    For every mod listed in Families.json, reads
        <OutRoot>\<packageId>\Languages\French
    and writes the translated entries to
        <family folder>\Translations\<packageId>\Languages\French

    Entries still set to the placeholder (TODO) are NOT copied (with their comments), so an
    untranslated entry never replaces the English text in game. Files left with no entry are skipped.
    A mod folder only gets a LoadFolders line (IfModActive="<packageId>") when it has at least one
    translated entry. Re-running rebuilds everything from OutRoot (the destination is cleared first).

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

function Esc([string]$s) { $s.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;') }

# Removes untranslated entries (and the comments right above them). Returns kept / dropped counts.
function Filter-File([string]$src, [string]$dst) {
    $doc = New-Object System.Xml.XmlDocument
    $doc.PreserveWhitespace = $true
    $doc.Load($src)
    $kept = 0; $dropped = 0
    $rootEl = $doc.DocumentElement
    foreach ($el in @($rootEl.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })) {
        $lis = @($el.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
        if ($lis.Count -gt 0) { $todo = @($lis | Where-Object { $_.InnerText.Trim() -eq $Placeholder }).Count -gt 0 }
        else { $todo = ($el.InnerText.Trim() -eq $Placeholder) -or ($el.InnerText.Trim() -eq '') }
        if ($todo) {
            # remove preceding comments / whitespace belonging to this entry
            $prev = $el.PreviousSibling
            while ($prev -ne $null -and ($prev.NodeType -eq 'Comment' -or $prev.NodeType -eq 'Whitespace' -or $prev.NodeType -eq 'SignificantWhitespace')) {
                $p2 = $prev.PreviousSibling
                $rootEl.RemoveChild($prev) | Out-Null
                $prev = $p2
            }
            $rootEl.RemoveChild($el) | Out-Null
            $dropped++
        } else { $kept++ }
    }
    if ($kept -gt 0 -and -not $WhatIf) {
        New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
        $ws = New-Object System.Xml.XmlWriterSettings
        $ws.Encoding = $utf8; $ws.Indent = $false; $ws.NewLineChars = "`r`n"
        $w = [System.Xml.XmlWriter]::Create($dst, $ws)
        try { $doc.Save($w) } finally { $w.Dispose() }
    }
    return @($kept, $dropped)
}

$summary = @()
foreach ($fam in $families) {
    $famDir = Join-Path $root $fam.folder
    $trDir = Join-Path $famDir 'Translations'
    if (-not $WhatIf) {
        if (Test-Path $trDir) { Remove-Item $trDir -Recurse -Force }
        New-Item -ItemType Directory -Force (Join-Path $famDir 'About') | Out-Null
    }
    $active = @()
    foreach ($m in $fam.mods) {
        $srcLang = Join-Path $OutRoot "$($m.packageId)\Languages\French"
        $kept = 0; $dropped = 0
        if (Test-Path $srcLang) {
            foreach ($f in Get-ChildItem $srcLang -Recurse -Filter *.xml) {
                $rel = $f.FullName.Substring($srcLang.Length).TrimStart('\')
                $dst = Join-Path $trDir "$($m.packageId)\Languages\French\$rel"
                $r = Filter-File $f.FullName $dst
                $kept += $r[0]; $dropped += $r[1]
            }
        } else { Write-Warning "No extractor output for $($m.packageId)" }
        if ($kept -gt 0) { $active += $m.packageId }
        $summary += [pscustomobject]@{ Mod = $fam.folder; PackageId = $m.packageId; Translated = $kept; Todo = $dropped }
    }

    if ($WhatIf) { continue }

    # LoadFolders.xml
    $lf = New-Object System.Text.StringBuilder
    [void]$lf.AppendLine('<?xml version="1.0" encoding="utf-8"?>')
    [void]$lf.AppendLine('<loadFolders>')
    [void]$lf.AppendLine('  <v1.6>')
    foreach ($id in $active) { [void]$lf.AppendLine("    <li IfModActive=`"$(Esc $id)`">Translations/$id</li>") }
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

$summary | Format-Table -AutoSize
$t = ($summary | Measure-Object Translated -Sum).Sum
$d = ($summary | Measure-Object Todo -Sum).Sum
Write-Host "Translated entries: $t   Still TODO (not copied): $d" -ForegroundColor Cyan
if ($WhatIf) { Write-Host '(dry run, nothing was written)' -ForegroundColor Yellow }
