# 重寫 WL3CJKFontPatcher（BepInEx 6 / IL2CPP）

原版插件未開源，且與現行 BepInEx 6（Il2CppInterop）不相容，會導致 `0 plugins to load`。本目錄是**可自行編譯**的取代版。

## 需要做的兩件事

1. **CJK 字型**：載入 `arialuni_sdf_u2019`，掛到 TMP `fallbackFontAssetTable`
2. **Addressables CRC 繞過**：替換 portuguese stringtable 後，略過 bundle CRC，否則 Português 槽會空白

## 建置前條件

1. 遊戲目錄已能跑 BepInEx（有 console、有 `LogOutput.log`）
2. 至少啟動過一次，產生 `BepInEx\interop\`（內含 `Unity.TextMeshPro.dll` 等）
3. 安裝 [.NET 6 SDK](https://dotnet.microsoft.com/download/dotnet/6.0)

## 建置

不需要額外 NuGet（改為參考遊戲目錄內的 BepInEx／interop DLL）。

```powershell
cd src\WL3CJKFontPatcher
dotnet build -c Release -p:GameDir="L:\Game\Steam\steamapps\common\Wasteland 3"
```

成功後會複製 `WL3CJKFontPatcher.dll` 到遊戲的 `BepInEx\plugins\`。

給玩家打包完整模組請在倉庫根目錄執行 `..\..\pack-release.ps1`（或根目錄的 `pack-release.ps1`）。

## 驗證

`LogOutput.log` 應出現：

```text
1 plugins to load
WL3CJKFontPatcher ...
已載入 TMP 字型
```

再選 **Português**（並確認繁中 `.bundle` 已安裝）。

## 若編譯失敗

- `interop` 路徑不存在：先純 BepInEx 啟動一次遊戲
- 找不到某個 Reference：到 `BepInEx\interop` 看實際檔名，改 `.csproj`
- `AssetBundle.LoadFromFile` 執行期失敗：IL2CPP 剝離問題，需改用 Il2CppInterop 的 unstrip／proxy（可再迭代）

## 較快的替代（不寫插件）

字型可用 [XUnity.AutoTranslator IL2CPP](https://github.com/bbepis/XUnity.AutoTranslator/releases) 的  
`FallbackFontTextMeshPro=arialuni_sdf_u2019`；  
但 **CRC 繞過**仍可能需要本插件或自行改 catalog。
