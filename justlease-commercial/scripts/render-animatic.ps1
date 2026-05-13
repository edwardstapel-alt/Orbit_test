# Render 30s 1920x1080 MP4-animatic (zelfde output als render-animatic.sh).
# Vereist: ffmpeg in PATH (bijv. https://www.gyan.dev/ffmpeg/builds/ of winget install ffmpeg).
# Optioneel: $env:FONT_BOLD en $env:FONT_REG naar .ttf-paden (anders: Windows Segoe UI).

$ErrorActionPreference = "Stop"
# PSScriptRoot = ...\justlease-commercial\scripts
$Root = Split-Path -Parent $PSScriptRoot
$Out = Join-Path $Root "output"
$Tmp = Join-Path $Out "tmp"
New-Item -ItemType Directory -Force -Path $Tmp | Out-Null

function FfmpegPath([string]$p) {
  return ($p -replace "\\", "/")
}

$fb = $env:FONT_BOLD
$fr = $env:FONT_REG
if (-not $fb -or -not (Test-Path $fb)) {
  $fb = Join-Path $env:WINDIR "Fonts\segoeuib.ttf"
}
if (-not $fr -or -not (Test-Path $fr)) {
  $fr = Join-Path $env:WINDIR "Fonts\segoeui.ttf"
}
if (-not (Test-Path $fb) -or -not (Test-Path $fr)) {
  Write-Error "Geen fonts gevonden. Installeer Segoe UI of zet FONT_BOLD en FONT_REG naar volledige paden naar .ttf (bijv. NotoSans-Bold.ttf)."
}

$FB = FfmpegPath $fb
$FR = FfmpegPath $fr
$TMP = FfmpegPath $Tmp

function Write-Utf8NoBom([string]$Path, [string]$Text) {
  $utf8 = New-Object System.Text.UTF8Encoding $false
  [System.IO.File]::WriteAllText($Path, $Text, $utf8)
}

function Invoke-Seg([string]$Name, [string]$ColorHex, [double]$DurSec, [string]$Vf) {
  $outMp4 = Join-Path $Tmp "$Name.mp4"
  $args = @(
    "-hide_banner", "-y", "-threads", "0",
    "-f", "lavfi", "-i", "color=c=0x${ColorHex}:s=1920x1080:d=${DurSec}:r=30",
    "-filter_complex", "[0:v]format=yuv444p,$Vf[v]",
    "-map", "[v]",
    "-c:v", "libx264", "-preset", "fast", "-crf", "19", "-pix_fmt", "yuv420p", "-r", "30",
    $outMp4
  )
  & ffmpeg @args
  if ($LASTEXITCODE -ne 0) { throw "ffmpeg scene $Name faalde (exit $LASTEXITCODE)" }
}

Write-Utf8NoBom (Join-Path $Tmp "s1a.txt") "STRESS OVER WÉÉR EEN REPARATIE?"
Write-Utf8NoBom (Join-Path $Tmp "s1b.txt") "DIE TIJD IS VOORBIJ."
Write-Utf8NoBom (Join-Path $Tmp "e800.txt") "€800"
Write-Utf8NoBom (Join-Path $Tmp "e1200.txt") "€1.200"

$vf1 = @"
drawtext=fontfile=$FB:fontsize=78:fontcolor=0x0F4578:textfile=$TMP/s1a.txt:x=(w-text_w)/2:y=h*0.30,
drawtext=fontfile=$FB:fontsize=64:fontcolor=0xE85D04:textfile=$TMP/s1b.txt:x=(w-text_w)/2:y=h*0.404,
drawtext=fontfile=$FR:fontsize=52:fontcolor=0xB71C1C:textfile=$TMP/e800.txt:x=150:y=h*0.58:box=1:boxcolor=white@0.65:boxborderw=20,
drawtext=fontfile=$FR:fontsize=52:fontcolor=0xB71C1C:textfile=$TMP/e1200.txt:x=w-460:y=h*0.65:box=1:boxcolor=white@0.65:boxborderw=20,
drawtext=fontfile=$FR:fontsize=110:fontcolor=0xC62828:text='⚠':x=520:y=h*0.52,
drawtext=fontfile=$FR:fontsize=110:fontcolor=0xC62828:text='⚠':x=w-590:y=h*0.58
"@ -replace "`r`n", "" -replace "`n", ""

Invoke-Seg "scene1" "EDEEF4" 5 $vf1

Write-Utf8NoBom (Join-Path $Tmp "s2lr.txt") "ÉÉN VAST MAANDBEDRAG"
Write-Utf8NoBom (Join-Path $Tmp "s2ch.txt") "GEEN CHAOS. WEL OVERZICHT."

$vf2 = @"
drawbox=x=0:y=0:w=960:h=1080:color=0xE4EAF2:t=fill,
drawbox=x=960:y=0:w=960:h=1080:color=0xF26522:t=fill,
drawtext=fontfile=$FR:fontsize=42:fontcolor=0x1C3B60:text='Verzekering':x=90:y=h*0.20,
drawtext=fontfile=$FR:fontsize=42:fontcolor=0x1C3B60:text='Wegenbelasting':x=90:y=h*0.27,
drawtext=fontfile=$FR:fontsize=42:fontcolor=0x1C3B60:text='Onderhoud':x=90:y=h*0.34,
drawtext=fontfile=$FR:fontsize=42:fontcolor=0x1C3B60:text='Reparaties':x=90:y=h*0.41,
drawtext=fontfile=$FR:fontsize=42:fontcolor=0x1C3B60:text='Banden':x=90:y=h*0.48,
drawtext=fontfile=$FR:fontsize=42:fontcolor=0x1C3B60:text='Pechhulp':x=90:y=h*0.55,
drawtext=fontfile=$FB:fontsize=68:fontcolor=white:textfile=$TMP/s2lr.txt:x=960+(960-text_w)/2:y=h*0.36,
drawtext=fontfile=$FB:fontsize=54:fontcolor=white:textfile=$TMP/s2ch.txt:x=960+(960-text_w)/2:y=h*0.52,
drawtext=fontfile=$FR:fontsize=36:fontcolor=0x2E4F7A:text='— losse posten':x=90:y=h*0.68
"@ -replace "`r`n", "" -replace "`n", ""

