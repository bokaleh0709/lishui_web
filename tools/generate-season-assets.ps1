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

function Draw-Cloud($g, $x, $y, $scale, $alpha) {
  $brush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($alpha, 255, 255, 250))
  $g.FillEllipse($brush, $x, $y + 36 * $scale, 250 * $scale, 64 * $scale)
  $g.FillEllipse($brush, $x + 70 * $scale, $y, 168 * $scale, 112 * $scale)
  $g.FillEllipse($brush, $x + 185 * $scale, $y + 18 * $scale, 190 * $scale, 92 * $scale)
  $g.FillEllipse($brush, $x + 320 * $scale, $y + 44 * $scale, 230 * $scale, 58 * $scale)
  $brush.Dispose()
}

function Draw-Mountain($g, $points, $fillHex, $alpha) {
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $path.AddPolygon($points)
  $brush = New-Brush $fillHex $alpha
  $g.FillPath($brush, $path)
  $brush.Dispose()
  $path.Dispose()
}

function Draw-Terraces($g, $season) {
  $palette = $season.palette
  for ($i = 0; $i -lt 13; $i++) {
    $y = 470 + $i * 40
    $height = 52 + $i * 4
    $left = -40
    $right = 1640
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $top = New-Object System.Collections.Generic.List[System.Drawing.PointF]
    $bottom = New-Object System.Collections.Generic.List[System.Drawing.PointF]
    for ($x = $left; $x -le $right; $x += 70) {
      $wave = [Math]::Sin(($x / 150.0) + ($i * 0.55)) * (18 + $i * 1.25)
      $slope = ($x / 1600.0 - 0.5) * (18 - $i)
      $top.Add([System.Drawing.PointF]::new($x, $y + $wave + $slope))
      $bottom.Add([System.Drawing.PointF]::new($x, $y + $height + $wave * 0.7 + $slope + 16))
    }
    $points = New-Object System.Collections.Generic.List[System.Drawing.PointF]
    foreach ($p in $top) { $points.Add($p) }
    for ($b = $bottom.Count - 1; $b -ge 0; $b--) { $points.Add($bottom[$b]) }
    $path.AddClosedCurve($points.ToArray(), 0.25)

    $fill = $palette[$i % $palette.Count]
    $brush = New-Brush $fill (215 - [Math]::Min($i * 3, 52))
    $g.FillPath($brush, $path)
    $brush.Dispose()

    $pen = New-Object System.Drawing.Pen((New-Color $season.line), 3.2)
    $pen.Color = [System.Drawing.Color]::FromArgb(150, $pen.Color.R, $pen.Color.G, $pen.Color.B)
    $g.DrawPath($pen, $path)
    $pen.Dispose()
    $path.Dispose()
  }
}

function Draw-Village($g, $x, $y, $scale, $roofHex) {
  $wall = New-Brush "#f4ead4" 230
  $roof = New-Brush $roofHex 235
  $ink = New-Object System.Drawing.Pen((New-Color "#5b4a38"), 2)
  foreach ($offset in @(0, 90, 178)) {
    $rx = $x + $offset * $scale
    $g.FillRectangle($wall, $rx, $y + 36 * $scale, 74 * $scale, 45 * $scale)
    $roofPts = @(
      [System.Drawing.PointF]::new($rx - 8 * $scale, $y + 38 * $scale),
      [System.Drawing.PointF]::new($rx + 37 * $scale, $y),
      [System.Drawing.PointF]::new($rx + 84 * $scale, $y + 38 * $scale)
    )
    $g.FillPolygon($roof, $roofPts)
    $g.DrawRectangle($ink, $rx, $y + 36 * $scale, 74 * $scale, 45 * $scale)
  }
  $wall.Dispose()
  $roof.Dispose()
  $ink.Dispose()
}

