# 1200x750 portfolio thumbnails — modern, recruiter-friendly: clear hierarchy, calm palette, scannable outcomes.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$root = Split-Path -Parent $PSScriptRoot
$dir = Join-Path $root 'assets\images'
New-Item -ItemType Directory -Force -Path $dir | Out-Null

# --- Palette (cohesive, professional) ---
$script:Cbg0 = [System.Drawing.Color]::FromArgb(255, 248, 250, 252)   # light canvas
$script:Cbg1 = [System.Drawing.Color]::FromArgb(255, 241, 245, 249)
$script:Cink  = [System.Drawing.Color]::FromArgb(255, 15, 23, 42)    # slate-900 headlines
$script:Cmuted = [System.Drawing.Color]::FromArgb(255, 100, 116, 139) # slate-500
$script:Cborder = [System.Drawing.Color]::FromArgb(55, 226, 232, 240)
$script:Caccent = [System.Drawing.Color]::FromArgb(255, 37, 99, 235)  # indigo-600 CTAs
$script:Caccent2 = [System.Drawing.Color]::FromArgb(255, 14, 165, 233) # sky-500 highlights

function Save-Png([System.Drawing.Bitmap]$bmp, [string]$Path) {
  $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}

function New-RoundRectPath([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = 2 * $r
  $path.AddArc($x, $y, $d, $d, 180, 90)
  $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
  $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $path.CloseFigure()
  return $path
}

function Fill-CanvasDark($g, $w, $h) {
  $base = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    [System.Drawing.Rectangle]::new(0, 0, $w, $h),
    [System.Drawing.Color]::FromArgb(255, 10, 14, 26),
    [System.Drawing.Color]::FromArgb(255, 17, 24, 39),
    [System.Drawing.Drawing2D.LinearGradientMode]::DiagonalDown)
  $g.FillRectangle($base, 0, 0, $w, $h)
  $base.Dispose()
  # Single soft vignette (premium, not rainbow)
  $v = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(28, 59, 130, 246))
  $g.FillEllipse($v, ($w * 0.35), -120, 520, 420)
  $v.Dispose()
  $v2 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(18, 99, 102, 241))
  $g.FillEllipse($v2, -180, ($h * 0.25), 560, 440)
  $v2.Dispose()
}

function Fill-CanvasLight($g, $w, $h) {
  $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    [System.Drawing.Rectangle]::new(0, 0, $w, $h),
    $script:Cbg0,
    $script:Cbg1,
    [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
  $g.FillRectangle($bg, 0, 0, $w, $h)
  $bg.Dispose()
}

function Fill-GlassDark($g, $x, $y, $w, $h, $r) {
  $path = New-RoundRectPath $x $y $w $h $r
  $fill = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(42, 255, 255, 255))
  $g.FillPath($fill, $path)
  $fill.Dispose()
  $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(55, 148, 163, 184), 1)
  $g.DrawPath($pen, $path)
  $pen.Dispose()
  $path.Dispose()
}

function Draw-Text($g, $text, $x, $y, $size, $bold, $color) {
  $fs = [System.Drawing.FontStyle]::Regular
  if ($bold) { $fs = [System.Drawing.FontStyle]::Bold }
  $font = [System.Drawing.Font]::new('Segoe UI', $size, $fs)
  $b = New-Object System.Drawing.SolidBrush $color
  $g.DrawString($text, $font, $b, $x, $y)
  $b.Dispose()
  $font.Dispose()
}

