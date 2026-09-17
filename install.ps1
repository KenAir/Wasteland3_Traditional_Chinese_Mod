# ===============================================================================
#   Wasteland 3 (荒野遊俠 3) - 繁體中文化與字型修復安裝程式
# ===============================================================================
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "荒野遊俠 3 (Wasteland 3) - 繁體中文化與字型修復安裝程式"

Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host "  荒野遊俠 3 (Wasteland 3)" -ForegroundColor Yellow
Write-Host "  繁體中文本地化 + CJK 字型修復（BepInEx 6.0.0-pre.2 IL2CPP）" -ForegroundColor Yellow
Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host ""

$proc = Get-Process -Name "WL3" -ErrorAction SilentlyContinue
if (-not $proc) { $proc = Get-Process -Name "Wasteland 3" -ErrorAction SilentlyContinue }
if ($proc) {
    Write-Host "[警告] 請先完全退出遊戲後再安裝。" -ForegroundColor Red
    Read-Host "按 Enter 鍵退出..."
    exit 1
}

$scriptDir = $PSScriptRoot
$gameDir = $null

if (Test-Path (Join-Path $scriptDir "WL3.exe")) {
    $gameDir = $scriptDir
} elseif (Test-Path (Join-Path (Join-Path $scriptDir "..") "WL3.exe")) {
    $gameDir = (Resolve-Path (Join-Path $scriptDir "..")).Path
}

if (-not $gameDir) {
    foreach ($rk in @(
        "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040",
        "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040"
    )) {
        $instLoc = (Get-ItemProperty -Path $rk -ErrorAction SilentlyContinue).InstallLocation
        if ($instLoc -and (Test-Path (Join-Path $instLoc "WL3.exe"))) {
            $gameDir = $instLoc
            break
        }
    }
}

