# Xperia X10i Alarm Clock 2.1-update1

這是 Sony Ericsson Xperia X10i Android 2.1 Eclair 原廠鬧鐘 App 的保存、相容性修復與驗證紀錄。

## 狀態

- 技術驗收：`accepted`
- 階段 7 隱私驗收：`passed_after_redaction`
- 公開模式：`patchset_only + evidence`
- 私人自用 APK：僅存放於專案擁有者的私人 App Store

## 截圖

![直向主畫面](screenshots/01-main-portrait.png)

![橫向主畫面](screenshots/02-main-landscape.png)

兩張圖均為 Sony Android 13 的 App-only 畫面；第一張為直向，第二張為橫向。

## 身分

| 項目 | 內容 |
|---|---|
| 批次索引 | `ECLAIR-L001` |
| 原始檔名 | `AlarmClock.apk` |
| Package | `com.android.alarmclock` |
| 版本 | `2.1-update1` (`versionCode 7`) |
| 原始系統 | Xperia X10i `2.1.A.0.435` |
| Android 世代 | Android 2.1 Eclair，API 7 |
| 原始 APK SHA-256 | `85b8168db31e24b16c9bb1515e5e9224bcce4e5cdd087e3a370cbb6b25083724` |
| 最終修復 APK SHA-256 | `4c2744ac91789d47292fb1cbf33e7c7c74f6bcfbb476f16c57a697069ea7be38` |
| 技術驗收 | `accepted` |

## 歷史

這款鬧鐘隨 2010 年 Xperia X10 系列的 Android 2.1 韌體提供，是 X10i
大螢幕 Eclair 系統的內建鬧鐘，而不是後期 `com.sonyericsson.alarm` 產品世代。

## 用途

可建立多組鬧鐘、設定每週重複、鈴聲、震動、標籤、貪睡時間與側邊按鍵
行為，也包含可切換外觀的類比時鐘與桌面小工具元件。

## 版本選擇

本個案鎖定已驗證 X10i 韌體內的 `2.1-update1`（`versionCode 7`）。較後期
同名或類似鬧鐘屬不同 package／產品世代，不作為這一列的「較新版」替代品。
未發現同一 X10i Eclair package 的較新候選可取代此原件。

## 修復內容

1. 改用獨立 provider authority，避免與現代 Sony 手機既有的舊鬧鐘套件衝突。
2. 移除 Android 對舊 App 套用的窄螢幕比例限制，修復底部黑邊與橫向顯示。
3. 保留從相同 X10i 韌體框架取得的原廠背景，但不在本 repository 重新散布該圖片資源。
4. 修復鬧鐘編輯頁在現代 Android 上重新掛載 ListView 時的崩潰。
5. 加入可觸控的右上角選單，取代已不存在的實體 MENU 鍵。
6. 將會觸發特權音訊 API 的舊音量元件改為公開的系統鬧鐘音量面板。
7. 改由 Android system service 取得 Vibrator，修復鬧鐘真正響起時的崩潰。

完整文字差異見 [`patches/0001-modern-android-compatibility.patch`](patches/0001-modern-android-compatibility.patch)。

## 驗證結果

同一份最終 APK 已完成：

- Sony Xperia Android 13：直向、橫向、主頁、設定、編輯、鈴聲、資料保存與還原、精準鬧鐘、貪睡、取消貪睡及關閉。
- HTC One M8 Android 6.0.1：直向、橫向、主頁、設定、編輯、鈴聲、系統音量面板及真實鬧鐘觸發與關閉。
- 兩台裝置安裝後拉回的 `base.apk` 均與最終候選 SHA-256 完全相同。
- 執行階段不需要 Root，也沒有 Sony 裝置綁定。

詳細矩陣見 [`TESTING.md`](TESTING.md)。

## 測試平台

| 平台 | Android | 安裝 | Root | 結果 |
|---|---:|---|---|---|
| Sony Xperia XQ-BC72 | 13 | 一般 Package Manager | 不需要 | 通過 |
| HTC One M8 | 6.0.1 | 一般 Package Manager | 不需要 | 通過 |

## 已知限制

- 修復版使用 Android Material framework theme，因此保存版目標為 Android 5.0 以上，不再以原始 Android 2.1 裝置為執行目標。
- Android 13 會顯示舊 SDK、Play Protect 與權限檢閱提示；Sony 測試機的 ADB 乾淨安裝需要暫時停用 ADB verifier，安裝後已立即恢復原設定。
- 新增鬧鐘後按「復原」仍會保留一筆停用鬧鐘；這是原版資料語意，本次沒有改寫。
- 已驗證 UI hierarchy 的可讀文字、控制角色／狀態及實際觸控；TalkBack 完整逐項語音巡覽尚未獨立執行。
- 原廠 APK、重簽 APK、Sony 圖片資源與簽章私鑰不在 GitHub 提供。

## 取得與重建

本 repository 只保存研究紀錄與最小修復 patch。使用者必須自行從合法持有的 Xperia X10i 韌體取得原始 `AlarmClock.apk` 與同版 framework 背景資源，再自行套用 patch、建置與簽署。

## 檔案與完整性

- 原始 APK SHA-256：`85b8168db31e24b16c9bb1515e5e9224bcce4e5cdd087e3a370cbb6b25083724`
- 私人最終 APK SHA-256：`4c2744ac91789d47292fb1cbf33e7c7c74f6bcfbb476f16c57a697069ea7be38`
- 修復版由本地研究簽章簽署，不是 Sony production signer。
- 公開檔案雜湊見 [`SHA256SUMS.txt`](SHA256SUMS.txt)。

## 安裝與回溯

最終 APK 可由一般 Package Manager 安裝，不需要 Root、Magisk 或重開機。
Sony 既有 `com.sonyericsson.alarm` 未被覆蓋；移除保存版即可回溯。HTC
亦完成安裝與移除測試，兩台拉回的 `base.apk` 均與最終雜湊一致。

## 研究與作者分工

本項目的韌體分析、APK 反編譯、修復實作、Sony／HTC 裝置驗證、證據整理與文件製作均由 OpenAI Codex 完成；使用者提供研究目標、測試設備與最終驗收決策。公開這些過程是為了讓修復內容可檢查、可重現，也清楚呈現 AI 協作在舊版 App 保存中的實際角色。

## 發布與法律聲明

GitHub 只提供專案自有文件、最小文字 patch 與去識別化證據，不提供原始或
重簽 APK、完整反編譯碼、Sony 圖片資源或簽章私鑰。Sony、Sony Ericsson、
Xperia 及相關商標與原始應用程式內容屬其各自權利人。本專案為獨立相容性
研究與軟體保存紀錄，並未獲 Sony 背書。