Invoke-Seg "scene2" "FFFFFF" 5 $vf2

Write-Utf8NoBom (Join-Path $Tmp "s3head.txt") "7 ZEKERHEDEN"
Write-Utf8NoBom (Join-Path $Tmp "s3sub.txt") "ALLES HELDER. ALLES INBEGREPEN."

$seg3Base = @"
drawbox=x=880:y=0:w=1040:h=1080:color=0xF26522:t=fill,
drawbox=x=100:y=150:w=740:h=700:color=0xCDE5F7@0.45:t=fill,
drawtext=fontfile=$FB:fontsize=44:fontcolor=0x0F4578:text='RENAULT TWINGO (HERO)':x=140:y=360,
drawtext=fontfile=$FR:fontsize=34:fontcolor=0x1C3B60:text='Vervang dit vlak door je studiofoto':x=140:y=430,
drawtext=fontfile=$FB:fontsize=86:fontcolor=0x0F4578:textfile=$TMP/s3head.txt:x=920+(w-920-text_w)/2:y=h*0.10,
drawtext=fontfile=$FB:fontsize=48:fontcolor=white:textfile=$TMP/s3sub.txt:x=920+(w-920-text_w)/2:y=h*0.22,
drawtext=fontfile=$FR:fontsize=30:fontcolor=white:text='Keurmerk Private Lease':x=920+(w-920-text_w)/2:y=h*0.90
"@ -replace "`r`n", "" -replace "`n", ""

$vf3 = "$seg3Base," + @"
drawtext=fontfile=$FR:fontsize=40:fontcolor=white:enable='gte(t\,0.35)':text='✓  Verzekering':x=940:y=320,
drawtext=fontfile=$FR:fontsize=40:fontcolor=white:enable='gte(t\,1.15)':text='✓  Wegenbelasting':x=940:y=388,
drawtext=fontfile=$FR:fontsize=40:fontcolor=white:enable='gte(t\,1.95)':text='✓  Onderhoud':x=940:y=456,
drawtext=fontfile=$FR:fontsize=40:fontcolor=white:enable='gte(t\,2.75)':text='✓  Reparatie':x=940:y=524,
drawtext=fontfile=$FR:fontsize=40:fontcolor=white:enable='gte(t\,3.55)':text='✓  Banden':x=940:y=592,
drawtext=fontfile=$FR:fontsize=40:fontcolor=white:enable='gte(t\,4.35)':text='✓  Pechhulp':x=940:y=660,
drawtext=fontfile=$FR:fontsize=40:fontcolor=white:enable='gte(t\,5.15)':text='✓  Vervangend vervoer':x=940:y=728
"@ -replace "`r`n", "" -replace "`n", ""

Invoke-Seg "scene3" "FFFFFF" 7 $vf3

Write-Utf8NoBom (Join-Path $Tmp "s4head.txt") "GEEN VERRASSINGEN AAN HET EINDE."

