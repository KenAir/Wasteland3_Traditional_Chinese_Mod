using System;
using System.IO;
using BepInEx;
using BepInEx.IL2CPP;
using BepInEx.Logging;
using HarmonyLib;
using TMPro;
using UnityEngine;
using UnhollowerBaseLib;
using Il2CppSystem.Collections.Generic;
using InXile.UI.WL3;

namespace WL3CJKFontPatcher
{
    [BepInPlugin("com.locai.wl3.cjkfontpatcher", "WL3 CJK Font Patcher", "1.0.0")]
    public class Plugin : BasePlugin
    {
        public static ManualLogSource LogSource;
        public static TMP_FontAsset CjkFont;
        public static AssetBundle FontBundle;

        public override void Load()
        {
            LogSource = Log;
            Log.LogInfo("=== WL3 CJK Font Patcher initializing ===");

            try
            {
                string gameDir = Paths.GameRootPath;
                string fontBundlePath = Path.Combine(gameDir, "arialuni_sdf_u2019");

                if (!File.Exists(fontBundlePath))
                {
                    Log.LogError($"Font bundle not found at: {fontBundlePath}");
                    return;
                }

                FontBundle = AssetBundle.LoadFromFile(fontBundlePath);
                if (FontBundle == null)
                {
                    Log.LogError("Failed to load font AssetBundle.");
                    return;
                }

                var assets = FontBundle.LoadAllAssets();
                foreach (var asset in assets)
                {
                    if (asset != null && asset.name.Contains("ARIALUNI"))
                    {
                        CjkFont = asset.TryCast<TMP_FontAsset>();
                        if (CjkFont != null)
                        {
                            CjkFont.hideFlags = HideFlags.DontUnloadUnusedAsset;
                            if (CjkFont.material != null)
                            {
                                CjkFont.material.hideFlags = HideFlags.DontUnloadUnusedAsset;
                            }
                            Log.LogInfo($"Successfully loaded CJK font asset: {CjkFont.name}");
                            break;
                        }
                    }
                }

                if (CjkFont == null)
                {
                    Log.LogError("Could not find TMP_FontAsset in bundle.");
                    return;
                }

                // Patch each class safely with separate try/catch
                var harmony = new Harmony("com.locai.wl3.cjkfontpatcher");

                PatchSafely(harmony, typeof(Patch_TextMeshProUGUI_Awake));
                PatchSafely(harmony, typeof(Patch_TextMeshProUGUI_OnEnable));
                PatchSafely(harmony, typeof(Patch_TextMeshPro_Awake));
                PatchSafely(harmony, typeof(Patch_TextMeshPro_OnEnable));
                PatchSafely(harmony, typeof(Patch_TMP_FontAsset_Awake));
                PatchSafely(harmony, typeof(Patch_AssetBundle_LoadFromFile_Crc));

                // Scan any fonts already loaded before plugin initialization
                ScanAndInjectAllFonts();

                Log.LogInfo("WL3 CJK Font Patcher successfully initialized!");
            }
            catch (Exception ex)
            {
                Log.LogError($"Error in WL3 CJK Font Patcher Load: {ex}");
            }
        }

        public static void ScanAndInjectAllFonts()
        {
            if (CjkFont == null) return;
            try
            {
                var fontType = UnhollowerRuntimeLib.Il2CppType.Of<TMP_FontAsset>();
                var objects = Resources.FindObjectsOfTypeAll(fontType);
                if (objects != null)
                {
                    int count = 0;
                    for (int i = 0; i < objects.Length; i++)
                    {
                        var f = objects[i]?.TryCast<TMP_FontAsset>();
                        if (f != null && f.name != CjkFont.name)
                        {
                            InjectFallback(f);
                            count++;
                        }
                    }
                    if (count > 0)
                    {
                        LogSource?.LogInfo($"[Scan] Injected CJK fallback into {count} existing font assets.");
                    }
                }
            }
            catch (Exception ex)
            {
                LogSource?.LogWarning($"ScanAndInjectAllFonts error: {ex.Message}");
            }
        }

