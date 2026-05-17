Add-Type -AssemblyName System.Drawing

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$outDir = Join-Path $root "assets"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

function New-Color($hex) {
  $hex = $hex.TrimStart("#")
  return [System.Drawing.Color]::FromArgb(
    [Convert]::ToInt32($hex.Substring(0, 2), 16),
    [Convert]::ToInt32($hex.Substring(2, 2), 16),
    [Convert]::ToInt32($hex.Substring(4, 2), 16)
  )
}

function New-Brush($hex, $alpha = 255) {
  $c = New-Color $hex
  return New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($alpha, $c.R, $c.G, $c.B))
}

function New-Pen($hex, $width = 1, $alpha = 255) {
  $c = New-Color $hex
  return New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb($alpha, $c.R, $c.G, $c.B), $width)
}

function Fill-Gradient($g, $rect, $top, $bottom, $angle = 90) {
  $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, (New-Color $top), (New-Color $bottom), $angle)
  $g.FillRectangle($brush, $rect)
  $brush.Dispose()
}

function Fill-RoundRect($g, $x, $y, $w, $h, $r, $brush) {
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $path.AddArc($x, $y, $d, $d, 180, 90)
  $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
  $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $path.CloseFigure()
  $g.FillPath($brush, $path)
  $path.Dispose()
}

function Stroke-RoundRect($g, $x, $y, $w, $h, $r, $pen) {
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $path.AddArc($x, $y, $d, $d, 180, 90)
  $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
  $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $path.CloseFigure()
  $g.DrawPath($pen, $path)
  $path.Dispose()
}

function Draw-MountainView($g, $x, $y, $w, $h, $mood) {
  $clip = New-Object System.Drawing.Drawing2D.GraphicsPath
  $clip.AddRectangle([System.Drawing.RectangleF]::new($x, $y, $w, $h))
  $oldClip = $g.Clip
  $g.SetClip($clip)

  if ($mood -eq "sunset") {
    Fill-Gradient $g ([System.Drawing.Rectangle]::new($x, $y, $w, $h)) "#e9c48a" "#f2e0c2" 90
    $sun = New-Brush "#e1a44d" 110
    $g.FillEllipse($sun, $x + $w * 0.68, $y + $h * 0.12, $w * 0.18, $w * 0.18)
    $sun.Dispose()
  } elseif ($mood -eq "bamboo") {
    Fill-Gradient $g ([System.Drawing.Rectangle]::new($x, $y, $w, $h)) "#cfe6dd" "#edf4d9" 90
  } else {
    Fill-Gradient $g ([System.Drawing.Rectangle]::new($x, $y, $w, $h)) "#d9edf0" "#f3ead8" 90
  }

  $mountain1 = New-Object System.Drawing.Drawing2D.GraphicsPath
  $mountain1.AddPolygon(@(
    [System.Drawing.PointF]::new($x - 40, $y + $h * 0.76),
    [System.Drawing.PointF]::new($x + $w * 0.2, $y + $h * 0.38),
    [System.Drawing.PointF]::new($x + $w * 0.48, $y + $h * 0.7),
    [System.Drawing.PointF]::new($x + $w * 0.78, $y + $h * 0.32),
    [System.Drawing.PointF]::new($x + $w + 80, $y + $h * 0.74),
    [System.Drawing.PointF]::new($x + $w + 80, $y + $h + 40),
    [System.Drawing.PointF]::new($x - 40, $y + $h + 40)
  ))
  $mountainBrush = New-Brush $(if ($mood -eq "sunset") { "#896d4c" } else { "#6d927d" }) 132
  $g.FillPath($mountainBrush, $mountain1)
  $mountainBrush.Dispose()
  $mountain1.Dispose()

  for ($i = 0; $i -lt 7; $i++) {
    $yy = $y + $h * 0.64 + $i * 28
    $pen = New-Pen $(if ($mood -eq "sunset") { "#b18649" } else { "#6d9a73" }) 3 105
    $g.DrawCurve($pen, @(
      [System.Drawing.PointF]::new($x - 30, $yy),
      [System.Drawing.PointF]::new($x + $w * 0.22, $yy - 28),
      [System.Drawing.PointF]::new($x + $w * 0.52, $yy + 22),
      [System.Drawing.PointF]::new($x + $w + 30, $yy - 10)
    ))
    $pen.Dispose()
  }

  $mist = New-Pen "#ffffff" 22 96
  $g.DrawCurve($mist, @(
    [System.Drawing.PointF]::new($x - 20, $y + $h * 0.5),
    [System.Drawing.PointF]::new($x + $w * 0.28, $y + $h * 0.44),
    [System.Drawing.PointF]::new($x + $w * 0.62, $y + $h * 0.52),
    [System.Drawing.PointF]::new($x + $w + 20, $y + $h * 0.45)
  ))
  $mist.Dispose()

  if ($mood -eq "bamboo") {
    $bambooPen = New-Pen "#2f6f54" 8 125
    for ($i = 0; $i -lt 10; $i++) {
      $bx = $x + 28 + $i * 42
      $g.DrawLine($bambooPen, $bx, $y + $h, $bx + 34, $y + 24)
    }
    $bambooPen.Dispose()
  }

  $g.Clip = $oldClip
  $clip.Dispose()
}

