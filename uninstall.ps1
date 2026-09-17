# ===============================================================================
#   Wasteland 3 - 模組還原程式
# ===============================================================================
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "荒野遊俠 3 - 還原官方設定"

Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host "  荒野遊俠 3 - 模組還原程式" -ForegroundColor Yellow
Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host ""

$proc = Get-Process -Name "WL3" -ErrorAction SilentlyContinue
if (-not $proc) { $proc = Get-Process -Name "Wasteland 3" -ErrorAction SilentlyContinue }
if ($proc) {
    Write-Host "[警告] 請先退出遊戲！" -ForegroundColor Red
    Read-Host "按 Enter 鍵退出..."
    exit 1
}

$scriptDir = $PSScriptRoot
$gameDir = $null
if (Test-Path (Join-Path $scriptDir "WL3.exe")) { $gameDir = $scriptDir }
elseif (Test-Path (Join-Path (Join-Path $scriptDir "..") "WL3.exe")) {
    $gameDir = (Resolve-Path (Join-Path $scriptDir "..")).Path
}

if (-not $gameDir) {
    foreach ($rk in @(
        "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040",
        "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040"
    )) {
        $instLoc = (Get-ItemProperty -Path $rk -ErrorAction SilentlyContinue).InstallLocation
        if ($instLoc -and (Test-Path (Join-Path $instLoc "WL3.exe"))) { $gameDir = $instLoc; break }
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

while (-not $gameDir) {
    Write-Host "請輸入含 WL3.exe 的遊戲路徑：" -ForegroundColor Cyan
    $inputDir = Read-Host "路徑 / Path"
    if ($inputDir) {
        $cleanDir = $inputDir.Trim('"').Trim("'").Trim()
        if (Test-Path (Join-Path $cleanDir "WL3.exe")) { $gameDir = $cleanDir; break }
    }
}

Write-Host "[已鎖定遊戲目錄]: $gameDir" -ForegroundColor Green
Write-Host ""

$bundleName = "oei_assets_stringtabledata_portuguese_a7cac1038f64de16710ef4c000600b90.bundle"
$destBundleDir = Join-Path $gameDir "WL3_Data\StreamingAssets\aa\StandaloneWindows64"
$destBundlePath = Join-Path $destBundleDir $bundleName
$bakBundlePath = Join-Path $destBundleDir ($bundleName + ".original.bak")

Write-Host "[1/2] 還原語言包..." -ForegroundColor Cyan
if (Test-Path $bakBundlePath) {
    Copy-Item $bakBundlePath $destBundlePath -Force
    Remove-Item $bakBundlePath -Force
    Write-Host "      -> 已還原官方葡萄牙語包" -ForegroundColor Green
} else {
    Write-Host "      -> 未找到 .original.bak，略過語言包還原" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[2/2] 移除 Doorstop / BepInEx 注入..." -ForegroundColor Cyan
foreach ($f in @(
    "winhttp.dll",
    "version.dll",
    "doorstop_config.ini",
    ".doorstop_version",
    "arialuni_sdf_u2019",
    "changelog.txt"
)) {
    $p = Join-Path $gameDir $f
    if (Test-Path $p) {
        Remove-Item $p -Force
        Write-Host "      -> 已移除 $f" -ForegroundColor Green
    }
}

$dotnet = Join-Path $gameDir "dotnet"
if (Test-Path $dotnet) {
    Remove-Item $dotnet -Recurse -Force
    Write-Host "      -> 已移除 dotnet\" -ForegroundColor Green
}

$bep = Join-Path $gameDir "BepInEx"
if (Test-Path $bep) {
    Remove-Item $bep -Recurse -Force
    Write-Host "      -> 已移除 BepInEx\" -ForegroundColor Green
}

Write-Host ""
Write-Host "===============================================================================" -ForegroundColor Green
Write-Host "[還原完成] 遊戲已恢復接近官方啟動狀態。" -ForegroundColor Green
Write-Host "===============================================================================" -ForegroundColor Green

if (-not $env:SILENT_TEST) {
    Read-Host "按 Enter 鍵結束..."
}
