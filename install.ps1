# ===============================================================================
#   Wasteland 3 (荒野遊俠 3) - 繁體中文化與字型修復安裝程式
# ===============================================================================
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "荒野遊俠 3 (Wasteland 3) - 繁體中文化與字型修復安裝程式"

Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host "  荒野遊俠 3 (Wasteland 3)" -ForegroundColor Yellow
Write-Host "  繁體中文 (台灣/香港/通用) 本地化模組 + CJK 字型修復 一鍵安裝程式" -ForegroundColor Yellow
Write-Host "  Traditional Chinese Localization and CJK Font Fix Installer" -ForegroundColor Cyan
Write-Host "===============================================================================" -ForegroundColor Cyan
Write-Host ""

# 1. 檢測遊戲是否正在運行
$proc = Get-Process -Name "WL3" -ErrorAction SilentlyContinue
if (-not $proc) {
    $proc = Get-Process -Name "Wasteland 3" -ErrorAction SilentlyContinue
}

if ($proc) {
    Write-Host "[警告 / WARNING]" -ForegroundColor Red
    Write-Host "偵測到《Wasteland 3》遊戲正在運行中！" -ForegroundColor Yellow
    Write-Host "請先完全退出遊戲，然後重新執行本安裝程式。" -ForegroundColor Yellow
    Write-Host "Game is currently running. Please close the game and try again." -ForegroundColor Gray
    Write-Host ""
    Read-Host "按 Enter 鍵退出 / Press Enter to exit..."
    exit 1
}

# 2. 自動定位遊戲安裝根目錄
$scriptDir = $PSScriptRoot
$gameDir = $null

# 優先級 1: 檢查腳本所在目錄或其父目錄是否就是遊戲目錄
if (Test-Path (Join-Path $scriptDir "WL3.exe")) {
    $gameDir = $scriptDir
} elseif (Test-Path (Join-Path (Join-Path $scriptDir "..") "WL3.exe")) {
    $gameDir = (Resolve-Path (Join-Path $scriptDir "..")).Path
}

# 優先級 2: 查詢 Steam 註冊表 (AppID: 719040)
if (-not $gameDir) {
    $regKeys = @(
        "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040",
        "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 719040"
    )
    foreach ($rk in $regKeys) {
        $instLoc = (Get-ItemProperty -Path $rk -ErrorAction SilentlyContinue).InstallLocation
        if ($instLoc) {
            $checkExe = Join-Path $instLoc "WL3.exe"
            if (Test-Path $checkExe) {
                $gameDir = $instLoc
                break
            }
        }
    }
}

