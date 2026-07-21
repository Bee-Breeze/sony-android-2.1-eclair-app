# Xperia X10i Calculator 2.1-update1

這是 2010 年 Sony Ericsson Xperia X10i Android 2.1 Eclair 原廠計算機的
保存、現代 Android 相容性修復與實機驗證紀錄。

## 狀態

發布準備狀態：`complete_release_ready`。精確候選已通過 Sony Android 13、
HTC Android 6.0.1、完整控制矩陣、版面、回溯及公開資料去識別化驗收。

## 身分

| 項目 | 內容 |
|---|---|
| 批次索引 | `ECLAIR-L002` |
| 原始檔名 | `Calculator.apk` |
| 原始 package | `com.android.calculator2` |
| 可攜 package | `com.android.calculator2.preserved` |
| 版本 | `2.1-update1` (`versionCode 7`) |
| 原始系統 | Xperia X10i `2.1.A.0.435`，customization `1233-2792 R6B` |
| 原始 APK SHA-256 | `1bc7d53b8b4d9626dec99db4cb13fa092a1e159410ff5da0c4509d2dcbc54d55` |
| 最終測試 APK SHA-256 | `4af3d29aa380848cc5e191a859a0ae221d7ab998998658fb7b5d2803837bc600` |
| 執行階段 Root | 不需要 |

## 歷史

這款計算機隨 Xperia X10i 的 Android 2.1 Eclair 韌體提供，是
`ECLAIR-L002` 凍結目錄列所對應的 X10i 大螢幕原件。

## 用途

直屏包含數字、小數、四則運算、刪除與等號；進階面板提供三角函數、對數、
階乘、π、e、次方、括號與平方根。App 可完全離線使用，不需要帳號、網路或
雲端服務。

## 版本選擇

這是 X10i 大螢幕韌體的精確原件，使用 HDPI 圖像並含日文資源。先前保存的
同版本分支使用 LDPI 基準；兩者 Manifest 與 `classes.dex` 雖逐位元相同，
原始 APK hash 並不相同，因此本頁重新以 X10i 原件建置及驗證，沒有直接借用
舊版的「已完成」結論。

本列的目標是保存指定 X10i 韌體版本，而不是把其他 Android 世代的同名計算機
誤當成更新版；後期 Sony／Android Calculator 會以不同 catalog row 保存。
因此本列沒有被靜默略過的同產品較新候選。

## 修復內容

1. 將 manifest package 改為 `com.android.calculator2.preserved`，可與手機原有計算機共存。
2. 宣告 small 至 xlarge、any-density、可調整 Activity 與 3.0 最大長寬比。
3. 使用完整 Activity 類名，保留原始程式入口。
4. 增加直屏與橫屏 responsive style，修復黑邊與橫屏文字裁切。
5. 保留 X10i HDPI 原廠圖像、日文資源與全部原始計算邏輯。

完整文字差異見
[`patches/calculator-2.1-update1-portable-responsive-v4.patch`](patches/calculator-2.1-update1-portable-responsive-v4.patch)。

## 未復原功能

- 不把 2010 年介面改造成 Material Design。
- 不改寫原始計算引擎或舊版顯示語意。
- TalkBack 完整語音巡覽尚未獨立執行，因此不宣稱已完成該專門測試。

## 測試平台

| 裝置 | Android | 精確 APK | 深度控制 |
|---|---:|---|---:|
| Sony Xperia XQ-BC72 | 13 | pulled hash matched | 31/31 |
| HTC One M8 | 6.0.1 | pulled hash matched | 31/31 |

## 截圖

| Sony Android 13 直屏 | Sony Android 13 橫屏 |
|---|---|
| ![Sony 直屏 2 加 3 等於 5](screenshots/sony-android13-portrait.png) | ![Sony 橫屏 2 加 3 等於 5](screenshots/sony-android13-landscape.png) |

| HTC Android 6 直屏 | HTC Android 6 橫屏 |
|---|---|
| ![HTC 直屏 2 加 3 等於 5](screenshots/htc-android6-portrait.png) | ![HTC 橫屏 2 加 3 等於 5](screenshots/htc-android6-landscape.png) |

公開截圖只保留 App 畫面，系統狀態列、導覽列與 PNG metadata 均已移除。

## 驗證結果

- Sony Xperia Android 13：同一最終 APK、31/31 深度控制通過、0 attributable fatal/ANR。
- HTC One M8 Android 6.0.1：同一最終 APK、31/31 深度控制通過、0 attributable fatal/ANR。
- 兩台裝置拉回的 `base.apk` 都與最終候選 SHA-256 完全相同。
- 兩台裝置的直屏、橫屏、simple 與 advanced panel 都能正常操作，沒有 App 造成的黑邊、裁切或控制重疊。
- HTC 已實測裝回前一版、核對 hash，再重新安裝本候選並再次核對 hash。

完整矩陣見 [`TESTING.md`](TESTING.md)。

## 已知限制

- 這是早期 Android 介面，不會改造成現代 Material Design。
- 先按小數點時顯示 `.`，而不是 `0.`；後續輸入與計算正常。
- 旋轉會回到 simple panel；橫屏可再次選擇 advanced panel並正常使用。
- 除以零會顯示舊版且受欄寬截短的 `Infini`，不會崩潰。
- 完成控制語意、標籤、焦點、尺寸與實際觸控檢查；TalkBack 完整語音巡覽未獨立執行。
- 可攜版使用使用者自己的簽章，不能覆蓋 Sony 正式簽章的系統 App。

## 檔案與完整性

- 最終測試 APK SHA-256：`4af3d29aa380848cc5e191a859a0ae221d7ab998998658fb7b5d2803837bc600`
- 測試簽章 SHA-256：`b5e26a13f091dd593e8f8024e7de21cc0426d0d383feae3300035b84def9d618`
- 原始 APK、重簽 APK、keystore 與完整反編譯樹均不在 GitHub。
- `SHA256SUMS.txt` 鎖定公開文件、patch、腳本與四張截圖。

### 重建

本 repository 不提供 Sony 原始或重簽 APK。使用者必須自行從合法持有的
Xperia X10i `2.1.A.0.435` 韌體取得 hash 相符的 `Calculator.apk`，再執行：

```bash
scripts/verify-input.sh Calculator.apk
KEYSTORE_PASSWORD='...' KEY_PASSWORD='...' \
  scripts/build-and-sign.sh Calculator.apk OUTPUT.apk KEYSTORE ALIAS
```

需要 Apktool 3.0.2、JDK、`patch`、Android SDK `zipalign` 與 `apksigner`。

## 安裝與回溯

可攜版以 `com.android.calculator2.preserved` 安裝，不覆蓋裝置原有計算機。
HTC 已實測安裝前一保存版並核對 pulled APK hash，再重新安裝本候選、再次核對
hash 並完成冷啟動。完整證據摘要見 [`TESTING.md`](TESTING.md)。

## 研究與作者分工

本項目的韌體分析、來源比對、APK 反編譯、修復實作、Sony／HTC 裝置驗證、
測試自動化、證據整理與文件製作均由 OpenAI Codex 完成；使用者提供研究
方向、測試設備與最終驗收及發布決策。

## 發布與法律聲明

Sony、Sony Ericsson、Xperia、Android 及相關商標與原始應用程式內容屬其
各自權利人。本專案為獨立的相容性研究與軟體保存紀錄，未獲 Sony 背書。
MIT License 只涵蓋本專案撰寫的文件、測試腳本與 patch 表達，不授權原始 App、
圖像、商標或其他第三方內容。