function New-SeasonImage($season) {
  $w = 1600
  $h = 1000
  $bmp = New-Object System.Drawing.Bitmap($w, $h)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

  $rect = New-Object System.Drawing.Rectangle(0, 0, $w, $h)
  $skyTop = New-Color $season.skyTop
  $skyBottom = New-Color $season.skyBottom
  $sky = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, $skyTop, $skyBottom, 90)
  $g.FillRectangle($sky, $rect)
  $sky.Dispose()

  Draw-Cloud $g 120 92 0.72 150
  Draw-Cloud $g 880 66 1.0 128
  Draw-Cloud $g 520 225 0.58 94

  Draw-Mountain $g @(
    [System.Drawing.PointF]::new(-120, 510),
    [System.Drawing.PointF]::new(165, 260),
    [System.Drawing.PointF]::new(430, 410),
    [System.Drawing.PointF]::new(720, 215),
    [System.Drawing.PointF]::new(980, 405),
    [System.Drawing.PointF]::new(1265, 250),
    [System.Drawing.PointF]::new(1720, 535),
    [System.Drawing.PointF]::new(1720, 1000),
    [System.Drawing.PointF]::new(-120, 1000)
  ) $season.mountain 95

  Draw-Mountain $g @(
    [System.Drawing.PointF]::new(-90, 610),
    [System.Drawing.PointF]::new(220, 372),
    [System.Drawing.PointF]::new(530, 520),
    [System.Drawing.PointF]::new(840, 350),
    [System.Drawing.PointF]::new(1115, 560),
    [System.Drawing.PointF]::new(1440, 365),
    [System.Drawing.PointF]::new(1690, 612),
    [System.Drawing.PointF]::new(1690, 1000),
    [System.Drawing.PointF]::new(-90, 1000)
  ) $season.mountain2 135

  if ($season.name -eq "winter") {
    $snowPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(210, 255, 255, 255), 10)
    $g.DrawCurve($snowPen, @(
      [System.Drawing.PointF]::new(75, 502),
      [System.Drawing.PointF]::new(245, 392),
      [System.Drawing.PointF]::new(432, 494),
      [System.Drawing.PointF]::new(642, 418),
      [System.Drawing.PointF]::new(900, 500),
      [System.Drawing.PointF]::new(1190, 424),
      [System.Drawing.PointF]::new(1450, 512)
    ))
    $snowPen.Dispose()
  }

  Draw-Terraces $g $season
  Draw-Village $g 1125 560 0.82 $season.roof

  $mist = New-Object System.Drawing.Drawing2D.GraphicsPath
  for ($j = 0; $j -lt 5; $j++) {
    $yy = 390 + $j * 70
    $mist.AddBezier(-40, $yy, 360, $yy - 56, 700, $yy + 58, 1050, $yy)
    $mist.AddBezier(1050, $yy, 1240, $yy - 32, 1460, $yy + 16, 1660, $yy - 22)
  }
  $mistPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb($season.mistAlpha, 255, 255, 250), 26)
  $mistPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
  $mistPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
  $g.DrawPath($mistPen, $mist)
  $mistPen.Dispose()
  $mist.Dispose()

  if ($season.name -eq "spring") {
    $blossom = New-Brush "#f3b6b7" 185
    for ($i = 0; $i -lt 120; $i++) {
      $x = 70 + (($i * 97) % 1450)
      $y = 430 + (($i * 53) % 420)
      $g.FillEllipse($blossom, $x, $y, 5, 4)
    }
    $blossom.Dispose()
  }

  if ($season.name -eq "summer") {
    $rainPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(42, 255, 255, 255), 2)
    for ($i = 0; $i -lt 90; $i++) {
      $x = 30 + (($i * 83) % 1530)
      $y = 160 + (($i * 61) % 560)
      $g.DrawLine($rainPen, $x, $y, $x - 18, $y + 54)
    }
    $rainPen.Dispose()
  }

  if ($season.name -eq "autumn") {
    $sun = New-Brush "#f1c56b" 120
    $g.FillEllipse($sun, 1180, 138, 150, 150)
    $sun.Dispose()
  }

  $vignettePath = New-Object System.Drawing.Drawing2D.GraphicsPath
  $vignettePath.AddRectangle($rect)
  $vignette = New-Object System.Drawing.Drawing2D.PathGradientBrush($vignettePath)
  $vignette.CenterColor = [System.Drawing.Color]::FromArgb(0, 20, 22, 18)
  $vignette.SurroundColors = @([System.Drawing.Color]::FromArgb(92, 20, 22, 18))
  $g.FillRectangle($vignette, $rect)
  $vignette.Dispose()
  $vignettePath.Dispose()

  $path = Join-Path $outDir $season.file
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose()
  $bmp.Dispose()
  Write-Host $path
}

$seasons = @(
  @{
    name = "spring"; file = "yunhe-terraces-spring.png"; skyTop = "#dceef0"; skyBottom = "#fff4dd";
    mountain = "#93b49c"; mountain2 = "#6f9a7a"; line = "#6c8d67"; roof = "#8d5a42"; mistAlpha = 95;
    palette = @("#b9d98c", "#cfe6a4", "#8fc67f", "#d8eec0", "#a5cf80")
  },
  @{
    name = "summer"; file = "yunhe-terraces-summer.png"; skyTop = "#9cc8cf"; skyBottom = "#e7f2d8";
    mountain = "#4d876f"; mountain2 = "#2f725d"; line = "#2d6651"; roof = "#7b4234"; mistAlpha = 78;
    palette = @("#2f8d63", "#55a36b", "#76b86f", "#1f7658", "#8ac278")
  },
  @{
    name = "autumn"; file = "yunhe-terraces-autumn.png"; skyTop = "#edd0a2"; skyBottom = "#fff1c3";
    mountain = "#b99058"; mountain2 = "#966d43"; line = "#9c7141"; roof = "#864733"; mistAlpha = 74;
    palette = @("#d9ad43", "#c98f35", "#f0cc67", "#b97935", "#e2b84f")
  },
  @{
    name = "winter"; file = "yunhe-terraces-winter.png"; skyTop = "#cbd8dc"; skyBottom = "#f7f2e8";
    mountain = "#9eaaa8"; mountain2 = "#788a87"; line = "#93a09b"; roof = "#6f3d35"; mistAlpha = 118;
    palette = @("#e6ece7", "#cfdad4", "#f5f3e9", "#b9c7c1", "#dfe6e1")
  }
)

foreach ($season in $seasons) {
  New-SeasonImage $season
}
