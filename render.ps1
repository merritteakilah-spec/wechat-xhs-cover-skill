<#
.SYNOPSIS
  把简笔画封面 SVG 渲染成高清 PNG（Chrome headless）。
  公众号 2.35:1 / 小红书 3:4 双预设，背景纯白。
.DESCRIPTION
  不指定 -Out 时，PNG 自动落到「桌面\简笔画图片\<同名>.png」（文件夹不存在会自动创建）。
.EXAMPLE
  .\render.ps1 -Svg "cover_gzh.svg" -Preset gzh -Scale 4
  .\render.ps1 -Svg "cover_xhs.svg" -Preset xhs -Scale 3
  .\render.ps1 -Svg "cover_gzh.svg" -Preset gzh -Out "D:\out\封面_公众号.png" -Scale 4
#>
param(
  [Parameter(Mandatory=$true)][string]$Svg,
  [ValidateSet('gzh','xhs','custom')][string]$Preset = 'gzh',
  [int]$Width = 0,
  [int]$Height = 0,
  [string]$Out = '',
  [string]$OutDir = '',
  [int]$Scale = 4
)

switch ($Preset) {
  'gzh' { if (-not $Width) { $Width = 1175 }; if (-not $Height) { $Height = 500 } }   # 公众号 2.35:1
  'xhs' { if (-not $Width) { $Width = 900 };  if (-not $Height) { $Height = 1200 } }  # 小红书 3:4
}
if ($Width -le 0 -or $Height -le 0) { throw "custom 预设需同时给 -Width 和 -Height" }

$svgFull = (Resolve-Path $Svg).Path
$svgName = Split-Path $svgFull -Leaf
$htmlPath = [System.IO.Path]::ChangeExtension($svgFull, '.render.html')
$html = "<!doctype html><meta charset=""utf-8""><style>html,body{margin:0;padding:0;background:#ffffff}img{display:block;width:${Width}px;height:${Height}px}</style><img src=""$svgName"">"
$html | Out-File -FilePath $htmlPath -Encoding utf8

# 输出路径：未指定 -Out 时，默认落到「桌面\简笔画图片」并自动建文件夹
if (-not $Out) {
  if (-not $OutDir) {
    $desktop = [Environment]::GetFolderPath('Desktop')
    $OutDir = Join-Path $desktop '简笔画图片'
  }
  if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }
  $base = [System.IO.Path]::GetFileNameWithoutExtension($svgFull)
  $Out = Join-Path $OutDir "$base.png"
}

$chrome = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $chrome) { throw "找不到 Chrome / Edge，请先安装其一" }

$fileUrl = "file:///" + ($htmlPath -replace '\\','/')
if (Test-Path $Out) { Remove-Item $Out -Force }

$chromeArgs = @(
  "--headless=new","--disable-gpu","--hide-scrollbars",
  "--force-device-scale-factor=$Scale",
  "--window-size=$Width,$Height",
  "--default-background-color=ffffffff",
  "--screenshot=$Out",
  $fileUrl
)
& $chrome @chromeArgs | Out-Null
Start-Sleep -Milliseconds 400
Remove-Item $htmlPath -Force -ErrorAction SilentlyContinue

if (Test-Path $Out) {
  Add-Type -AssemblyName System.Drawing
  $img = [System.Drawing.Image]::FromFile($Out)
  Write-Output ("OK  " + $Out + "  (" + $img.Width + "x" + $img.Height + ")")
  $img.Dispose()
} else {
  Write-Output ("FAIL  " + $Out)
}
