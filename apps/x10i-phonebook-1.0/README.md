# Xperia X10i Phonebook 1.0

本個案由專案擁有者提出保存與驗證目標，並使用 **OpenAI Codex** 完成韌體
辨識、反編譯分析、相容性修復、測試自動化、證據整理與文件撰寫。Sony 與
HTC 實體手機測試均由專案擁有者監督。本專案為獨立研究，未獲 Sony、Sony
Ericsson、HTC 或 Google 背書。

## 狀態

- 驗收：`stage7_passed`
- 公開模式：`patchset_only + evidence`
- 私人自用 APK：另存於擁有者的私人 App Store，不由 GitHub 散布
- 最終候選：Round 42

## 身分

| 欄位 | 內容 |
|---|---|
| 目錄編號 | `ECLAIR-L004` |
| 顯示名稱 | Phonebook／電話簿 2.1 |
| 原始 package | `com.sonyericsson.android.socialphonebook` |
| 平行修復 package | `com.sonyericsson.android.socialphonebook.eclair` |
| 原始版本 | `1.0` (`versionCode 1`) |
| SDK | min/target SDK 7 |
| 來源世代 | Xperia X10i Android 2.1 Eclair |
| 韌體 | `2.1.A.0.435`, customization `1233-2792 R6B` |

## 歷史

Phonebook 是 Xperia X10 時期把撥號、通話記錄、聯絡人與我的最愛整合在同一
套四分頁介面的核心 App。Sony Ericsson 的 X10 使用手冊記錄了搜尋、快速
聯絡、建立與編輯、群組、匯入、備份與分享等操作。

