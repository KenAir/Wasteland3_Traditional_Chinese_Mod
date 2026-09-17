using System;
using System.IO;
using BepInEx;
using BepInEx.Logging;
using BepInEx.Unity.IL2CPP;
using HarmonyLib;
using Il2CppInterop.Runtime.Injection;
using TMPro;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace WL3CJKFontPatcher;

[BepInPlugin(PluginInfo.GUID, PluginInfo.NAME, PluginInfo.VERSION)]
public class Plugin : BasePlugin
{
    internal static ManualLogSource LogSrc = null!;
    internal static TMP_FontAsset? CjkFont;
    internal static AssetBundle? FontBundle;
    internal static string FontBundlePath = "";
    internal static bool FontReady;
    internal static bool LoadFailed;
    private static readonly object Sync = new();

    public override void Load()
    {
        LogSrc = Log;
        Log.LogInfo($"WL3CJKFontPatcher {PluginInfo.VERSION} loading");

        FontBundlePath = Path.Combine(Paths.GameRootPath, "arialuni_sdf_u2019");
        if (!File.Exists(FontBundlePath))
        {
            Log.LogError($"找不到字型資產: {FontBundlePath}");
            LoadFailed = true;
        }
        else
        {
            Log.LogInfo("字型檔存在，將於場景就緒後載入（只載一次）。");
        }

        ClassInjector.RegisterTypeInIl2Cpp<FontApplyBehaviour>();
        var go = new GameObject("WL3CJKFontPatcher");
        UnityEngine.Object.DontDestroyOnLoad(go);
        go.hideFlags = HideFlags.HideAndDontSave;
        go.AddComponent<FontApplyBehaviour>();

        new Harmony(PluginInfo.GUID).PatchAll(typeof(AddressablesCrcPatches));
        SceneManager.add_sceneLoaded((Action<Scene, LoadSceneMode>)OnSceneLoaded);
        Log.LogInfo("Chainloader plugin ready.");
    }

    private static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        => FontApplyBehaviour.ApplyFallbacks("sceneLoaded:" + scene.name);

    internal static bool IsFontAlive()
    {
        try
        {
            // Unity 假 null：C# 參考還在但原生物件已毀
            return CjkFont != null && CjkFont.Pointer != IntPtr.Zero;
        }
        catch
        {
            return false;
        }
    }

    internal static bool TryLoadCjkFont()
    {
        lock (Sync)
        {
            if (FontReady && IsFontAlive())
                return true;

            if (LoadFailed && FontBundle == null)
                return false;

            try
            {
                // 已有 bundle 參考：只抽字型，絕不重複 LoadFromFile
                if (FontBundle != null)
                {
                    if (TryExtractFont(FontBundle))
                    {
                        FontReady = true;
                        LoadFailed = false;
                        return true;
                    }
                }

                if (TryReuseLoadedFont())
                {
                    FontReady = true;
                    LoadFailed = false;
                    return true;
                }

                // 僅在尚未持有 bundle 時載入一次
                if (FontBundle == null)
                {
                    var loaded = AssetBundle.LoadFromFile(FontBundlePath, 0, 0);
                    if (loaded == null)
                    {
                        if (TryReuseLoadedFont())
                        {
                            FontReady = true;
                            LoadFailed = false;
                            return true;
                        }

                        LogSrc.LogError("LoadFromFile 失敗（already loaded 且記憶體中找不到字型）");
                        DumpLoadedTmpFonts();
                        LoadFailed = true;
                        return false;
                    }

                    FontBundle = loaded;
                    LogSrc.LogInfo("AssetBundle.LoadFromFile 成功");
                }

                if (TryExtractFont(FontBundle!))
                {
                    FontReady = true;
                    LoadFailed = false;
                    return true;
                }

                try
                {
                    var typed = FontBundle!.LoadAllAssets(Il2CppInterop.Runtime.Il2CppType.Of<TMP_FontAsset>());
                    if (typed != null)
                    {
                        for (var i = 0; i < typed.Count; i++)
                        {
                            var asFont = typed[i]?.TryCast<TMP_FontAsset>();
                            if (asFont == null) continue;
                            KeepFont(asFont);
                            FontReady = true;
                            LoadFailed = false;
                            return true;
                        }
                    }
                }
                catch (Exception ex)
                {
                    LogSrc.LogWarning("LoadAllAssets(TMP_FontAsset) 失敗: " + ex.Message);
                }

                LogSrc.LogError("Bundle 在手，但抽不出 TMP_FontAsset");
                DumpLoadedTmpFonts();
                LoadFailed = true;
                return false;
            }
            catch (Exception ex)
            {
                LogSrc.LogError("載入字型失敗: " + ex);
                LoadFailed = true;
                return false;
            }
        }
    }

    private static bool TryExtractFont(AssetBundle bundle)
    {
        var assets = bundle.LoadAllAssets();
        if (assets == null) return false;

        for (var i = 0; i < assets.Count; i++)
        {
            var obj = assets[i];
            if (obj == null) continue;

            LogSrc.LogInfo($"Bundle 資產[{i}]: {obj.GetIl2CppType().Name} / {obj.name}");

            var asFont = obj.TryCast<TMP_FontAsset>();
            if (asFont != null)
            {
                KeepFont(asFont);
                return true;
            }
        }
        return false;
    }

