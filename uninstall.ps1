# ===============================================================================
#   Wasteland 3 (荒野遊俠 3) - 繁體中文化與字型修復還原程式
# ===============================================================================
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "荒野遊俠 3 (Wasteland 3) - 還原原始英文/官方設定"

Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host "  荒野遊俠 3 (Wasteland 3) - 模組還原程式 (Uninstaller)" -ForegroundColor Yellow
Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host ""

# 1. 檢測遊戲是否正在運行
$proc = Get-Process -Name "WL3" -ErrorAction SilentlyContinue
if (-not $proc) {
    $proc = Get-Process -Name "Wasteland 3" -ErrorAction SilentlyContinue
}

if ($proc) {
    Write-Host "[警告 / WARNING] 偵測到遊戲正在運行中，請先退出遊戲！" -ForegroundColor Red
    Read-Host "按 Enter 鍵退出..."
    exit 1
}

# 2. 自動定位遊戲安裝根目錄
$scriptDir = $PSScriptRoot
$gameDir = $null

if (Test-Path (Join-Path $scriptDir "WL3.exe")) {
    $gameDir = $scriptDir
} elseif (Test-Path (Join-Path (Join-Path $scriptDir "..") "WL3.exe")) {
    $gameDir = (Resolve-Path (Join-Path $scriptDir "..")).Path
}

if (-not $gameDir) {
    $regKeys = @(
        "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040",
        "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040"
    )
    foreach ($rk in $regKeys) {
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
        foreach ($cand in @("SteamLibrary\steamapps\common\Wasteland 3", "Program Files (x86)\Steam\steamapps\common\Wasteland 3", "Steam\steamapps\common\Wasteland 3", "Games\Wasteland 3")) {
            $checkPath = Join-Path $d $cand
            if (Test-Path (Join-Path $checkPath "WL3.exe")) { $gameDir = $checkPath; break }
        }
        if ($gameDir) { break }
    }
}

while (-not $gameDir) {
    Write-Host "請直接將包含 WL3.exe 的遊戲主目錄拖曳至此視窗，或輸入完整路徑：" -ForegroundColor Cyan
    $inputDir = Read-Host "路徑 / Path"
    if ($inputDir) {
        $cleanDir = $inputDir.Trim('"').Trim("'").Trim()
        if (Test-Path (Join-Path $cleanDir "WL3.exe")) { $gameDir = $cleanDir; break }
    }
}

Write-Host "[已鎖定遊戲目錄]: $gameDir" -ForegroundColor Green
Write-Host ""

# 3. 還原語言包
$bundleName = "oei_assets_stringtabledata_portuguese_a7cac1038f64de16710ef4c000600b90.bundle"
$destBundleDir = Join-Path $gameDir "WL3_Data\StreamingAssets\aa\StandaloneWindows64"
$destBundlePath = Join-Path $destBundleDir $bundleName
$bakBundlePath = Join-Path $destBundleDir ($bundleName + ".original.bak")

if (Test-Path $bakBundlePath) {
    Write-Host "[1/2] 正在還原原始葡萄牙語語言包..." -ForegroundColor Cyan
    Copy-Item -Path $bakBundlePath -Destination $destBundlePath -Force
    Remove-Item -Path $bakBundlePath -Force
    Write-Host "      -> 語言包已還原回官方原始檔案！" -ForegroundColor Green
} else {
    Write-Host "[1/2] 未發現備份檔案 .original.bak，保留現有檔案。" -ForegroundColor Yellow
}

# 4. 停用/移除 BepInEx 字型注入
Write-Host ""
Write-Host "[2/2] 正在停用字型注入載入器..." -ForegroundColor Cyan

$winHttp = Join-Path $gameDir "winhttp.dll"
if (Test-Path $winHttp) {
    Remove-Item -Path $winHttp -Force
    Write-Host "      -> 已移除 winhttp.dll 載入器（遊戲恢復官方原生啟動流程）。" -ForegroundColor Green
}

$patcherDll = Join-Path $gameDir "BepInEx\plugins\WL3CJKFontPatcher.dll"
if (Test-Path $patcherDll) {
    Remove-Item -Path $patcherDll -Force
    Write-Host "      -> 已移除 WL3CJKFontPatcher 插件。" -ForegroundColor Green
}

Write-Host ""
Write-Host "===============================================================================" -ForegroundColor Green
Write-Host "[還原完成 / Revert Completed!]" -ForegroundColor Green
Write-Host "遊戲已還原為官方原生狀態。若需重新啟用中文化，隨時執行「一鍵安裝.bat」即可。" -ForegroundColor White
Write-Host "===============================================================================" -ForegroundColor Green
Write-Host ""

if (-not $env:SILENT_TEST) {
    Read-Host "按 Enter 鍵結束 / Press Enter to exit..."
}