$vf4 = @"
drawbox=x=120:y=200:w=780:h=720:color=white@0.92:t=fill,
drawbox=x=1020:y=200:w=780:h=720:color=white@0.92:t=fill,
drawtext=fontfile=$FB:fontsize=46:fontcolor=0xC62828:text='VAGE INSPECTIE?':x=120+(780-text_w)/2:y=260,
drawtext=fontfile=$FB:fontsize=46:fontcolor=0x0F4578:text='EERLIJKE INNAMEMATRIX':x=1020+(780-text_w)/2:y=260,
drawtext=fontfile=$FR:fontsize=44:fontcolor=0xC62828:text='✕  Onduidelijke regels':x=180:y=380,
drawtext=fontfile=$FR:fontsize=44:fontcolor=0xC62828:text='✕  Vage kosten':x=180:y=460,
drawtext=fontfile=$FR:fontsize=44:fontcolor=0xC62828:text='✕  Spanning voor intrek':x=180:y=540,
drawtext=fontfile=$FR:fontsize=44:fontcolor=0x1565C0:text='✓  Vaste matrix':x=1080:y=380,
drawtext=fontfile=$FR:fontsize=44:fontcolor=0x1565C0:text='✓  Transparante punten':x=1080:y=460,
drawtext=fontfile=$FR:fontsize=44:fontcolor=0x1565C0:text='✓  Duidelijke goedkeuring':x=1080:y=540,
drawtext=fontfile=$FR:fontsize=34:fontcolor=0x37474F:text='Onafhankelijke inspecteur + tablet (free footage)':x=(w-text_w)/2:y=120,
drawtext=fontfile=$FB:fontsize=56:fontcolor=0x0F4578:textfile=$TMP/s4head.txt:x=(w-text_w)/2:y=h*0.88
"@ -replace "`r`n", "" -replace "`n", ""

Invoke-Seg "scene4" "F3F5F8" 5 $vf4

Write-Utf8NoBom (Join-Path $Tmp "s5a.txt") "SLIMMER MET JE GELD."
Write-Utf8NoBom (Join-Path $Tmp "s5b.txt") "MEER VRIJHEID."

$vf5 = @"
drawtext=fontfile=$FB:fontsize=86:fontcolor=0x0F4578:textfile=$TMP/s5a.txt:x=(w-text_w)/2:y=h*0.36,
drawtext=fontfile=$FB:fontsize=86:fontcolor=0xE85D04:textfile=$TMP/s5b.txt:x=(w-text_w)/2:y=h*0.50,
drawtext=fontfile=$FR:fontsize=40:fontcolor=0x37474F:text='Weekendrit — laad je eigen beelden in':x=(w-text_w)/2:y=h*0.66
"@ -replace "`r`n", "" -replace "`n", ""

Invoke-Seg "scene5" "FFF8F0" 5 $vf5

Write-Utf8NoBom (Join-Path $Tmp "s6a.txt") "DIT IS DE SLIMME DEAL."
Write-Utf8NoBom (Join-Path $Tmp "s6b.txt") "GA NAAR JUSTLEASE.NL"
Write-Utf8NoBom (Join-Path $Tmp "s6brand.txt") "JustLease"

$vf6 = @"
drawbox=x=720:y=0:w=1200:h=1080:color=0xF26522:t=fill,
drawtext=fontfile=$FB:fontsize=38:fontcolor=0x0F4578:textfile=$TMP/s6brand.txt:x=120:y=120,
drawtext=fontfile=$FB:fontsize=72:fontcolor=0x0F4578:textfile=$TMP/s6a.txt:x=120:y=h*0.38,
drawtext=fontfile=$FB:fontsize=60:fontcolor=white:textfile=$TMP/s6b.txt:x=120:y=h*0.56,
drawtext=fontfile=$FR:fontsize=36:fontcolor=white:text='Renault Twingo':x=120:y=h*0.72
"@ -replace "`r`n", "" -replace "`n", ""

Invoke-Seg "scene6" "FFFFFF" 3 $vf6

$listPath = Join-Path $Tmp "list.txt"
$s1 = FfmpegPath (Join-Path $Tmp "scene1.mp4")
$s2 = FfmpegPath (Join-Path $Tmp "scene2.mp4")
$s3 = FfmpegPath (Join-Path $Tmp "scene3.mp4")
$s4 = FfmpegPath (Join-Path $Tmp "scene4.mp4")
$s5 = FfmpegPath (Join-Path $Tmp "scene5.mp4")
$s6 = FfmpegPath (Join-Path $Tmp "scene6.mp4")
$listBody = "file '$s1'`nfile '$s2'`nfile '$s3'`nfile '$s4'`nfile '$s5'`nfile '$s6'`n"
Write-Utf8NoBom $listPath $listBody

$muxVideo = Join-Path $Tmp "mux-video.mp4"
& ffmpeg -hide_banner -y -f concat -safe 0 -i $listPath -c:v libx264 -preset fast -crf 19 -pix_fmt yuv420p -r 30 $muxVideo
if ($LASTEXITCODE -ne 0) { throw "ffmpeg concat faalde" }

$vid = Join-Path $Out "justlease-30s-animatic.mp4"
& ffmpeg -hide_banner -y -i $muxVideo -f lavfi -i "anullsrc=channel_layout=stereo:sample_rate=48000" `
  -filter_complex "[1:a]atrim=duration=30,asetpts=PTS-STARTPTS[a]" `
  -map 0:v -map "[a]" -shortest -c:v copy -c:a aac -b:a 160k $vid
if ($LASTEXITCODE -ne 0) { throw "ffmpeg mux audio faalde" }

Write-Host "Klaar: $vid"