來源：[Sony Ericsson Xperia X10 官方使用手冊（PDF）](https://www-support-downloads.sonymobile.com/x10/userguide_EN_X10_1234-4354.4.pdf)

## 用途

- 以 3x4 撥號盤輸入電話號碼。
- 查看通話記錄、聯絡人與我的最愛。
- 建立、編輯、刪除、搜尋與篩選聯絡人。
- 從 SIM／記憶卡匯入，或備份、傳送 vCard。
- 與當時的 Timescape 社交狀態服務整合。

## 版本選擇

本個案鎖定 X10i 韌體內的 Phonebook 1.0，不以後來 Xperia Contacts 的較高
版本號取代。Sony Android 13 測試機原本已有同原始 package、但屬完全不同
世代的 Contacts 19.3.A.0.54，因此修復版改用平行 package，避免降級、覆蓋
或清除現代聯絡人 App。

這裡沒有「被拒絕的較新版 Phonebook 1.0」；後期 Contacts 是另一個產品世代，
會在自己的個案中保存。

## 修復內容

未修改原版直接安裝時，會遇到 package 衝突、舊版 framework／vendor API
消失、編輯頁分隔線異常撐高、撥號盤集中在中間、聯絡人 provider 查詢不相容、
備份路徑不可寫、Timescape 開啟失效與 `file://` 分享不可用等問題。

Round 42 延續並完成以下修復：

- 改為平行 package，保護 Sony Android 13 原有 Contacts。
- 內嵌必要的舊 Sony vendor 相依類別，並以公開 Android API 取代已移除查詢。
- 修正編輯頁舊分隔線高度、下方黑邊與現代畫面尺寸相容性。
- 讓 3x4 撥號盤依父容器等分寬度，維持 X10 外觀比例而非綁死測試機尺寸。
- 修正深藍背景上的通話記錄文字對比。
- 修正聯絡人新增、讀取、更新、刪除與群組查詢。
- 將備份移到 App 專屬外部資料夾，輸出有效 vCard。
- 將失效的 Timescape／QuickContact 點擊導向 App 內已修復的編輯頁。
- 將分享暫存檔留在 App 私有目錄，透過非公開、臨時授權的 `content://`
  provider 交給 Android 分享面板。

逐檔案摘要見 [REPAIR_MANIFEST.md](REPAIR_MANIFEST.md)。

## 未恢復功能

- Timescape 社交狀態後端未重建；「更新狀態」會顯示沒有已註冊帳號。
- Android 2.1 QuickContact 浮動面板依賴已移除的內部 `PolicyManager`，改以
  本 App 編輯頁取代。
- 測試環境沒有可讀 SIM，因此沒有執行 SIM 寫入或取代聯絡人。
- 驗收刻意沒有撥出電話、傳送 SMS 或把 vCard 分享給外部服務。

## 測試平台

| 平台 | 安裝 | Root | 結果 |
|---|---|---|---|
| Sony Xperia XQ-BC72, Android 13, 工作設定檔 | 一般 Package Manager | 執行不需 Root；Root 只用於隔離證據清理 | 通過 |
| HTC One M8, Android 6.0.1/API 23 | 一般 Package Manager | 不需要 | 通過 |

## 截圖

| Sony Android 13，直向，乾淨主畫面 | Sony Android 13，直向，響應式撥號盤 |
|---|---|
| ![Phonebook clean main page](screenshots/sony-android13-main.png) | ![Phonebook responsive dial pad](screenshots/sony-android13-dialpad.png) |

兩張圖片皆取自最終 Round 42，已檢查像素、UI tree 與中繼資料；不含姓名、
電話、Email、帳號、裝置序號、網路名稱或測試聯絡人。

## 驗證結果

- Sony 與 HTC 安裝後 APK 的 SHA-256 均與本機凍結候選完全一致。
- Sony：冷啟動、四分頁、12 個撥號鍵、搜尋、群組、設定、狀態空白分支、
  新增、讀取、更新、刪除、正向 vCard 匯入、備份與系統分享面板均通過。
- HTC：接受三項 HTC Safety Assistant 首次權限後，可進真實主畫面；四分頁
  與 12 個撥號鍵通過。
- Sony 建立的合成資料、匯入來源、備份、分享暫存檔與測試鍵盤均已刪除，
  Gboard、旋轉與 provider 基準已恢復。
- App 依原始 manifest 固定直向；強制橫向時仍維持直向，故橫向為不適用。

## 已知限制

- 這是 2010 年介面與互動模型的相容性保存，不是現代 Contacts 的完整替代品。
- Timescape 與 SIM 寫入未在本次環境完成端到端服務驗證。
- HTC 的首次權限由該 ROM 自有 Safety Assistant 提示，並非 App 自製畫面。

## 檔案與完整性

| 檔案 | SHA-256 |
|---|---|
| X10i 原始 `Phonebook.apk` | `1cc093da95b71e68fe50745503dbfae691bee6afeadb877775c2ec3e80f36640` |
| Round 42 私人修復 APK | `632f80470f5a0045bb79fa9b777b57d40183e5ae859b4b3683407e9ae3a3edb1` |
| 本地測試簽章憑證 | `b5e26a13f091dd593e8f8024e7de21cc0426d0d383feae3300035b84def9d618` |

重建概要：

```bash
apktool d -p framework-cache Phonebook.apk -o decoded
# 依 REPAIR_MANIFEST.md 套用自有相容性修改
apktool b -p framework-cache decoded -o unsigned.apk
zipalign -f 4 unsigned.apk aligned.apk
apksigner sign --ks YOUR_KEYSTORE --out repaired.apk aligned.apk
apksigner verify --verbose --print-certs repaired.apk
```

本 repository 不提供 keystore、原始 APK、重簽 APK 或完整反編譯原廠程式碼。

## 安裝與回溯

安裝前先自行確認原始與修復檔雜湊。測試採一般 Package Manager 安裝平行
package，不會覆蓋現有 Contacts：

```bash
adb install repaired.apk
```

回溯方式為解除安裝 `com.sonyericsson.android.socialphonebook.eclair`。原本的
現代 Contacts package 與資料不在此平行 App 的回溯範圍內；不要清除或降級它。

## 發布與法律聲明

公開模式為 `patchset_only + evidence`。GitHub 不提供 Sony 原始或重簽 APK，
也不對原廠程式、圖片、名稱或商標重新授權。使用者必須自行合法取得指定
原始檔並確認所在地法律及授權條款。本研究與 Sony、Sony Ericsson、HTC、
Google 及 OpenAI 的產品背書無關。

## 研究與作者分工

- 專案擁有者：提出保存目標、決定驗收門檻、監督實體裝置操作並進行視覺確認。
- OpenAI Codex：韌體與 APK 分析、修復實作、ADB 測試、自動化、雜湊驗證、
  跨品牌驗證、去識別化檢查與公開文件整理。
- Sony Ericsson：原始 Xperia X10、Phonebook 與相關視覺／軟體的權利人。

主要史料：[Sony Ericsson Xperia X10 官方使用手冊（PDF）](https://www-support-downloads.sonymobile.com/x10/userguide_EN_X10_1234-4354.4.pdf)