function Draw-Window($g, $x, $y, $w, $h, $mood) {
  $frame = New-Brush "#3b2b22" 245
  $inner = New-Brush "#f4ead4" 230
  Fill-RoundRect $g $x $y $w $h 8 $frame
  Fill-RoundRect $g ($x + 16) ($y + 16) ($w - 32) ($h - 32) 4 $inner
  $inner.Dispose()
  Draw-MountainView $g ($x + 24) ($y + 24) ($w - 48) ($h - 48) $mood
  $line = New-Pen "#3b2b22" 10 230
  $g.DrawLine($line, $x + $w / 2, $y + 18, $x + $w / 2, $y + $h - 18)
  $g.DrawLine($line, $x + 20, $y + $h * 0.52, $x + $w - 20, $y + $h * 0.52)
  $line.Dispose()
  $frame.Dispose()
}

function Draw-Lamp($g, $x, $y, $scale) {
  $glow = New-Brush "#f0c777" 52
  $g.FillEllipse($glow, $x - 42 * $scale, $y - 72 * $scale, 84 * $scale, 84 * $scale)
  $glow.Dispose()
  $shade = New-Brush "#e9d0a4" 245
  $g.FillPolygon($shade, @(
    [System.Drawing.PointF]::new($x - 34 * $scale, $y - 40 * $scale),
    [System.Drawing.PointF]::new($x + 34 * $scale, $y - 40 * $scale),
    [System.Drawing.PointF]::new($x + 48 * $scale, $y + 12 * $scale),
    [System.Drawing.PointF]::new($x - 48 * $scale, $y + 12 * $scale)
  ))
  $shade.Dispose()
  $stand = New-Pen "#5a3c2b" (5 * $scale) 235
  $g.DrawLine($stand, $x, $y + 12 * $scale, $x, $y + 82 * $scale)
  $g.DrawLine($stand, $x - 32 * $scale, $y + 82 * $scale, $x + 32 * $scale, $y + 82 * $scale)
  $stand.Dispose()
}

function Draw-Bed($g, $x, $y, $w, $h, $accent, $twoPillows = $true) {
  $shadow = New-Brush "#3a2a20" 40
  Fill-RoundRect $g ($x + 18) ($y + $h - 22) $w 44 12 $shadow
  $shadow.Dispose()

  $headboard = New-Brush "#6d4b37" 245
  Fill-RoundRect $g $x ($y - 72) $w 130 12 $headboard
  $headboard.Dispose()

  $base = New-Brush "#8b6042" 245
  Fill-RoundRect $g ($x + 34) ($y + 92) ($w - 68) 86 10 $base
  $base.Dispose()

  $linen = New-Brush "#f6efe4" 255
  Fill-RoundRect $g ($x + 20) $y ($w - 40) 142 20 $linen
  $linen.Dispose()

  $throw = New-Brush $accent 232
  Fill-RoundRect $g ($x + 56) ($y + 82) ($w - 112) 62 10 $throw
  $throw.Dispose()

  $pillow = New-Brush "#fffaf0" 255
  if ($twoPillows) {
    Fill-RoundRect $g ($x + 78) ($y + 20) ($w * 0.32) 58 16 $pillow
    Fill-RoundRect $g ($x + $w * 0.53) ($y + 20) ($w * 0.32) 58 16 $pillow
  } else {
    Fill-RoundRect $g ($x + 84) ($y + 18) ($w - 168) 62 16 $pillow
  }
  $pillow.Dispose()
}

function Draw-TeaTable($g, $x, $y, $scale) {
  $top = New-Brush "#6f4830" 245
  Fill-RoundRect $g $x $y (210 * $scale) (42 * $scale) (12 * $scale) $top
  $top.Dispose()
  $leg = New-Pen "#4b3021" (8 * $scale) 230
  $g.DrawLine($leg, $x + 35 * $scale, $y + 36 * $scale, $x + 12 * $scale, $y + 112 * $scale)
  $g.DrawLine($leg, $x + 175 * $scale, $y + 36 * $scale, $x + 198 * $scale, $y + 112 * $scale)
  $leg.Dispose()
  $cup = New-Brush "#efe1c1" 240
  $g.FillEllipse($cup, $x + 82 * $scale, $y - 14 * $scale, 34 * $scale, 18 * $scale)
  $g.FillEllipse($cup, $x + 122 * $scale, $y - 9 * $scale, 28 * $scale, 15 * $scale)
  $cup.Dispose()
}

