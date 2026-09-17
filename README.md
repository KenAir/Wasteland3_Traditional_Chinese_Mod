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
* **支援範圍**：支援全 DLC（包含《鋼鐵鎮之爭 / The Steeltown》與《聖光神聖復興 / Cult of the Holy Radiation》）及純本體。
* **語言槽位**：替換葡萄牙語槽位（Português）。
* **翻譯規模**：涵蓋全遊戲共 **81,272 條**字串、**1,761 張**字串表（含主線劇情、全支線任務、對白分支、隊友閒聊、物品技能、終端機日誌、世界觀典籍與使用者介面）。
* **文本校對**：經過上下文校對與格式排查，盡可能保留廢土特有的黑色幽默、俚語與專屬術語風格。
* **字型技術**：採用開源 BepInEx / Doorstop 架構，動態掛載 TextMeshPro CJK 字型資產並無損繞過 Addressables 雜湊檢驗，不修改官方 catalog.json 核心檔案，安全純淨。

---

### 【English】
This project provides a complete Traditional Chinese localization for *Wasteland 3*, integrated with a dynamic runtime CJK font patcher and Addressables asset bundle bypass loader.

* **Target Game**: *Wasteland 3* (Steam / GOG, Latest Version, Base game + All DLCs supported)
* **Language Slot**: Replaces Portuguese (Português)
* **Translation Coverage**: **81,272 strings** across 1,761 tables (main storylines, side quests, branching dialogues, companion banter, UI, terminals, perks, and items).
* **Font Mechanism**: Uses BepInEx / Doorstop loader to dynamically register CJK font fallback in memory, allowing pristine Chinese typography with zero font clipping or missing glyph boxes.

---

## 🛠️ 安裝步驟 / Installation Guide

### 【繁體中文】
1. **下載與解壓縮**：
   - 前往本倉庫的 [Releases 頁面](https://github.com/KenAir/Wasteland3_Traditional_Chinese_Mod/releases) 下載最新版本的壓縮包 Wasteland3_Traditional_Chinese_Mod_v1.0.1.zip。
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
   - Download Wasteland3_Traditional_Chinese_Mod_v1.0.1.zip from [Releases](https://github.com/KenAir/Wasteland3_Traditional_Chinese_Mod/releases).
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
| Liberty Buchanan | **自由·布坎南** | 大家長長女，叛軍領袖 |
| Scar Collectors | **奪痕者** | 崇尚自殘與奴役的狂暴平原幫派 |
| Steel-Trap | **鋼鐵陷阱** | 奪痕者首領 |
| The Bizarre | **怪奇市集** | 怪物軍團控制的地下自由貿易中心 |
| Gippers | **吉普幫** | 崇拜前總統雷根的人工智慧宗教狂熱組織 |
| Machine Commune | **機器公社** | 位於丹佛機場的自我覺醒人工智慧社群 |
| Godfishers | **神漁幫** | 將祭品以人皮風箏升空的狂熱末日信徒 |
| Los Payasos | **帕亞索幫** | 喜愛利用笑氣與炸彈作惡的小丑幫派 |
| Dorsey | **多爾西幫** | 意圖推翻大家長統治的本土叛軍 |
| Garden of the Gods | **眾神花園** | 科羅拉多泉北側的重要地標 |
| Broadmoor Heights | **布羅德莫高地** | 百大望族居住的高級豪宅區 |
| Toaster Repair | **烤麵包機維修** | 廢土系列招牌特色生活技能 |
| Weird Science | **怪異科學** | 能量、高科技武器與道具精通技能 |
| Nerd Stuff | **怪胎知識** | 終端機黑客入侵與機器人干擾技能 |
| Hard Ass | **硬漢作風** | 威嚇與強硬施壓的社交交涉技能 |
| Kiss Ass | **馬屁精** | 奉承與討好說服的社交交涉技能 |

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