        private static void PatchSafely(Harmony harmony, Type patchType)
        {
            try
            {
                harmony.CreateClassProcessor(patchType).Patch();
                LogSource?.LogInfo($"Successfully applied patch: {patchType.Name}");
            }
            catch (Exception ex)
            {
                LogSource?.LogWarning($"Failed to apply patch {patchType.Name}: {ex.Message}");
            }
        }

        public static void InjectFallback(TMP_FontAsset font)
        {
            if (font == null || CjkFont == null) return;
            if (font.name == CjkFont.name) return;

            try
            {
                // 1. Inject into fallbackFontAssetTable
                if (font.fallbackFontAssetTable == null)
                {
                    font.fallbackFontAssetTable = new List<TMP_FontAsset>();
                }
                bool foundInTable = false;
                for (int i = 0; i < font.fallbackFontAssetTable.Count; i++)
                {
                    var f = font.fallbackFontAssetTable[i];
                    if (f != null && f.name == CjkFont.name) { foundInTable = true; break; }
                }
                if (!foundInTable)
                {
                    font.fallbackFontAssetTable.Add(CjkFont);
                }

                // 2. Inject into fallbackFontAssets (alternate property used in Unity 2019)
                if (font.fallbackFontAssets == null)
                {
                    font.fallbackFontAssets = new List<TMP_FontAsset>();
                }
                bool foundInAssets = false;
                for (int i = 0; i < font.fallbackFontAssets.Count; i++)
                {
                    var f = font.fallbackFontAssets[i];
                    if (f != null && f.name == CjkFont.name) { foundInAssets = true; break; }
                }
                if (!foundInAssets)
                {
                    font.fallbackFontAssets.Add(CjkFont);
                }

                LogSource?.LogInfo($"[CJK Patch] Successfully injected fallback into font: {font.name}");
            }
            catch (Exception ex)
            {
                LogSource?.LogError($"Error in InjectFallback: {ex.Message}");
            }
        }
    }

    [HarmonyPatch(typeof(TextMeshProUGUI), "Awake")]
    public static class Patch_TextMeshProUGUI_Awake
    {
        public static void Postfix(TextMeshProUGUI __instance)
        {
            if (__instance != null && __instance.font != null)
            {
                Plugin.InjectFallback(__instance.font);
            }
        }
    }

    [HarmonyPatch(typeof(TextMeshProUGUI), "OnEnable")]
    public static class Patch_TextMeshProUGUI_OnEnable
    {
        public static void Postfix(TextMeshProUGUI __instance)
        {
            if (__instance != null && __instance.font != null)
            {
                Plugin.InjectFallback(__instance.font);
            }
        }
    }

    [HarmonyPatch(typeof(TextMeshPro), "Awake")]
    public static class Patch_TextMeshPro_Awake
    {
        public static void Postfix(TextMeshPro __instance)
        {
            if (__instance != null && __instance.font != null)
            {
                Plugin.InjectFallback(__instance.font);
            }
        }
    }

    [HarmonyPatch(typeof(TextMeshPro), "OnEnable")]
    public static class Patch_TextMeshPro_OnEnable
    {
        public static void Postfix(TextMeshPro __instance)
        {
            if (__instance != null && __instance.font != null)
            {
                Plugin.InjectFallback(__instance.font);
            }
        }
    }

    [HarmonyPatch(typeof(TMP_FontAsset), "Awake")]
    public static class Patch_TMP_FontAsset_Awake
    {
        public static void Postfix(TMP_FontAsset __instance)
        {
            if (__instance != null)
            {
                Plugin.InjectFallback(__instance);
            }
        }
    }

    [HarmonyPatch(typeof(AssetBundle), "LoadFromFile", new Type[] { typeof(string), typeof(uint), typeof(ulong) })]
    public static class Patch_AssetBundle_LoadFromFile_Crc
    {
        public static void Prefix(string path, ref uint crc)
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