function Draw-RoomShell($g, $scheme) {
  Fill-Gradient $g ([System.Drawing.Rectangle]::new(0, 0, 1600, 1000)) $scheme.wallTop $scheme.wallBottom 90
  $floorPath = New-Object System.Drawing.Drawing2D.GraphicsPath
  $floorPath.AddPolygon(@(
    [System.Drawing.PointF]::new(0, 650),
    [System.Drawing.PointF]::new(1600, 605),
    [System.Drawing.PointF]::new(1600, 1000),
    [System.Drawing.PointF]::new(0, 1000)
  ))
  $floor = New-Object System.Drawing.Drawing2D.LinearGradientBrush([System.Drawing.Rectangle]::new(0, 590, 1600, 410), (New-Color $scheme.floorTop), (New-Color $scheme.floorBottom), 90)
  $g.FillPath($floor, $floorPath)
  $floor.Dispose()
  $floorPath.Dispose()

  $beam = New-Brush "#4d3528" 218
  $g.FillRectangle($beam, 0, 0, 1600, 34)
  $g.FillRectangle($beam, 0, 632, 1600, 20)
  $beam.Dispose()
}

function Save-Room($file, $kind) {
  $bmp = New-Object System.Drawing.Bitmap(1600, 1000)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

  if ($kind -eq "king") {
    Draw-RoomShell $g @{ wallTop = "#efe5d4"; wallBottom = "#d6c0a2"; floorTop = "#a67850"; floorBottom = "#5b3b2b" }
    Draw-Window $g 910 104 520 390 "mist"
    Draw-Lamp $g 250 420 1.2
    Draw-Bed $g 350 520 710 250 "#b28a4e" $true
    Draw-TeaTable $g 1130 700 1.05
    $screen = New-Pen "#6c4a36" 6 210
    for ($i = 0; $i -lt 5; $i++) { $g.DrawLine($screen, 80 + $i * 52, 120, 80 + $i * 52, 585) }
    $screen.Dispose()
  } elseif ($kind -eq "family") {
    Draw-RoomShell $g @{ wallTop = "#edf0df"; wallBottom = "#d5d0aa"; floorTop = "#b49162"; floorBottom = "#685039" }
    Draw-Window $g 780 92 620 392 "bamboo"
    Draw-Bed $g 222 540 560 222 "#7fa06c" $true
    Draw-Bed $g 775 640 365 142 "#c8a75a" $false
    $mat = New-Brush "#d8c995" 238
    Fill-RoundRect $g 710 630 520 210 12 $mat
    $mat.Dispose()
    $bookshelf = New-Brush "#765238" 235
    Fill-RoundRect $g 92 250 172 350 8 $bookshelf
    $bookshelf.Dispose()
    foreach ($c in @("#c46645", "#e0b456", "#5f8f73", "#f0dfbb")) {
      $book = New-Brush $c 235
      $g.FillRectangle($book, 118 + ([array]::IndexOf(@("#c46645", "#e0b456", "#5f8f73", "#f0dfbb"), $c) * 30), 300, 18, 118)
      $book.Dispose()
    }
    Draw-TeaTable $g 1180 720 0.82
  } else {
    Draw-RoomShell $g @{ wallTop = "#ead8bd"; wallBottom = "#caa37b"; floorTop = "#9c6a45"; floorBottom = "#4e3427" }
    Draw-Window $g 805 70 650 430 "sunset"
    Draw-Bed $g 175 548 620 220 "#a96543" $true
    $doorFrame = New-Pen "#3a2a20" 18 235
    $g.DrawRectangle($doorFrame, 850, 114, 558, 468)
    $doorFrame.Dispose()
    $terrace = New-Brush "#6e4b34" 190
    Fill-RoundRect $g 925 620 510 86 10 $terrace
    $terrace.Dispose()
    Draw-TeaTable $g 1020 665 1.0
    $chair = New-Pen "#4f3829" 12 220
    $g.DrawArc($chair, 1280, 626, 92, 84, 180, 180)
    $g.DrawLine($chair, 1300, 675, 1270, 760)
    $g.DrawLine($chair, 1350, 675, 1385, 760)
    $chair.Dispose()
  }

  $vignettePath = New-Object System.Drawing.Drawing2D.GraphicsPath
  $vignettePath.AddRectangle([System.Drawing.Rectangle]::new(0, 0, 1600, 1000))
  $vignette = New-Object System.Drawing.Drawing2D.PathGradientBrush($vignettePath)
  $vignette.CenterColor = [System.Drawing.Color]::FromArgb(0, 30, 24, 18)
  $vignette.SurroundColors = @([System.Drawing.Color]::FromArgb(72, 30, 24, 18))
  $g.FillRectangle($vignette, 0, 0, 1600, 1000)
  $vignette.Dispose()
  $vignettePath.Dispose()

  $path = Join-Path $outDir $file
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose()
  $bmp.Dispose()
  Write-Host $path
}

Save-Room "room-cloud-king.png" "king"
Save-Room "room-bamboo-family.png" "family"
Save-Room "room-riverside-terrace.png" "terrace"