function Draw-Badge($g, $text, $x, $y) {
  $font = [System.Drawing.Font]::new('Segoe UI Semibold', 10)
  $sz = $g.MeasureString($text, $font)
  $padX = 14; $padY = 7
  $bw = [math]::Ceiling($sz.Width) + $padX * 2
  $bh = [math]::Ceiling($sz.Height) + $padY * 2
  $path = New-RoundRectPath $x $y $bw $bh 999
  $bg = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(55, 255, 255, 255))
  $g.FillPath($bg, $path)
  $bg.Dispose()
  $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(40, 148, 163, 184), 1)
  $g.DrawPath($pen, $path)
  $pen.Dispose()
  $path.Dispose()
  $br = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(230, 241, 245, 249))
  $g.DrawString($text, $font, $br, ($x + $padX), ($y + $padY))
  $br.Dispose()
  $font.Dispose()
}

function Draw-TextCenteredInRect($g, $text, $x, $y, $w, $h, $size, $bold, $color) {
  $fs = [System.Drawing.FontStyle]::Regular
  if ($bold) { $fs = [System.Drawing.FontStyle]::Bold }
  $font = [System.Drawing.Font]::new('Segoe UI', $size, $fs)
  $b = New-Object System.Drawing.SolidBrush $color
  $sf = New-Object System.Drawing.StringFormat
  $sf.Alignment = [System.Drawing.StringAlignment]::Center
  $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
  $rect = New-Object System.Drawing.RectangleF $x, $y, $w, $h
  $g.DrawString($text, $font, $b, $rect, $sf)
  $sf.Dispose()
  $b.Dispose()
  $font.Dispose()
}

# 01 — Launch funnel: outcomes recruiters scan in 3s
function Write-Portfolio01 {
  $w = 1200; $h = 750
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
  Fill-CanvasDark $g $w $h
  Draw-Badge $g 'Email marketing · Automation' 48 36
  Draw-Text $g 'Multi-step launch sequence' 48 92 26 $true ([System.Drawing.Color]::White)
  Draw-Text $g 'Drip nurture · segmented sends · measurable CTAs' 48 128 13 $false ([System.Drawing.Color]::FromArgb(200, 148, 163, 184))
  $steps = @(
    @{ y = 188;  n = '01';  l = 'Teaser';    o = 'List growth & curiosity' },
    @{ y = 338;  n = '02';  l = 'Reveal';     o = 'Story + primary conversion' },
    @{ y = 488;  n = '03';  l = 'Final push'; o = 'Deadline-led single action' }
  )
  foreach ($s in $steps) {
    Fill-GlassDark $g 40 $s.y 1120 120 16
    Draw-Text $g $s.n 64 ($s.y + 38) 15 $true ([System.Drawing.Color]::FromArgb(255, 96, 165, 250))
    Draw-Text $g $s.l 130 ($s.y + 34) 20 $true ([System.Drawing.Color]::White)
    Draw-Text $g $s.o 130 ($s.y + 68) 12 $false ([System.Drawing.Color]::FromArgb(195, 148, 163, 184))
    $cta = New-Object System.Drawing.SolidBrush $script:Caccent
    $pCta = New-RoundRectPath 920 ($s.y + 38) 200 44 11
    $g.FillPath($cta, $pCta)
    $cta.Dispose()
    $pCta.Dispose()
    Draw-TextCenteredInRect $g 'View email' 920 ($s.y + 38) 200 44 12 $true ([System.Drawing.Color]::White)
  }
  Draw-Text $g 'Tools: Mailchimp · HTML/CSS · UTM tracking' 48 698 11 $false ([System.Drawing.Color]::FromArgb(130, 148, 163, 184))
  $g.Dispose()
  Save-Png $bmp (Join-Path $dir 'portfolio-01.png')
}