if (-not $gameDir) {
    $steamPath = (Get-ItemProperty -Path "HKCU:\Software\Valve\Steam" -Name "SteamPath" -ErrorAction SilentlyContinue).SteamPath
    if ($steamPath) {
        $vdf = Join-Path $steamPath "steamapps\libraryfolders.vdf"
        if (Test-Path $vdf) {
            foreach ($line in (Get-Content $vdf -ErrorAction SilentlyContinue)) {
                if ($line.Contains("path")) {
                    $parts = $line.Split('"')
                    if ($parts.Length -ge 4) {
                        $p = Join-Path ($parts[3].Replace("\\", "\")) "steamapps\common\Wasteland 3"
                        if (Test-Path (Join-Path $p "WL3.exe")) { $gameDir = $p; break }
                    }
                }
            }
        }
    }
}

if (-not $gameDir) {
    foreach ($d in (Get-PSDrive -PSProvider FileSystem | Select-Object -ExpandProperty Root)) {
        foreach ($cand in @(
            "SteamLibrary\steamapps\common\Wasteland 3",
            "Program Files (x86)\Steam\steamapps\common\Wasteland 3",
            "Steam\steamapps\common\Wasteland 3",
            "Games\Wasteland 3",
            "GOG Games\Wasteland 3"
        )) {
            $p = Join-Path $d $cand
            if (Test-Path (Join-Path $p "WL3.exe")) { $gameDir = $p; break }
        }
        if ($gameDir) { break }
    }
}

while (-not $gameDir) {
    Write-Host "請將含 WL3.exe 的遊戲目錄拖曳至此，或輸入完整路徑：" -ForegroundColor Cyan
    $inputDir = Read-Host "路徑 / Path"
    if ($inputDir) {
        $cleanDir = $inputDir.Trim('"').Trim("'").Trim()
        if (Test-Path (Join-Path $cleanDir "WL3.exe")) { $gameDir = $cleanDir; break }
        Write-Host "[錯誤] 找不到 WL3.exe" -ForegroundColor Red
    }
}

Write-Host "[已鎖定遊戲目錄]: $gameDir" -ForegroundColor Green
Write-Host ""

$srcLocDir = Join-Path $scriptDir "localization"
$srcRuntime = Join-Path $scriptDir "font_engine"
$bundleName = "oei_assets_stringtabledata_portuguese_a7cac1038f64de16710ef4c000600b90.bundle"
$srcBundle = Join-Path $srcLocDir $bundleName
$srcPatcher = Join-Path $srcRuntime "BepInEx\plugins\WL3CJKFontPatcher.dll"
$srcFont = Join-Path $srcRuntime "arialuni_sdf_u2019"
$srcWinHttp = Join-Path $srcRuntime "winhttp.dll"
$srcCoreClr = Join-Path $srcRuntime "dotnet\coreclr.dll"
$srcEntry = Join-Path $srcRuntime "BepInEx\core\BepInEx.Unity.IL2CPP.dll"

$missing = @()
foreach ($pair in @(
    @{ Path = $srcBundle; Name = "localization\$bundleName" },
    @{ Path = $srcPatcher; Name = "font_engine\BepInEx\plugins\WL3CJKFontPatcher.dll" },
    @{ Path = $srcFont; Name = "font_engine\arialuni_sdf_u2019" },
    @{ Path = $srcWinHttp; Name = "font_engine\winhttp.dll" },
    @{ Path = $srcCoreClr; Name = "font_engine\dotnet\coreclr.dll" },
    @{ Path = $srcEntry; Name = "font_engine\BepInEx\core\BepInEx.Unity.IL2CPP.dll" }
)) {
    if (-not (Test-Path $pair.Path)) { $missing += $pair.Name }
}
if ($missing.Count -gt 0) {
    Write-Host "[錯誤] 安裝包不完整，缺少：" -ForegroundColor Red
    $missing | ForEach-Object { Write-Host "  - $_" -ForegroundColor Yellow }
    Read-Host "按 Enter 鍵退出..."
    exit 1
}

# ---- 1/2 語言包 ----
Write-Host "[1/2] 安裝繁體中文語言包（Português 槽）..." -ForegroundColor Cyan
$destBundleDir = Join-Path $gameDir "WL3_Data\StreamingAssets\aa\StandaloneWindows64"
if (-not (Test-Path $destBundleDir)) {
    New-Item -ItemType Directory -Path $destBundleDir -Force | Out-Null
}
$destBundlePath = Join-Path $destBundleDir $bundleName
$bakBundlePath = Join-Path $destBundleDir ($bundleName + ".original.bak")
if ((Test-Path $destBundlePath) -and (-not (Test-Path $bakBundlePath))) {
    $existingSize = (Get-Item $destBundlePath).Length
    if ($existingSize -lt 3000000) {
        Write-Host "      -> 備份官方葡萄牙語包" -ForegroundColor Gray
        Copy-Item $destBundlePath $bakBundlePath -Force
    }
}
Copy-Item $srcBundle $destBundlePath -Force
Write-Host "      -> 語言包完成" -ForegroundColor Green

# ---- 2/2 runtime overlay（BepInEx 6 + 字型 + 插件）----
Write-Host ""
Write-Host "[2/2] 部署 BepInEx 6.0.0-pre.2 IL2CPP + 字型插件..." -ForegroundColor Cyan

# 複製 font_engine 根目錄檔案（勿刪遊戲既有 interop／config）
Copy-Item (Join-Path $srcRuntime "winhttp.dll") (Join-Path $gameDir "winhttp.dll") -Force
Copy-Item (Join-Path $srcRuntime "doorstop_config.ini") (Join-Path $gameDir "doorstop_config.ini") -Force
Copy-Item (Join-Path $srcRuntime "arialuni_sdf_u2019") (Join-Path $gameDir "arialuni_sdf_u2019") -Force
if (Test-Path (Join-Path $srcRuntime ".doorstop_version")) {
    Copy-Item (Join-Path $srcRuntime ".doorstop_version") (Join-Path $gameDir ".doorstop_version") -Force
}

# dotnet（與 BepInEx 同級）
$destDotnet = Join-Path $gameDir "dotnet"
if (Test-Path $destDotnet) { Remove-Item $destDotnet -Recurse -Force }
Copy-Item (Join-Path $srcRuntime "dotnet") $destDotnet -Recurse -Force

# BepInEx core / patchers / plugins（保留遊戲已產生的 config、interop、cache、LogOutput）
$destBep = Join-Path $gameDir "BepInEx"
foreach ($sub in @("core", "patchers", "plugins")) {
    $from = Join-Path $srcRuntime "BepInEx\$sub"
    $to = Join-Path $destBep $sub
    if (Test-Path $to) { Remove-Item $to -Recurse -Force }
    if (Test-Path $from) {
        New-Item -ItemType Directory -Force -Path (Split-Path $to) | Out-Null
        Copy-Item $from $to -Recurse -Force
    }
}
# 確保新插件在最後覆蓋
New-Item -ItemType Directory -Force -Path (Join-Path $destBep "plugins") | Out-Null
Copy-Item $srcPatcher (Join-Path $destBep "plugins\WL3CJKFontPatcher.dll") -Force

# 移除舊版進入點，避免 Doorstop 誤載
$stale = Join-Path $destBep "core\BepInEx.IL2CPP.dll"
if (Test-Path $stale) { Remove-Item $stale -Force -ErrorAction SilentlyContinue }
$verDll = Join-Path $gameDir "version.dll"
if (Test-Path $verDll) { Remove-Item $verDll -Force -ErrorAction SilentlyContinue }

# boot.config
$boot = Join-Path $gameDir "WL3_Data\boot.config"
if ((Test-Path $boot) -and ((Get-Content $boot -Raw) -notmatch '(?i)doorstop-enabled')) {
    Add-Content -Path $boot -Value "doorstop-enabled=true"
    Write-Host "      -> 已寫入 boot.config doorstop-enabled=true" -ForegroundColor Gray
}

Write-Host "      -> Runtime 部署完成" -ForegroundColor Green

# ---- 驗證 ----
Write-Host ""
$ok = $true
foreach ($c in @(
    @{ Path = $destBundlePath; Label = "繁中 language bundle" },
    @{ Path = (Join-Path $gameDir "winhttp.dll"); Label = "winhttp.dll" },
    @{ Path = (Join-Path $gameDir "dotnet\coreclr.dll"); Label = "dotnet\coreclr.dll" },
    @{ Path = (Join-Path $gameDir "BepInEx\core\BepInEx.Unity.IL2CPP.dll"); Label = "BepInEx.Unity.IL2CPP.dll" },
    @{ Path = (Join-Path $gameDir "BepInEx\plugins\WL3CJKFontPatcher.dll"); Label = "WL3CJKFontPatcher.dll" },
    @{ Path = (Join-Path $gameDir "arialuni_sdf_u2019"); Label = "arialuni_sdf_u2019" }
)) {
    if (Test-Path $c.Path) {
        Write-Host "  [OK] $($c.Label)" -ForegroundColor Green
    } else {
        Write-Host "  [--] $($c.Label)" -ForegroundColor Red
        $ok = $false
    }
}

Write-Host ""
if ($ok) {
    Write-Host "===============================================================================" -ForegroundColor Green
    Write-Host "[安裝成功]" -ForegroundColor Green
    Write-Host "1. 啟動遊戲（應出現 BepInEx 控制台）" -ForegroundColor White
    Write-Host "2. OPTIONS -> LANGUAGE -> Português" -ForegroundColor White
    Write-Host "3. 確認 LogOutput.log 有 WL3CJKFontPatcher / 已就緒 TMP 字型" -ForegroundColor White
    Write-Host "===============================================================================" -ForegroundColor Green
} else {
    Write-Host "[警告] 部份檔案驗證失敗，請檢查遊戲目錄寫入權限。" -ForegroundColor Red
}

Write-Host ""
if (-not $env:SILENT_TEST) {
    Read-Host "按 Enter 鍵結束..."
}
