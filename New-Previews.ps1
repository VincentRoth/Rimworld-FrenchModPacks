<#
.SYNOPSIS
    Genere About\Preview.png (630x330) pour chaque mod du pack.

.DESCRIPTION
    - Famille avec un mod racine (Vanilla Expanded, Cinders, Dead Man's Switch, Exosuit) : la preview du mod racine
      (qui fait partie du pack) sert de fond, pour rappeler visuellement la serie traduite.
    - Autres familles : assemblage de 2 ou 3 mods principaux (les plus volumineux) separes par des coupures obliques.
    Le titre blanc contourne de noir et le sous-titre sont poses en bas sur un degrade sombre.
    Lit seulement les images About\Preview.* du workshop (lecture seule) ; ecrit seulement dans le pack.
#>
param([string]$WorkshopPath = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100',
      [string[]]$Only)   # -Only HighTech,Other : seulement ces familles (prefixe FrenchPack_ facultatif)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$W = 630; $H = 330
$ids = Get-Content (Join-Path $PSScriptRoot 'WorkshopIds.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$cc = [string][char]0xE7   # c cedille
$titleText = 'Pack de traduction'

# Mods servant de base a la preview de chaque famille (tous presents dans le pack).
$sources = [ordered]@{
    'FrenchPack_VanillaExpanded' = @('2023507013')   # Vanilla Expanded Framework (id Workshop direct, hors pack)
    'FrenchPack_Alpha'           = @('sarg.alphaanimals', 'sarg.alphamemes', 'sarg.alphagenes')
    'FrenchPack_Aoba'            = @('aoba.deadmanswitch.core', 'breadmo.cinders', 'aoba.exosuit.framework')
    'FrenchPack_HighTech'        = @('sunsetmoderteam.sunsettechnology3', 'tot.celetech.mkiii', 'notdvd.fraymod')
    'FrenchPack_Progression'     = @('ferny.progressionarsenal', 'ferny.characterdevelopment', 'ferny.progressionfurniture')
    'FrenchPack_Psycasts'        = @('vanillaexpanded.vpsycastse')
    'FrenchPack_Odyssey'         = @('vanillaexpanded.gravship', 'vanillaexpanded.vexploratione')
    'FrenchPack_Anomaly'         = @('ghastly.protocolanomaly', 'hailuan.voiduniverse', 'nalzurin.betterdistresscall')
    'FrenchPack_Biotech'         = @('resplice.xotr.charmweavers', 'erin.auraeyl', 'addie.brimstoneangels')
    'FrenchPack_Vehicules'       = @('oskarpotocki.vanillavehiclesexpanded', 'smashphil.vehicleframework')
    'FrenchPack_Medecine'        = @('lts.i', 'onofre150.me.vaccines', 'vat.epoeforked')
    'FrenchPack_Equipement'      = @('sunsetmoderteam.sunsettechnology3', 'arquebus.morepersonatraits', 'ushanka.hackingexpansion')
    'FrenchPack_Construction'    = @('ks.flooringfloors', 'rebuild.cotr.doorsandcorners', 'nightmare.museums')
    'FrenchPack_Production'      = @('cn.moreusefulmaterials', 'chrisb.recipesoftherim', 'tastytoes745.powerpriority')
    'FrenchPack_Factions'        = @('shunter.bettertradersguild', 'mrk.researchcommission', 'orion.hospitality')
    'FrenchPack_Colons'          = @('dubwise.dubsbadhygiene', 'telardo.romanceontherim', 'lovelydovey.sex.withrosaline')
    'FrenchPack_Ideologie'       = @('godsfathermixtape.worksitesexpanded', 'mx.waymakers', 'anthitei.athsstylenorse.style')
    'FrenchPack_Biomes'          = @('wcb.landingzone', 'regrowth.botr.core', 'scurvyez.fabledcervidae')
    'FrenchPack_Interface'       = @('segaswolf.pawneditor.fork', 'ilyvion.loadingprogress', 'astryl.modernnotifications')
    'FrenchPack_Medieval'        = @('van.beasts', 'van.dacrypts', 'gerrymon.mco')
    'FrenchPack_Other'           = @('DanZinagri.MMMM.Rebalances.StrongerEnemies', 'frozensnowfox.frozensnowfoxtweaks', 'neronix17.tweaksgalore')
}
$subtitles = [ordered]@{
    'FrenchPack_VanillaExpanded' = "S$([char]0xE9)rie Vanilla Expanded"
    'FrenchPack_Alpha'           = "S$([char]0xE9)rie Alpha"
    'FrenchPack_Aoba'            = "Dead Man's Switch, Cinders, Exosuit, Fortifications"
    'FrenchPack_HighTech'        = 'Haute Technologie'
    'FrenchPack_Progression'     = 'Progression'
    'FrenchPack_Psycasts'        = 'Psycasts'
    'FrenchPack_Odyssey'         = 'Autour du DLC Odyssey'
    'FrenchPack_Anomaly'         = 'Autour du DLC Anomaly'
    'FrenchPack_Biotech'         = "G$([char]0xE8)nes, m$([char]0xE9)cano$([char]0xEF)des et enfants"
    'FrenchPack_Vehicules'       = "V$([char]0xE9)hicules"
    'FrenchPack_Medecine'        = "M$([char]0xE9)decine et implants"
    'FrenchPack_Equipement'      = "Armes et $([char]0xE9)quipement"
    'FrenchPack_Construction'    = 'Construction et mobilier'
    'FrenchPack_Production'      = 'Production et travail'
    'FrenchPack_Factions'        = "Factions, qu$([char]0xEA)tes et commerce"
    'FrenchPack_Colons'          = 'Colons'
    'FrenchPack_Ideologie'       = "Id$([char]0xE9)ologie"
    'FrenchPack_Biomes'          = 'Biomes, plantes et animaux'
    'FrenchPack_Interface'       = 'Interface'
    'FrenchPack_Medieval'        = "M$([char]0xE9)di$([char]0xE9)val et fantastique"
    'FrenchPack_Other'           = 'Mods divers'
}
function Get-PreviewImage([string]$packageId) {
    # Un identifiant numerique est pris tel quel (mod hors pack, ex. VEF) ; sinon on cherche le packageId.
    if ($packageId -match '^\d+$') { $wid = $packageId }
    else {
        $p = $ids.PSObject.Properties[$packageId.ToLowerInvariant()]
        if (-not $p) { throw "Pas d'identifiant Workshop pour $packageId" }
        $wid = $p.Value
    }
    foreach ($ext in 'png', 'jpg', 'jpeg', 'gif') {
        $f = Join-Path $WorkshopPath "$wid\About\Preview.$ext"
        if (Test-Path $f) {
            $bytes = [System.IO.File]::ReadAllBytes($f)
            $ms = New-Object System.IO.MemoryStream (, $bytes)
            return [System.Drawing.Image]::FromStream($ms)
        }
    }
    throw "Pas de Preview pour $packageId ($($p.Value))"
}

# Dessine l'image en mode "cover" (recadree au centre) dans le rectangle englobant donne.
function Draw-Cover($g, $img, [int]$x, [int]$y, [int]$w, [int]$h) {
    $scale = [Math]::Max($w / $img.Width, $h / $img.Height)
    $sw = $w / $scale; $sh = $h / $scale
    $sx = ($img.Width - $sw) / 2; $sy = ($img.Height - $sh) / 2
    $dest = [System.Drawing.Rectangle]::new($x, $y, $w, $h)
    $g.DrawImage($img, $dest, [single]$sx, [single]$sy, [single]$sw, [single]$sh, [System.Drawing.GraphicsUnit]::Pixel)
}

$onlyList = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } |
    ForEach-Object { if ($_ -like 'FrenchPack_*') { $_ } else { "FrenchPack_$_" } })
