# 打包玩家用 Release zip
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$dist = Join-Path $root "dist"
$stage = Join-Path $dist "stage"
$version = "1.1.0"
$zipPath = Join-Path $dist "Wasteland3_Traditional_Chinese_Mod_v$version.zip"

$required = @(
    "font_engine\winhttp.dll",
    "font_engine\dotnet\coreclr.dll",
    "font_engine\BepInEx\core\BepInEx.Unity.IL2CPP.dll",
    "font_engine\BepInEx\plugins\WL3CJKFontPatcher.dll",
    "font_engine\arialuni_sdf_u2019",
    "localization\oei_assets_stringtabledata_portuguese_a7cac1038f64de16710ef4c000600b90.bundle"
)
foreach ($r in $required) {
    if (-not (Test-Path (Join-Path $root $r))) {
        Write-Host "[錯誤] 缺少 $r" -ForegroundColor Red
        exit 1
    }
}

# 同步最新建置的插件（若有）
$built = Join-Path $root "src\WL3CJKFontPatcher\bin\Release\WL3CJKFontPatcher.dll"
if (Test-Path $built) {
    Copy-Item $built (Join-Path $root "font_engine\BepInEx\plugins\WL3CJKFontPatcher.dll") -Force
}

if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Force -Path $stage | Out-Null

$include = @(
    "一鍵安裝.bat", "一鍵還原.bat",
    "install.ps1", "uninstall.ps1",
    "README.md", "LICENSE",
    "localization", "font_engine"
)
foreach ($item in $include) {
    $src = Join-Path $root $item
    if (-not (Test-Path $src)) { Write-Host "[略過] $item"; continue }
    Copy-Item $src (Join-Path $stage $item) -Recurse -Force
}

# 玩家包不必附帶開發用 src、changelog 可留
New-Item -ItemType Directory -Force -Path $dist | Out-Null
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
Compress-Archive -Path (Join-Path $stage "*") -DestinationPath $zipPath -Force
Write-Host "打包完成: $zipPath" -ForegroundColor Green