    private static bool TryReuseLoadedFont()
    {
        try
        {
            var fonts = Resources.FindObjectsOfTypeAll<TMP_FontAsset>();
            for (var i = 0; i < fonts.Count; i++)
            {
                var f = fonts[i];
                if (f == null) continue;
                var n = f.name ?? "";
                if (n.IndexOf("arialuni", StringComparison.OrdinalIgnoreCase) >= 0
                    || n.Equals("ARIALUNI SDF", StringComparison.OrdinalIgnoreCase)
                    || (n.IndexOf("arial", StringComparison.OrdinalIgnoreCase) >= 0
                        && n.IndexOf("sdf", StringComparison.OrdinalIgnoreCase) >= 0))
                {
                    KeepFont(f);
                    LogSrc.LogInfo($"重用已在記憶體的 TMP 字型: {n}");
                    return true;
                }
            }
        }
        catch (Exception ex)
        {
            LogSrc.LogWarning("掃描已載入字型失敗: " + ex.Message);
        }
        return false;
    }

    private static void KeepFont(TMP_FontAsset font)
    {
        CjkFont = font;
        try { UnityEngine.Object.DontDestroyOnLoad(CjkFont); } catch { /* ScriptableObject 可能不支援 */ }
        LogSrc.LogInfo($"已就緒 TMP 字型: {CjkFont.name}");
    }

    private static void DumpLoadedTmpFonts()
    {
        try
        {
            var fonts = Resources.FindObjectsOfTypeAll<TMP_FontAsset>();
            LogSrc.LogInfo($"記憶體中 TMP_FontAsset 數量: {fonts.Count}");
            var limit = fonts.Count < 40 ? fonts.Count : 40;
            for (var i = 0; i < limit; i++)
            {
                var f = fonts[i];
                if (f != null)
                    LogSrc.LogInfo($"  TMP: {f.name}");
            }
        }
        catch { /* ignore */ }
    }
}

public static class PluginInfo
{
    public const string GUID = "com.wl3.tc.cjkfont";
    public const string NAME = "WL3CJKFontPatcher";
    public const string VERSION = "2.0.2";
}

public class FontApplyBehaviour : MonoBehaviour
{
    private float _timer;
    private bool _loggedApply;

    public FontApplyBehaviour(IntPtr ptr) : base(ptr) { }

    private void Update()
    {
        _timer += Time.unscaledDeltaTime;
        if (_timer < 2f) return;
        _timer = 0f;
        ApplyFallbacks("tick");
    }

    public static void ApplyFallbacks(string reason)
    {
        if (!Plugin.TryLoadCjkFont())
            return;

        if (!Plugin.IsFontAlive())
        {
            Plugin.LogSrc.LogWarning("字型參考失效，嘗試自 bundle 重建");
            Plugin.FontReady = false;
            if (!Plugin.TryLoadCjkFont() || !Plugin.IsFontAlive())
                return;
        }

        var cjk = Plugin.CjkFont!;
        var fonts = Resources.FindObjectsOfTypeAll<TMP_FontAsset>();
        var added = 0;
        for (var i = 0; i < fonts.Count; i++)
        {
            var font = fonts[i];
            if (font == null || font == cjk) continue;
            // 不要把 CJK 字型掛到自己身上
            if ((font.name ?? "").IndexOf("arialuni", StringComparison.OrdinalIgnoreCase) >= 0)
                continue;

            try
            {
                var table = font.fallbackFontAssetTable;
                if (table == null)
                {
                    font.fallbackFontAssetTable = new Il2CppSystem.Collections.Generic.List<TMP_FontAsset>();
                    table = font.fallbackFontAssetTable;
                }

                var exists = false;
                for (var j = 0; j < table.Count; j++)
                {
                    if (table[j] == cjk) { exists = true; break; }
                }

                if (!exists)
                {
                    table.Add(cjk);
                    added++;
                }
            }
            catch (Exception ex)
            {
                Plugin.LogSrc.LogWarning($"fallback 失敗 ({font.name}): {ex.Message}");
            }
        }

        if (added > 0)
            Plugin.LogSrc.LogInfo($"[{reason}] 已為 {added} 個 TMP 字型加入 CJK fallback");
    }
}

internal static class AddressablesCrcPatches
{
    [HarmonyPatch(typeof(AssetBundle), nameof(AssetBundle.LoadFromFile), new[] { typeof(string), typeof(uint), typeof(ulong) })]
    private static class LoadFromFileCrc
    {
        private static void Prefix(string path, ref uint crc)
        {
            if (string.IsNullOrEmpty(path)) return;
            if (path.IndexOf("stringtable", StringComparison.OrdinalIgnoreCase) >= 0
                || path.IndexOf("portuguese", StringComparison.OrdinalIgnoreCase) >= 0
                || path.IndexOf("StandaloneWindows64", StringComparison.OrdinalIgnoreCase) >= 0
                || path.EndsWith("arialuni_sdf_u2019", StringComparison.OrdinalIgnoreCase))
            {
                crc = 0;
            }
        }
    }
}