# 02 — Newsletter: editorial bento + proof of craft
function Write-Portfolio02 {
  $w = 1200; $h = 750
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
  Fill-CanvasLight $g $w $h
  $shadow = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(10, 15, 23, 42))
  $pathSh = New-RoundRectPath 44 44 1112 662 24
  $g.FillPath($shadow, $pathSh)
  $pathSh.Dispose()
  $card = New-RoundRectPath 40 40 1112 662 24
  $wht = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
  $g.FillPath($wht, $card)
  $card.Dispose()
  $wht.Dispose()
  $pen = New-Object System.Drawing.Pen ($script:Cborder), 1
  $pathB = New-RoundRectPath 40 40 1112 662 24
  $g.DrawPath($pen, $pathB)
  $pen.Dispose()
  $pathB.Dispose()
  Draw-Badge $g 'Newsletter design' 72 52
  Draw-Text $g 'Member digest' 72 98 28 $true $script:Cink
  Draw-Text $g 'Editorial hierarchy · scannable sections · brand-consistent modules' 72 134 12 $false $script:Cmuted
  $b1 = New-RoundRectPath 72 178 560 300 18
  $g1 = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    [System.Drawing.Rectangle]::new(72, 178, 560, 300),
    [System.Drawing.Color]::FromArgb(255, 238, 242, 255),
    [System.Drawing.Color]::FromArgb(255, 224, 231, 255),
    [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
  $g.FillPath($g1, $b1)
  $g1.Dispose()
  $b1.Dispose()
  Draw-Text $g 'Hero story' 100 210 18 $true ([System.Drawing.Color]::FromArgb(255, 67, 56, 202))
  Draw-Text $g 'Lead article with strong headline and supporting deck.' 100 242 12 $false $script:Cmuted
  $b2 = New-RoundRectPath 660 178 468 300 16
  $g2 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 248, 250, 252))
  $g.FillPath($g2, $b2)
  $g2.Dispose()
  $b2.Dispose()
  $penI = New-Object System.Drawing.Pen ($script:Cborder), 1
  $g.DrawPath($penI, (New-RoundRectPath 660 178 468 300 16))
  $penI.Dispose()
  Draw-Text $g 'This issue' 688 198 14 $true $script:Cink
  $items = @('Industry brief · 3 min read', 'Member spotlight', 'Events & deadlines', 'Footer · preferences link')
  for ($i = 0; $i -lt 4; $i++) {
    $row = New-RoundRectPath 688 (238 + $i * 52) 400 40 8
    $rw = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
    $g.FillPath($rw, $row)
    $rw.Dispose()
    $row.Dispose()
    $p = New-Object System.Drawing.Pen ($script:Cborder), 1
    $g.DrawPath($p, (New-RoundRectPath 688 (238 + $i * 52) 400 40 8))
    $p.Dispose()
    Draw-Text $g $items[$i] 702 (250 + $i * 52) 11 $false $script:Cmuted
  }
  $b3 = New-RoundRectPath 72 498 1056 180 16
  $g3 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 249, 250, 251))
  $g.FillPath($g3, $b3)
  $g3.Dispose()
  $b3.Dispose()
  Draw-Text $g 'Mobile preview · dark-mode safe · tested in major clients' 100 520 12 $false $script:Cmuted
  Draw-Text $g 'Typical engagement uplift from clearer hierarchy and single primary CTA per section.' 100 548 12 $false $script:Cink
  $g.Dispose()
  Save-Png $bmp (Join-Path $dir 'portfolio-02.png')
}