# 優先級 3: 查詢 Steam libraryfolders.vdf
if (-not $gameDir) {
    $steamPath = (Get-ItemProperty -Path "HKCU:\Software\Valve\Steam" -Name "SteamPath" -ErrorAction SilentlyContinue).SteamPath
    if ($steamPath) {
        $vdf = Join-Path $steamPath "steamapps\libraryfolders.vdf"
        if (Test-Path $vdf) {
            $vdfLines = Get-Content $vdf -ErrorAction SilentlyContinue
            foreach ($line in $vdfLines) {
                if ($line.Contains("path")) {
                    $parts = $line.Split('"')
                    if ($parts.Length -ge 4) {
                        $libPath = $parts[3].Replace("\\", "\")
                        $targetPath = Join-Path $libPath "steamapps\common\Wasteland 3"
                        $targetExe = Join-Path $targetPath "WL3.exe"
                        if (Test-Path $targetExe) {
                            $gameDir = $targetPath
                            break
                        }
                    }
                }
            }
        }
    }
}

# 優先級 4: 掃描常見磁碟機 Steam 庫與遊戲路徑
if (-not $gameDir) {
    $drives = Get-PSDrive -PSProvider FileSystem | Select-Object -ExpandProperty Root
    foreach ($d in $drives) {
        $candidates = @(
            (Join-Path $d "SteamLibrary\steamapps\common\Wasteland 3"),
            (Join-Path $d "Program Files (x86)\Steam\steamapps\common\Wasteland 3"),
            (Join-Path $d "Steam\steamapps\common\Wasteland 3"),
            (Join-Path $d "Games\Steam\steamapps\common\Wasteland 3"),
            (Join-Path $d "Games\Wasteland 3"),
            (Join-Path $d "GOG Games\Wasteland 3")
        )
        foreach ($c in $candidates) {
            $cExe = Join-Path $c "WL3.exe"
            if (Test-Path $cExe) {
                $gameDir = $c
                break
            }
        }
        if ($gameDir) { break }
    }
}

# 優先級 5: 若皆未自動偵測到，提示使用者手動指定
while (-not $gameDir) {
    Write-Host "-------------------------------------------------------------------------------" -ForegroundColor Yellow
    Write-Host "[提示 / Notice] 未能自動定位到遊戲目錄，請手動指定遊戲資料夾路徑。" -ForegroundColor Yellow
    Write-Host "請直接將包含 WL3.exe 的遊戲主目錄拖曳至此視窗，或輸入完整路徑：" -ForegroundColor Cyan
    Write-Host "-------------------------------------------------------------------------------" -ForegroundColor Yellow
    $inputDir = Read-Host "路徑 / Path"
    if ($inputDir) {
        $cleanDir = $inputDir.Trim('"').Trim("'").Trim()
        $manualExe = Join-Path $cleanDir "WL3.exe"
        if (Test-Path $manualExe) {
            $gameDir = $cleanDir
            break
        } else {
            Write-Host "[錯誤] 該路徑下找不到 WL3.exe，請確認後重新輸入！" -ForegroundColor Red
            Write-Host ""
        }
    }
}

Write-Host "[已鎖定遊戲目錄 / Game Directory Found]:" -ForegroundColor Green
Write-Host " -> $gameDir" -ForegroundColor White
Write-Host ""

# 3. 檢查安裝包必備檔案
$srcLocDir = Join-Path $scriptDir "localization"
$srcFontDir = Join-Path $scriptDir "font_engine"

$bundleName = "oei_assets_stringtabledata_portuguese_a7cac1038f64de16710ef4c000600b90.bundle"
$srcBundle = Join-Path $srcLocDir $bundleName

$winHttp = Join-Path $srcFontDir "winhttp.dll"
$fontAsset = Join-Path $srcFontDir "arialuni_sdf_u2019"
$patcherDll = Join-Path $srcFontDir "BepInEx\plugins\WL3CJKFontPatcher.dll"

if (-not (Test-Path $srcBundle)) {
    Write-Host "[錯誤 / ERROR] 找不到 localization\$bundleName，語言包檔案不完整！" -ForegroundColor Red
    Read-Host "按 Enter 鍵退出..."
    exit 1
}
if (-not (Test-Path $winHttp) -or -not (Test-Path $fontAsset) -or -not (Test-Path $patcherDll)) {
    Write-Host "[錯誤 / ERROR] 字型引擎與載入器組件不完整，請確認解壓縮無遺漏！" -ForegroundColor Red
    Read-Host "按 Enter 鍵退出..."
    exit 1
}

# 4. 部署語言包 (替換葡萄牙語 Bundle)
Write-Host "[1/2] 正在安裝繁體中文語言包至遊戲資料目錄..." -ForegroundColor Cyan
$destBundleDir = Join-Path $gameDir "WL3_Data\StreamingAssets\aa\StandaloneWindows64"
if (-not (Test-Path $destBundleDir)) {
    New-Item -ItemType Directory -Path $destBundleDir -Force | Out-Null
}

$destBundlePath = Join-Path $destBundleDir $bundleName
$bakBundlePath = Join-Path $destBundleDir ($bundleName + ".original.bak")

# 若尚未建立過原始檔案備份，先進行備份
if ((Test-Path $destBundlePath) -and (-not (Test-Path $bakBundlePath))) {
    $existingSize = (Get-Item $destBundlePath).Length
    # 原始未修改葡語包大小約 1.6MB
    if ($existingSize -lt 3000000) {
        Write-Host "      -> 備份原始葡萄牙語檔案至: $bundleName.original.bak" -ForegroundColor Gray
        Copy-Item -Path $destBundlePath -Destination $bakBundlePath -Force
    }
}

Copy-Item -Path $srcBundle -Destination $destBundlePath -Force
Write-Host "      -> 語言包部署完成！(替換條目: 81,272 條繁體中文字串)" -ForegroundColor Green

# 5. 部署字型引擎與 BepInEx 插件
Write-Host ""
Write-Host "[2/2] 正在安裝動態字型修復引擎與 Addressables 繞過插件..." -ForegroundColor Cyan

# 複製根目錄組件
Copy-Item -Path $winHttp -Destination (Join-Path $gameDir "winhttp.dll") -Force
Copy-Item -Path (Join-Path $srcFontDir "doorstop_config.ini") -Destination (Join-Path $gameDir "doorstop_config.ini") -Force
Copy-Item -Path $fontAsset -Destination (Join-Path $gameDir "arialuni_sdf_u2019") -Force

# 複製 BepInEx 架構
$srcBepInEx = Join-Path $srcFontDir "BepInEx"
$destBepInEx = Join-Path $gameDir "BepInEx"

Copy-Item -Path $srcBepInEx -Destination $gameDir -Recurse -Force
Write-Host "      -> 字型引擎配置完成！(成功載入 TextMeshPro CJK 字型與免改 catalog 繞過修補)" -ForegroundColor Green

# 6. 驗證安裝結果
Write-Host ""
Write-Host "正在驗證安裝完整性..." -ForegroundColor Gray

$checkBundle = Test-Path $destBundlePath
$checkWinHttp = Test-Path (Join-Path $gameDir "winhttp.dll")
$checkFont = Test-Path (Join-Path $gameDir "arialuni_sdf_u2019")
$checkPatcher = Test-Path (Join-Path $gameDir "BepInEx\plugins\WL3CJKFontPatcher.dll")

if ($checkBundle -and $checkWinHttp -and $checkFont -and $checkPatcher) {
    Write-Host "===============================================================================" -ForegroundColor Green
    Write-Host "[安裝成功 / Installation Succeeded!]" -ForegroundColor Green
    Write-Host ""
    Write-Host "《荒野遊俠 3》繁體中文本地化模組與字型修復引擎已全數就緒！" -ForegroundColor White
    Write-Host ""
    Write-Host "【如何啟用繁體中文】： " -ForegroundColor Yellow
    Write-Host "  1. 正常啟動《荒野遊俠 3》（Wasteland 3）遊戲。" -ForegroundColor White
    Write-Host "  2. 進入主選單「OPTIONS」(選項) ->「LANGUAGE」(語言)。" -ForegroundColor White
    Write-Host "  3. 在語言清單中選擇「Português」(葡萄牙語)。" -ForegroundColor White
    Write-Host "  4. 全遊戲文字將立即切換為高品質繁體中文，中文字體清晰完整！" -ForegroundColor White
    Write-Host "===============================================================================" -ForegroundColor Green
} else {
    Write-Host "===============================================================================" -ForegroundColor Red
    Write-Host "[警告 / Warning: 部份檔案驗證未通過]" -ForegroundColor Red
    Write-Host "請檢查遊戲資料夾讀寫權限，或確認防毒軟體未阻擋 winhttp.dll。" -ForegroundColor Yellow
    Write-Host "===============================================================================" -ForegroundColor Red
}

Write-Host ""
if (-not $env:SILENT_TEST) {
    Read-Host "按 Enter 鍵結束 / Press Enter to exit..."
}