foreach ($fam in ($sources.Keys)) {
    if ($onlyList.Count -gt 0 -and $onlyList -notcontains $fam) { continue }
    $imgs = @($sources[$fam] | ForEach-Object { Get-PreviewImage $_ })
    $bmp = New-Object System.Drawing.Bitmap $W, $H
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'
    $g.TextRenderingHint = 'AntiAlias'; $g.PixelOffsetMode = 'HighQuality'
    $g.Clear([System.Drawing.Color]::FromArgb(8, 10, 24))

    $n = $imgs.Count
    if ($n -eq 1) {
        Draw-Cover $g $imgs[0] 0 0 $W $H
    } else {
        # n bandes separees par des coupures obliques (decalage de 'slant' pixels entre le haut et le bas)
        $slant = 60
        $step = $W / $n
        for ($i = 0; $i -lt $n; $i++) {
            $xl = $i * $step; $xr = ($i + 1) * $step
            $pts = New-Object 'System.Collections.Generic.List[System.Drawing.PointF]'
            $leftTop = if ($i -eq 0) { 0 } else { $xl + $slant / 2 }
            $leftBot = if ($i -eq 0) { 0 } else { $xl - $slant / 2 }
            $rightTop = if ($i -eq $n - 1) { $W } else { $xr + $slant / 2 }
            $rightBot = if ($i -eq $n - 1) { $W } else { $xr - $slant / 2 }
            $pts.Add([System.Drawing.PointF]::new($leftTop, 0)); $pts.Add([System.Drawing.PointF]::new($rightTop, 0))
            $pts.Add([System.Drawing.PointF]::new($rightBot, $H)); $pts.Add([System.Drawing.PointF]::new($leftBot, $H))
            $path = New-Object System.Drawing.Drawing2D.GraphicsPath
            $path.AddPolygon($pts.ToArray())
            $state = $g.Save()
            $g.SetClip($path)
            # bande englobante de la partie (marge pour couvrir les biais)
            $bx = [int][Math]::Max(0, [Math]::Min($leftTop, $leftBot)); $bw = [int]([Math]::Min($W, [Math]::Max($rightTop, $rightBot)) - $bx)
            Draw-Cover $g $imgs[$i] $bx 0 $bw $H
            $g.Restore($state)
            if ($i -lt $n - 1) {
                $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::White), 3
                $g.DrawLine($pen, [single]($xr + $slant / 2), 0, [single]($xr - $slant / 2), [single]$H)
            }
        }
    }

    # degrade sombre en bas pour la lisibilite du titre
    $grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush ([System.Drawing.Point]::new(0, 160)), ([System.Drawing.Point]::new(0, $H)), ([System.Drawing.Color]::FromArgb(0, 0, 0, 0)), ([System.Drawing.Color]::FromArgb(215, 0, 0, 0))
    $g.FillRectangle($grad, 0, 160, $W, $H - 160)

    # petit drapeau tricolore discret en haut a gauche
    $cols = @([System.Drawing.Color]::FromArgb(255, 40, 80, 190), [System.Drawing.Color]::FromArgb(255, 240, 240, 240), [System.Drawing.Color]::FromArgb(255, 210, 40, 50))
    for ($i = 0; $i -lt 3; $i++) { $g.FillRectangle((New-Object System.Drawing.SolidBrush $cols[$i]), ($W - 168) + 56 * $i, 0, 56, 80) }

    $fT = New-Object System.Drawing.Font 'Segoe UI', 36, ([System.Drawing.FontStyle]::Bold), ([System.Drawing.GraphicsUnit]::Pixel)
    $fS = New-Object System.Drawing.Font 'Segoe UI', 22, ([System.Drawing.FontStyle]::Regular), ([System.Drawing.GraphicsUnit]::Pixel)
    $sf = New-Object System.Drawing.StringFormat; $sf.Alignment = 'Center'
    function DrawOutlined($text, $font, $y, $size) {
        $path = New-Object System.Drawing.Drawing2D.GraphicsPath
        $path.AddString($text, $font.FontFamily, [int]$font.Style, $size, ([System.Drawing.PointF]::new($W / 2, $y)), $sf)
        $g.DrawPath((New-Object System.Drawing.Pen ([System.Drawing.Color]::Black), 5), $path)
        $g.FillPath([System.Drawing.Brushes]::White, $path)
    }
    DrawOutlined $titleText $fT 232 36
    DrawOutlined $subtitles[$fam] $fS 282 22

    $dir = Join-Path $PSScriptRoot "$fam\About"
    New-Item -ItemType Directory -Force $dir | Out-Null
    $bmp.Save((Join-Path $dir 'Preview.png'), [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose(); $imgs | ForEach-Object { $_.Dispose() }
    Write-Host "$fam : $($sources[$fam] -join ' + ')"
}
Write-Host 'Previews generees.'