# 03 — Healthcare: calm, trustworthy, compliance-aware tone
function Write-Portfolio03 {
  $w = 1200; $h = 750
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
  $mesh = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    [System.Drawing.Rectangle]::new(0, 0, $w, $h),
    [System.Drawing.Color]::FromArgb(255, 240, 253, 250),
    [System.Drawing.Color]::FromArgb(255, 204, 251, 241),
    [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
  $g.FillRectangle($mesh, 0, 0, $w, $h)
  $mesh.Dispose()
  $orb = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(35, 45, 212, 191))
  $g.FillEllipse($orb, 680, -60, 480, 380)
  $orb.Dispose()
  $main = New-RoundRectPath 48 48 1104 654 28
  $mw = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(252, 255, 255, 255))
  $g.FillPath($mw, $main)
  $main.Dispose()
  $mw.Dispose()
  $penM = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(50, 167, 243, 208), 1)
  $g.DrawPath($penM, (New-RoundRectPath 48 48 1104 654 28))
  $penM.Dispose()
  Draw-Badge $g 'Healthcare · Wellness' 88 72
  Draw-Text $g 'Screening reminder campaign' 88 118 26 $true ([System.Drawing.Color]::FromArgb(255, 6, 78, 59))
  Draw-Text $g 'Plain language · accessible contrast · respectful tone' 88 154 12 $false ([System.Drawing.Color]::FromArgb(255, 71, 85, 105))
  $hero = New-RoundRectPath 88 198 1024 200 20
  $hb = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    [System.Drawing.Rectangle]::new(88, 198, 1024, 200),
    [System.Drawing.Color]::FromArgb(255, 16, 185, 129),
    [System.Drawing.Color]::FromArgb(255, 5, 150, 105),
    [System.Drawing.Drawing2D.LinearGradientMode]::Horizontal)
  $g.FillPath($hb, $hero)
  $hb.Dispose()
  $hero.Dispose()
  Draw-Text $g 'Your annual wellness visit is due' 120 268 22 $true ([System.Drawing.Color]::White)
  Draw-Text $g 'Schedule in two taps — no jargon, clear next step.' 120 308 13 $false ([System.Drawing.Color]::FromArgb(230, 236, 254, 255))
  $btn = New-RoundRectPath 120 430 240 52 14
  $bb = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
  $g.FillPath($bb, $btn)
  $bb.Dispose()
  $btn.Dispose()
  $penB = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(80, 6, 78, 59), 1)
  $g.DrawPath($penB, (New-RoundRectPath 120 430 240 52 14))
  $penB.Dispose()
  Draw-TextCenteredInRect $g 'Book appointment' 120 430 240 52 15 $true ([System.Drawing.Color]::FromArgb(255, 6, 78, 59))
  $disc = New-RoundRectPath 88 520 1024 140 14
  $db = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 236, 253, 245))
  $g.FillPath($db, $disc)
  $db.Dispose()
  $disc.Dispose()
  Draw-Text $g 'Disclaimer block · unsubscribe · facility contact — structured for trust and compliance.' 120 548 12 $false ([System.Drawing.Color]::FromArgb(255, 71, 85, 105))
  $g.Dispose()
  Save-Png $bmp (Join-Path $dir 'portfolio-03.png')
}

# 04 — Deck: clean slide metaphor, tier comparison recruiters understand
function Write-Portfolio04 {
  $w = 1200; $h = 750
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
  Fill-CanvasDark $g $w $h
  Draw-Badge $g 'Presentation · Sponsorship' 48 36
  Draw-Text $g 'Partner package overview' 48 88 28 $true ([System.Drawing.Color]::White)
  Draw-Text $g 'Canva · 16:9 · stakeholder-ready export' 48 124 13 $false ([System.Drawing.Color]::FromArgb(190, 148, 163, 184))
  $tiers = @(
    @{ n = 'Silver';  c = [System.Drawing.Color]::FromArgb(200, 51, 65, 85); bullets = @('Logo on slide 3', '1 social mention') },
    @{ n = 'Gold';    c = [System.Drawing.Color]::FromArgb(210, 30, 64, 175); bullets = @('Logo + speaking slot', '3 social mentions', 'Booth table') },
    @{ n = 'Premier'; c = [System.Drawing.Color]::FromArgb(215, 88, 28, 135); bullets = @('Keynote intro', 'Lead list opt-in', 'Full digital kit') }
  )
  for ($t = 0; $t -lt 3; $t++) {
    $px = 72 + $t * 368
    $pp = New-RoundRectPath $px 220 320 420 20
    $pb = New-Object System.Drawing.SolidBrush $tiers[$t].c
    $g.FillPath($pb, $pp)
    $pb.Dispose()
    $pp.Dispose()
    $penT = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(90, 255, 255, 255), 1)
    $g.DrawPath($penT, (New-RoundRectPath $px 220 320 420 20))
    $penT.Dispose()
    Draw-TextCenteredInRect $g $tiers[$t].n $px 248 320 40 22 $true ([System.Drawing.Color]::White)
    $by = 310
    foreach ($b in $tiers[$t].bullets) {
      Draw-Text $g ([char]0x2713 + '  ' + $b) ($px + 28) $by 12 $false ([System.Drawing.Color]::FromArgb(235, 241, 245, 249))
      $by += 36
    }
  }
  Draw-Text $g 'Designed for fast scanning in a pitch or board review.' 72 668 12 $false ([System.Drawing.Color]::FromArgb(150, 148, 163, 184))
  $g.Dispose()
  Save-Png $bmp (Join-Path $dir 'portfolio-04.png')
}

