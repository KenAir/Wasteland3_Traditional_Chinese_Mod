# 荒野遊俠 3 (Wasteland 3) — 完整繁體中文本地化與字型修復補丁
# Traditional Chinese Localization & CJK Font Fix Mod

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Game: Wasteland 3](https://img.shields.io/badge/Game-Wasteland%203-blue.svg)](https://store.steampowered.com/app/719040/Wasteland_3/)
[![Platform: Steam / GOG](https://img.shields.io/badge/Platform-Steam%20%7C%20GOG-lightgrey.svg)]()
[![Status: Complete](https://img.shields.io/badge/Status-Completed-brightgreen.svg)]()

---

## ⚖️ 免責聲明與版權宣告 / Legal Disclaimer

> [!IMPORTANT]
> **請在下載或使用本補丁前詳閱以下條款：**

1. **非商業與社群交流原則**：
   * 本中文化模組為愛好者社群出於對《荒野遊俠 3》（*Wasteland 3*）遊戲之喜愛而自主開發之非官方本地化項目。
   * **本模組完全免費公開分享**，僅供持有正版遊戲之玩家進行非商業學習、學術交流與遊玩體驗使用。**嚴禁任何個人、組織以任何形式進行轉售、出租、倒賣、收費加群、或設置付費下載牆等商業營利行為**。
2. **智慧財產權與商標歸屬**：
   * 《荒野遊俠 3》（*Wasteland 3*）之遊戲本體、原始英文文本、角色設定、世界觀背景、商標、音訊及相關美術資源之所有著作權與智慧財產權，均歸屬於原開發商 **inXile Entertainment**、發行商 **Xbox Game Studios** 及 **Deep Silver (Plaion / Embracer Group)**。
   * 本專案不包含任何遊戲主程式執行檔（WL3.exe），不提供亦不支援任何破解補丁。使用本模組前請務必自備於 **Steam** 或 **GOG** 平台購買之官方正版遊戲。
3. **合規聲明與善意原則**：
   * 本模組之製作與散布遵循微軟官方[《遊戲內容使用規則》（Xbox Game Content Usage Rules）](https://www.xbox.com/en-US/developers/rules)，在非商業前提下為社群提供附加內容。
   * 若原著作權人或相關發行方認為本模組之任何內容有侵權之虞，請透過 GitHub Issue 與維護者聯繫，我們將在接獲通知後第一時間全力配合修正或下架。

---

## 📖 專案簡介 / Project Overview

### 【繁體中文】
本專案為《荒野遊俠 3》（*Wasteland 3*）提供全文本**完整繁體中文本地化支援**，並內建動態 CJK 字型修復與 Addressables 繞過引擎，解決官方預設未支援中文字型而導致方框（□）或缺字的問題。

* **適用版本**：*Wasteland 3*（Steam / GOG 最新官方正式版相容）
* **支援範圍**：支援全 DLC（包含《鋼鐵鎮之戰 / The Battle of Steeltown》與《神聖核爆教團 / Cult of the Holy Detonation》）及純本體。
* **語言槽位**：替換葡萄牙語槽位（Português）。
* **翻譯規模**：本體 **81,203 條**字串（1,761 張表）＋ **DLC1 + DLC2 新增 26,085 條**本地化字串（合計 **107,288 條**繁體中文字串，涵蓋主線劇情、兩大 DLC 全劇情與支線、技能狀態、道具裝備、終端機日誌、博物館展品、戰鬥語音與介面）。
* **文本校對**：經過上下文校對與格式排查，盡可能保留廢土特有的黑色幽默、俚語與專屬術語風格。
* **字型技術**：採用開源 BepInEx / Doorstop 架構，動態掛載 TextMeshPro CJK 字型資產並無損繞過 Addressables 雜湊檢驗，不修改官方 catalog.json 核心檔案，安全純淨。

---

### 【English】
This project provides a complete Traditional Chinese localization for *Wasteland 3*, integrated with a dynamic runtime CJK font patcher and Addressables asset bundle bypass loader.

* **Target Game**: *Wasteland 3* (Steam / GOG, Latest Version, Base game + DLC1 *The Battle of Steeltown* + DLC2 *Cult of the Holy Detonation*)
* **Language Slot**: Replaces Portuguese (Português)
* **Translation Coverage**: **107,288 strings** (`81,203` base game across 1,761 tables + `26,085` DLC1 & DLC2 localized entries — double-blind reviewed with Qwen4 × Grok 4.7 × `composer-2.5`).
* **Font Mechanism**: Uses BepInEx / Doorstop loader to dynamically register CJK font fallback in memory, allowing pristine Chinese typography with zero font clipping or missing glyph boxes.

---

## 🛠️ 安裝步驟 / Installation Guide

### 【繁體中文】
1. **下載與解壓縮**：
   - 前往本倉庫的 [Releases 頁面](https://github.com/KenAir/Wasteland3_Traditional_Chinese_Mod/releases) 下載最新版本的壓縮包 Wasteland3_Traditional_Chinese_Mod_v1.2.0.zip。
   - 解壓縮至任意資料夾（無論放在桌面、下載區或任何路徑皆可）。
2. **執行一鍵安裝**：
   - 雙擊執行目錄中的 一鍵安裝.bat。
   - 安裝腳本具備 5 階段自動辨識引擎，會自動搜尋您的 Steam / GOG 遊戲目錄，並安全備份官方原始檔案後自動部署。
3. **進入遊戲啟用**：
   - 正常啟動《荒野遊俠 3》（Wasteland 3）。
   - 進入主選單「**OPTIONS**」（選項）->「**LANGUAGE**」（語言）。
   - 在語言下拉選單中選擇「**Português**」（葡萄牙語）。
   - 全遊戲文字將立即切換為繁體中文，所有介面、對白與日誌即刻生效！

### 【一鍵還原官方原版】
* 若需還原官方原始英語狀態，直接雙擊執行 一鍵還原.bat，即可一秒完全還原，不留任何痕跡。

---

### 【English】
1. **Download & Extract**:
   - Download Wasteland3_Traditional_Chinese_Mod_v1.2.0.zip from [Releases](https://github.com/KenAir/Wasteland3_Traditional_Chinese_Mod/releases).
   - Extract the archive to any folder.
2. **Run Installer**:
   - Double-click 一鍵安裝.bat.
   - The installer automatically locates your game directory, backs up vanilla files, and deploys the mod.
3. **Enable in Game**:
   - Launch *Wasteland 3*.
   - Navigate to **OPTIONS** -> **LANGUAGE**.
   - Select **Português**.
   - Enjoy the full Traditional Chinese localized experience!
4. **Restore Vanilla**:
   - Double-click 一鍵還原.bat anytime to completely restore the original state.

---

## 🔧 技術架構與 FAQ / Technical Details & FAQ

### Q1. 為什麼安裝包內包含 .dll 檔案與 BepInEx？
* **技術原因**：Wasteland 3 使用 Unity 引擎的 TextMeshPro 與 Addressables 資源架構。官方字型庫只包含了歐美拉丁字元，如果僅替換語言包，中文字元將全部顯示為空白或方框。
* **運作機制**：本補丁透過開源 Doorstop（winhttp.dll）與專屬開發的 WL3CJKFontPatcher.dll，在遊戲啟動時於記憶體中動態載入中文字型資產作為備用字型（Fallback Font），同時在記憶體中略過 Addressables 的校驗碼檢查。
* **高安全性**：本補丁完全在記憶體中運作，不竄改遊戲主程式執行檔（WL3.exe），不更動遊戲核心資料庫（catalog.json），無毒無害。

### Q2. 為什麼是替換「Português」語言？
* **架構限制**：Unity Addressables 系統與 DLC 載入器將支援的語言鍵名與列舉值嚴格寫死在引擎底層架構中，若強行增加全新獨立語言槽位會破壞 Addressables catalog 與語音管線，造成遊戲崩潰。
* **業界慣例**：替換在華語地區使用率最低的葡萄牙語槽位是業界公認最安全、最穩定的做法，完全不影響習慣保留英文或其它主要語言的使用者。

### Q3. 會不會影響 Steam 成就或遊戲存檔？
* **完全不影響**。本模組僅替換語言文本與掛載字型，不涉及任何數值修改，Steam 成就可正常解鎖，遊戲存檔完全通用。

### Q4. 防毒軟體如果跳出誤報怎麼辦？
* 由於 Doorstop 採用了業界常見的 winhttp.dll 動態鏈結庫載入機制，部分防毒軟體的啟發式掃描可能會進行警示。本專案所有腳本與代碼皆已在 GitHub 開源，絕無惡意行為，請安心加入信任排除名單。

---

## 📜 重要專有名詞與譯名對照 / Key Terminology Reference

| 英文原名 / Key | 繁體中文譯名 | 說明 |
| :--- | :--- | :--- |
| Team November | **十一月小隊** | 玩家所率領的沙漠遊俠特遣隊 |
| The Patriarch | **大家長** | 科羅拉多掌權者索爾·布坎南 |
| Marshal Kwon | **權元帥** | 執法官資深代表、前遊俠隊友 |
| Sergei Greatski | **格雷茨基** | 遊俠基地人事官 |
| Victory Buchanan | **勝利·布坎南** | 大家長之么子（維克） |
| Valor Buchanan | **瓦勒·布坎南** | 大家長次子 |
| Liberty Buchanan | **樂柏蒂·布坎南** | 大家長長女，叛軍領袖 |
| Hundred Families | **百家** | 控制科羅拉多泉商業與政治的名門寡頭集團 |
| Ironclad Cordite | **「鐵甲」柯戴特** | 東部平原軍閥，「行走的槍砲」 |
| Lucia Wesson | **露西亞·韋森** | 百家韋森家族千金、遊俠隊友 |
| Scar Collectors | **奪痕者** | 崇尚自殘與奴役的狂暴平原幫派 |
| Steel-Trap | **鋼鐵陷阱** | 奪痕者首領 |
| The Bizarre | **怪奇市集** | 怪物軍團控制的地下自由貿易中心 |
| Gippers | **吉普幫** | 崇拜前總統雷根的人工智慧宗教狂熱組織 |
| Machine Commune | **機器公社** | 位於丹佛機場的自我覺醒人工智慧社群 |
| Godfishers | **神漁幫** | 將祭品以人皮風箏升空的狂熱末日信徒 |
| Los Payasos | **帕亞索幫** | 喜愛利用笑氣與炸彈作惡的小丑幫派 |
| Dorsey | **多爾西幫** | 意圖推翻大家長統治的本土叛軍 |
| Garden of the Gods | **眾神花園** | 科羅拉多泉北側的重要地標 |
| Broadmoor Heights | **布羅德莫高地** | 百家望族居住的高級豪宅區 |
| Toaster Repair | **烤麵包機維修** | 廢土系列招牌特色生活技能 |
| Weird Science | **怪異科學** | 能量、高科技武器與道具精通技能 |
| Nerd Stuff | **怪胎知識** | 終端機黑客入侵與機器人干擾技能 |
| Hard Ass | **硬漢作風** | 威嚇與強硬施壓的社交交涉技能 |
| Kiss Ass | **馬屁精** | 奉承與討好說服的社交交涉技能 |

---

## 🔄 版本更新歷程 / Release Changelog

### v1.2.0 (2026-12-23)

* **DLC1 + DLC2 雲端 Grok 4.7 獨立盲譯 ＋ 第三方 `composer-2.5` 雙盲對照審核定稿**：
  - 在 `v1.1.0` 本地分層思考翻譯（Qwen4-35B-A3B）基礎上，另以 **Grok 4.7（`grok-4.7-medium-fast`）** 獨立盲譯全部 `25,137` 條 DLC 文本（**0 失敗**）。
  - 將「本地 Qwen4」與「雲端 Grok 4.7」以 50/50 隨機匿名化為 `cand_1` / `cand_2`，交由獨立第三方模型 **`composer-2.5`** 逐條雙盲裁決（去重後 `21,019` 組）：
    - **DLC1（13,520 組唯一條目）**：完全一致 `1,308`｜機械勝出 `12`（本地）｜盲評勝出：**Grok 4.7 `7,916` / 本地 Qwen4 `4,042` / 融合 `242`**
    - **DLC2（7,499 組唯一條目）**：完全一致 `936`｜機械勝出 `28`（本地）｜盲評勝出：**Grok 4.7 `4,392` / 本地 Qwen4 `1,992` / 融合 `151`**
  - 統一修正雙盲合併後 **`600` 處 `遊騎兵 → 遊俠`** 與 `1` 處 `鋼鐵城 → 鋼鐵鎮`，並通過 `audit_dlc.py` 三維驗證（**`missing=0`、`P0=0`、`P1=0`**；`P2_GLOSSARY` 由 60 筆降至 41 筆）。
  - 附帶完整雙盲對照報告：`BILINGUAL_REVIEW_LIST_v1.2.0_dlc_double_blind.md` 與 `bilingual_review_list_v1.2.0_dlc_double_blind.csv`（UTF-8 BOM，25,137 列）。

### v1.1.0 (2026-12-23)

* **真正補完兩大 DLC 完整繁體中文化（新增 26,085 條本地化字串）**：
  - 補齊先前未提取與封裝的兩包獨立 DLC Addressables 字串 Bundle：
    - **DLC1《鋼鐵鎮之戰 / The Battle of Steeltown》**（`DLC1/oei_dlc1_assets_all.bundle`）：**15,771 條**本地化字串（含 659 條複用本體譯文、3 條官方葡文獨有戰鬥語音補譯、以及官方葡文漏翻的 1,816 條德文實裝對白）。
    - **DLC2《神聖核爆教團 / Cult of the Holy Detonation》**（`DLC2/oei_dlc2_assets_all.bundle`）：**10,314 條**本地化字串（含 289 條複用本體譯文、1 條官方葡文獨有任務條目補譯、以及大量 EN-only 技能/狀態/基地對話/戰鬥語音）。
  - 嚴格保持引擎控制標記、除錯節點與教團虛構咒語原樣不翻，且**無需修改 `catalog.json`**（兩包 DLC Bundle 原本即為 `m_Crc=0` / `m_UseCrcForCachedBundles=false`）。
  - 採用 **分層思考本機翻譯（LM Studio `qwen/qwen4-35b-a3b`）** ＋ **2,548 字校準簡體哨兵三維 QA 閘門**，達成 `missing=0`、`P0=0`、`P1=0`、0 簡體專用字殘留、0 葡文殘留。
  - **安裝／還原器升級**：`install.ps1` 與 `uninstall.ps1` 支援自動偵測玩家是否安裝 DLC1 / DLC2，分別安全備份 `.original.bak`、部署與一鍵還原；純本體玩家自動略過。
  - **發布對照檔**：隨更新附帶 `BILINGUAL_REVIEW_LIST_v1.1.0_dlc.md` 與 `bilingual_review_list_v1.1.0_dlc.csv`（UTF-8 BOM，收錄全部 26,085 條新增中英對照）。
  - **自動化測試**：新增 `tests/test_wasteland3_dlc_rules.py` 涵蓋兩包 DLC 語料與 Bundle 回讀 0 差異驗證。

### v1.0.5 (2026-10-03)

* **繁體字形一致性修復與術語收斂（173 列 / 6 個批次）**：
  - **簡體專用字清除（全庫 53 列）**：移除非中文慣用之簡體字專用字形 —— `们 么 这 妈 会 没 维 欢 个 为 晒 奥 夸 点 尔 当 时 温 给 愿 瓮 帮 侥 罗 据 复` 等 26 種。刻意覆寫 OpenCC 的自動轉換兩處：`为 → 為`（語料 為 4,623 筆 / 爲 0 筆，故採正字「為」而非簡轉繁的「爲」）、`复 → 覆`（「反復無常」正解為反覆）。
  - **合法繁體字保留證據化**：經全語料交叉引用實測確認 `群 吃 台 里 伙 采 祢 皂 吁 栗 麽 范 熏 佣` 共 9 種為正當繁體字，**維持原樣不動**（例如 373 筆「丑」全為小丑、82 筆「標準」已正確使用），避免以簡繁轉換工具全庫覆寫造成「兩台護衛車」被誤改為「兩臺護衛車」之類的退化。
  - **`痴 → 癡` 全語料統一（63 列）**：依使用者裁示統一為單一正字寫法，涵蓋 白痴／痴呆／痴迷／愚痴／痴人說夢 全部詞形，殘留 `痴` 為 0。
  - **專名收斂**：
    - `Radiant Father`（27 列）統一為 **「輝光聖父」**，並修正前一批次誤用簡體 `圣` 之缺陷。
    - `Cheyenne`（7 列）統一為 **「夏安山」**；經查核保留 `夏安基地`、`夏安那個鬼地方` 等非術語分裂用法。
    - `Gwendolyn Reed`（3 列）統一為 **「關朵琳·里德」**。
  - **依語境的異體字修正（20 列）**：`僱傭兵`／`兇手`／`佔有`／`樸素`。
    整批置換方案經實測否決 —— 全庫 `僱主` = 0 而 `雇主` = 3，整批改會造出錯詞；`凶` 在「凶險／吉凶」為正確繁體（`兇險` = 0），僅「殺人」義需要 `兇`。
* **已知限制（非缺陷，經評估後接受）**：
  - 官方 ARIALUNI SDF 字型資產之 `characterTable` 僅含 33,932 個字形，不含全形標點（`，` `？` `！` `：` `（）` 等）與 `…` `—`，故這些標點於遊戲畫面中**不會顯示**（靜默留白，非亂碼或方框）。經評估，補上字形必須改用遊戲未安裝之 Arial Unicode MS 進行離線烘焙，產出字形與原字型不一致，且需隨補丁分發自製字型檔導致玩家環境相容性風險——相較於純外觀的標點符號缺失，此取捨不划算，故維持官方原版字型。
* **品質保證體系升級**：
  - 自動化黃金防回歸測試集由 50 項擴充至 **60 項**全域斷言哨兵，新增簡體字残留、合法繁體字保留、專名統一、碼位釘死（含 `兇`=U+5147 / `凶`=U+51F6 / `癡`=U+7661）等防護規則。
  - 新增專屬驗證工具：語言包與安裝套件之位元組級回讀比對，確保發佈內容與語料完全一致。
* **統計數據更新**：翻譯規模由 81,272 條更正為 **81,203 條**（與語料實際筆數一致）。

### v1.0.4 (2026-09-18)
* **全庫 100% 逐鍵審核與精修結案（Batch A–H 完整閉環）**：
  - 全遊戲 **81,203 條文本（1,761 張資料表）** 全數納入逐鍵清單 `review_manifest.jsonl`，達成 **100.0% 審核覆蓋率**（接受 71,100 筆、精確修正 1,008 筆、白名單 9,095 筆、0 漏審、0 未知）。
  - **序章戰鬥語音補齊**：修復序章伏擊戰（`m2001_combatbarks_*`）中波瓦少校（Major Prasad）、多爾西叛軍、以及犧牲的亞利桑那遊騎兵隊員共 65 條長期遺留之英文戰鬥呼喊，補齊全中文沉浸體驗。
  - **經典地名與俚語幽默精修**：
    - 基地軍械庫閒聊中將初代廢土經典城鎮 `Needles` 荒謬機翻為「指甲」之歷史缺陷，精準校準為 **「針鎮」**。
    - 甜菜諧音雙關機翻校正：「甜菜知道個鬼，我他媽哪會知道。」
    - 吉普幫宗教口號校正：`items[1919]`「for the Gipper」由「為了大家長」校正為「為了吉普守護這片廢土！」。
  - **核心陣營與重要角色全域深度收斂**：
    - **Marshals（執法者）**：全庫收斂消除 611 處散落之「執法官／元帥們」，全數統一為 **「執法者」**（嚴格保護權元帥專屬尊稱「權元帥」）。
    - **Markham（馬克漢）**：消除 41 處「馬克漢姆」，統一為 **「馬克漢」**。
    - **Jodie Bell（茱蒂·貝爾）**：消除 23 處「喬迪」，統一為 **「茱蒂·貝爾 / 茱蒂」**。
    - **The Bizarre（怪奇市集）**：消除 25 處「怪異地／古怪市」，統一為 **「怪奇市集」**。
    - **Machine Commune（機器公社）**：消除 16 處「機械公社」，統一為 **「機器公社」**。
    - **Cheyenne Mountain（夏安山）**：消除 10 處「夏延山」，統一為 **「夏安山」**。
    - **Pizepi Joren（皮澤皮·喬倫）**：消除 7 處「皮潔皮／彼潔琵」，統一為 **「皮澤皮·喬倫 / 皮澤皮」**。
    - **Scar Collectors（奪痕者）**：清除 59 處「傷痕收藏者／傷疤收集者」等雜亂異名，統一為 **「奪痕者」**。
  - **純淨封包與防回歸體系**：
    - 剔除先前版本夾帶之 `.git/` 冗餘，發布壓縮包體積由 169 MB 巨幅縮減至 **66.8 MB**（減肥 60%）。
    - 自動化黃金防回歸測試集擴充至 **23 項全域斷言哨兵**，覆蓋全庫八大批次防護規則。
    - 600 筆跨六大內容分層隨機盲審抽樣，P0/P1 缺陷率為 **0**。

### v1.0.3 (2026-09-18)
* **陣營與核心人物名詞深度收斂**：
  - **Gippers**：100% 收斂為 **「吉普幫」**（修正歷史批次遺留之 127 筆「吉珀幫」）。
  - **Godfishers**：100% 收斂為 **「神漁幫」**（修正 77 筆「拜神漁民 / 釣神者」）。
  - **Scar Collectors**：100% 收斂為 **「奪痕者」**（清除 57 筆「傷痕收藏者 / 傷疤收集者 / 疤面收藏家 / 疤面幫」等雜亂異名）。
  - **Steel-Trap**：統一為 **「鋼鐵陷阱」**（修正 60 筆「鋼陷阱 / 鐵陷阱 / 鐵甲陷阱」）。
  - **Ironclad Cordite**：全庫統一為 **「『鐵甲』柯戴特 / 柯戴特」**（修正 57 筆「鋼鐵柯迪特 / 柯迪特 / 考迪特 / 柯泰」；修正 Angela Deth 台詞中將其稱呼為「鋼鐵俠」之重大漫威誤譯）。
  - **Wesson Family**：隊友露西亞與家族統一為 **「露西亞·韋森 / 韋森」**（修正 29 筆「威森 / 衛森」）。
* **引號標點結構平整**：
  - 全數平整歷史自動化修復產生的 **278 筆雙重外層角括號（`「「...」」` -> `「...」`）**，嚴格落實對話與無線電台詞格式鏡像規範。
* **技能數值描述精修**：
  - 修正 `perks[42]` 條件贅字為「並在每級同時增加 +0.1 移動距離」。
* **防回歸黃金測試集**：
  - 擴充全庫自動化回歸測試至 14 項全域斷言哨兵，確保 0 引擎標記誤譯、0 標籤污染、0 快取落差與 100% 術語一致。

### v1.0.2 (2026-09-18)
* 修復獨立複核報告所指之 P1 自然語言漏譯（80 筆對白與戰鬥語音）。
* 修正 `fishlips[144]` 主客體倒置與 `perks[356]` 霰彈槍無端新增之「額外」門檻。
* 100% 還原 17 筆 `Bank N` 引擎控制標記；清除 20 筆 `<span>` 污染與補齊 `<i>` 斜體格式。
* 專有名詞對齊：`Liberty Buchanan` 統一為「樂柏蒂·布坎南 / 樂柏蒂」（抽象自由保留）；`Hundred Families` 統一為「百家」。

### v1.0.1 (2026-09-17)
* 補齊 Doorstop 指定之 Mono 64-bit 執行環境依賴，實現全新乾淨系統一鍵安裝。
* 強化安裝腳本與還原機制；實裝 Addressables CRC 記憶體繞過。

---

## 👥 致謝 / Acknowledgements

* **開發團隊**：感謝 inXile Entertainment 與 Brian Fargo 創作了如此優秀的 WRPG 史詩傑作《Wasteland 3》。
* **開源社群**：感謝 BepInEx 與 UnityDoorstop 團隊提供強大的載入架構。
* **本地化協同**：感謝社群所有參與校對、術語統一與技術驗證的夥伴。
* **社群貢獻**：特別感謝 [@NovaeIn](https://github.com/NovaeIn) 在 PR #1 中提出寶貴的 Addressables CRC 繞過思路與動態字型 Fallback 補掛機制！

---

## 📄 開源授權 / License

本專案之安裝工具、字型掛鉤插件原始碼與文檔採用 [MIT License](LICENSE) 授權開源。
遊戲本身所有素材與文本版權均歸原著作權所有者。
