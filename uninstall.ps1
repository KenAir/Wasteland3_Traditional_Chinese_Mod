# ===============================================================================
#   Wasteland 3 (荒野遊俠 3) - 繁體中文化與字型修復還原程式 (v1.2.0)
# ===============================================================================
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$ErrorActionPreference = "Stop"
$Host.UI.RawUI.WindowTitle = "荒野遊俠 3 (Wasteland 3) - 還原原始官方設定"

Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host "  荒野遊俠 3 (Wasteland 3) - 模組安全還原程式 (Uninstaller) v1.2.0" -ForegroundColor Yellow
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

Write-Host "[1/2] 還原語言包（本體與 DLC）..." -ForegroundColor Cyan
if (Test-Path -LiteralPath $bakBundlePath) {
    Copy-Item -LiteralPath $bakBundlePath -Destination $destBundlePath -Force
    Remove-Item -LiteralPath $bakBundlePath -Force
    Write-Host "      -> 本體語言包已還原回官方原始檔案！" -ForegroundColor Green
} else {
    Write-Host "      -> 未發現本體備份檔案 .original.bak，保留現有檔案。" -ForegroundColor Yellow
}

foreach ($dlc in @(
    @{ Label = "DLC1 鋼鐵鎮之戰"; Rel = "DLC1\oei_dlc1_assets_all.bundle" },
    @{ Label = "DLC2 神聖核爆教團"; Rel = "DLC2\oei_dlc2_assets_all.bundle" }
)) {
    $dlcPath = Join-Path $destBundleDir $dlc.Rel
    $dlcBak = $dlcPath + ".original.bak"
    if (Test-Path -LiteralPath $dlcBak) {
        Copy-Item -LiteralPath $dlcBak -Destination $dlcPath -Force
        Remove-Item -LiteralPath $dlcBak -Force
        Write-Host "      -> $($dlc.Label) 已還原回官方原始檔案！" -ForegroundColor Green
    }
}

# 4. 精準安全移除字型注入組件（嚴格保護其他 Mod）
Write-Host ""
Write-Host "[2/2] 正在安全移除字型注入載入器（保留其他第三方插件與設定）..." -ForegroundColor Cyan

$filesToRemove = @(
    "winhttp.dll",
    "doorstop_config.ini",
    "arialuni_sdf_u2019",
    "BepInEx\plugins\WL3CJKFontPatcher.dll"
)
foreach ($rel in $filesToRemove) {
    $target = Join-Path $gameDir $rel
    if (Test-Path -LiteralPath $target) {
        Remove-Item -LiteralPath $target -Force
        Write-Host "      -> 已移除: $rel" -ForegroundColor Green
    }
}

# 清理 mono runtime 目錄
$monoDir = Join-Path $gameDir "mono"
if (Test-Path -LiteralPath $monoDir) {
    Remove-Item -LiteralPath $monoDir -Recurse -Force
    Write-Host "      -> 已移除 mono 執行環境。" -ForegroundColor Green
}

# 清理 boot.config（若曾寫入 doorstop-enabled）
$bootConfig = Join-Path $gameDir "WL3_Data\boot.config"
if (Test-Path -LiteralPath $bootConfig) {
    $lines = Get-Content -LiteralPath $bootConfig
    $newLines = $lines | Where-Object { $_ -notmatch '(?i)doorstop-enabled' }
    if ($lines.Count -ne $newLines.Count) {
        Set-Content -LiteralPath $bootConfig -Value $newLines -Encoding UTF8
        Write-Host "      -> 已清理 boot.config 中的 doorstop-enabled 標記。" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "===============================================================================" -ForegroundColor Green
Write-Host "[還原完成 / Revert Completed!]" -ForegroundColor Green
Write-Host "遊戲已安全還原為官方原生狀態。若需重新啟用中文化，隨時執行「一鍵安裝.bat」即可。" -ForegroundColor White
Write-Host "===============================================================================" -ForegroundColor Green
Write-Host ""

if (-not $env:SILENT_TEST) {
    Read-Host "按 Enter 鍵結束 / Press Enter to exit..."
}