# 05 — Segmentation: diagram that reads like a product slide, not neon game UI
function Write-Portfolio05 {
  $w = 1200; $h = 750
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
  Fill-CanvasLight $g $w $h
  Draw-Badge $g 'Audience strategy' 48 36
  Draw-Text $g 'Lifecycle & segmentation map' 48 82 26 $true $script:Cink
  Draw-Text $g 'Tags · groups · behavior triggers (Mailchimp)' 48 116 12 $false $script:Cmuted
  $nodes = @(
    @{ x = 96;  t = 'New';     sub = 'Opt-in' },
    @{ x = 336; t = 'Engaged'; sub = 'Opens / clicks' },
    @{ x = 576; t = 'At-risk'; sub = '30d quiet' },
    @{ x = 816; t = 'VIP';     sub = 'High value' }
  )
  $penL = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(180, 100, 116, 139), 3)
  $midY = 310
  for ($i = 0; $i -lt 3; $i++) {
    $x1 = $nodes[$i].x + 130
    $x2 = $nodes[$i + 1].x + 10
    $g.DrawLine($penL, $x1, $midY, $x2, $midY)
    $ax = ($x1 + $x2) / 2 - 6
    $pts = @(
      [System.Drawing.Point]::new([int]$ax, [int]($midY - 5)),
      [System.Drawing.Point]::new([int]($ax + 12), [int]$midY),
      [System.Drawing.Point]::new([int]$ax, [int]($midY + 5))
    )
    $g.FillPolygon((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(200, 100, 116, 139))), $pts)
  }
  $penL.Dispose()
  foreach ($n in $nodes) {
    $gp = New-RoundRectPath $n.x 240 200 120 16
    $gb = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
    $g.FillPath($gb, $gp)
    $gb.Dispose()
    $penN = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(220, 203, 213, 225), 1.5)
    $g.DrawPath($penN, $gp)
    $penN.Dispose()
    $gp.Dispose()
    Draw-TextCenteredInRect $g $n.t $n.x 252 200 32 16 $true $script:Cink
    Draw-TextCenteredInRect $g $n.sub $n.x 288 200 22 10 $false $script:Cmuted
  }
  $tagBar = New-RoundRectPath 72 420 1056 160 16
  $tb = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
  $g.FillPath($tb, $tagBar)
  $tb.Dispose()
  $tagBar.Dispose()
  $penB = New-Object System.Drawing.Pen ($script:Cborder), 1
  $g.DrawPath($penB, (New-RoundRectPath 72 420 1056 160 16))
  $penB.Dispose()
  Draw-Text $g 'Merge fields · custom tags · automation rules' 100 442 12 $false $script:Cmuted
  Draw-Text $g 'welcome_series   product_A   last_purchase   geo_region' 100 472 13 $false $script:Cink
  Draw-Text $g 'Outcome: fewer batch blasts, more relevant journeys.' 100 520 12 $false $script:Cmuted
  $g.Dispose()
  Save-Png $bmp (Join-Path $dir 'portfolio-05.png')
}

# 06 — KPI: executive dashboard tone (credible metrics, not nightclub neon)
function Write-Portfolio06 {
  $w = 1200; $h = 750
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
  Fill-CanvasDark $g $w $h
  Draw-Badge $g 'Reporting & optimization' 48 32
  Draw-Text $g 'Campaign performance snapshot' 48 78 26 $true ([System.Drawing.Color]::White)
  Draw-Text $g 'Benchmarks · trends · next tests' 48 112 12 $false ([System.Drawing.Color]::FromArgb(185, 148, 163, 184))
  $kpis = @(
    @{ v = '26.2%'; l = 'Open rate';  d = 'vs. industry avg' },
    @{ v = '3.4%';  l = 'Click rate'; d = 'CTA placement A' },
    @{ v = '0.08%'; l = 'Unsubscribe'; d = 'within goal' }
  )
  for ($k = 0; $k -lt 3; $k++) {
    $kx = 56 + $k * 368
    Fill-GlassDark $g $kx 154 340 130 14
    Draw-Text $g $kpis[$k].v ($kx + 24) 172 30 $true ([System.Drawing.Color]::White)
    Draw-Text $g $kpis[$k].l ($kx + 24) 218 12 $false ([System.Drawing.Color]::FromArgb(175, 148, 163, 184))
    Draw-Text $g $kpis[$k].d ($kx + 24) 242 11 $false ([System.Drawing.Color]::FromArgb(130, 148, 163, 184))
  }
  $chart = New-RoundRectPath 56 318 1088 360 20
  $ch = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(30, 255, 255, 255))
  $g.FillPath($ch, $chart)
  $ch.Dispose()
  $chart.Dispose()
  $penCh = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(45, 148, 163, 184), 1)
  $pathCh = New-RoundRectPath 56 318 1088 360 20
  $g.DrawPath($penCh, $pathCh)
  $penCh.Dispose()
  $pathCh.Dispose()
  Draw-Text $g 'Opens by send (last 8 campaigns)' 88 348 12 $false ([System.Drawing.Color]::FromArgb(160, 148, 163, 184))
  $chartBottom = 650
  $heights = @(48, 76, 42, 92, 58, 70, 46, 82)
  for ($i = 0; $i -lt 8; $i++) {
    $hx = $heights[$i]
    $bx = 120 + $i * 112
    $top = $chartBottom - $hx
    $grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
      [System.Drawing.Rectangle]::new($bx, $top, 52, $hx),
      [System.Drawing.Color]::FromArgb(255, 59, 130, 246),
      [System.Drawing.Color]::FromArgb(255, 99, 102, 241),
      [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
    $rp = New-RoundRectPath $bx $top 52 $hx 7
    $g.FillPath($grad, $rp)
    $grad.Dispose()
    $rp.Dispose()
  }
  Draw-Text $g 'Next: A/B subject lines · segment by interest · send-time tests' 88 668 12 $false ([System.Drawing.Color]::FromArgb(155, 148, 163, 184))
  $g.Dispose()
  Save-Png $bmp (Join-Path $dir 'portfolio-06.png')
}

Write-Portfolio01
Write-Portfolio02
Write-Portfolio03
Write-Portfolio04
Write-Portfolio05
Write-Portfolio06

$sample = Join-Path $dir 'portfolio-showcase-sample.png'
if (Test-Path $sample) {
  Copy-Item $sample (Join-Path $dir 'portfolio-01.png') -Force
  Write-Host "portfolio-01.png from portfolio-showcase-sample.png"
}

$p1 = Join-Path $dir 'portfolio-01.png'
if (Test-Path $p1) {
  Copy-Item $p1 (Join-Path $dir 'hero-email-preview.png') -Force
  Write-Host "hero-email-preview.png synced from portfolio-01.png"
}

Write-Host "Done: $dir"
