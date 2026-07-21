# Sony Ericsson Messaging 2.1-update1 保存紀錄

這是 Xperia X10i Android 2.1 Eclair 內建簡訊 App 的保存與相容性修復紀錄，
package 為 `com.sonyericsson.conversations`。

本 GitHub 紀錄不提供 Sony 原始 APK、重簽 APK 或 Sony 的專有資源。

本研究在專案擁有者監督下使用 **OpenAI Codex** 完成韌體辨識、反編譯
分析、相容性修復、Sony／HTC 實機驗證、隱私檢查與文件整理。本專案是
獨立研究，未獲 Sony、Sony Ericsson、HTC 或 Google 背書。

## 狀態

- 技術驗收：`accepted`
- 階段 7 隱私驗收：`passed_after_redaction`
- 公開模式：`evidence_only`
- 私人自用 APK：僅存放於專案擁有者的私人 App Store

## 身分

- 裝置世代：Sony Ericsson Xperia X10i
- 韌體：`2.1.A.0.435`，客製版本 `1233-2792 R6B`
- 原始 package：`com.sonyericsson.conversations`
- App 版本：`2.1-update1`（`versionCode 7`）
- 原始 APK SHA-256：
  `42702916c46a8948f9e3d94b960d71b57ef8d273f553cc44be3f056cc6b2137a`

## 歷史

Messaging 是 Xperia X10i Eclair 時期的 Sony Ericsson 簡訊 App，整合會話
列表、簡訊撰寫、通知與當時的 WAP Push 入口。它與後期 Xperia Messaging
世代分開保存，不因名稱相同而合併。

## 用途

用於查看 SMS/MMS 會話、撰寫新訊息、管理通知聲與震動，以及呼叫系統
TelephonyProvider。保存測試刻意不把它設成預設 SMS App。

## 版本選擇

本列使用已驗證 X10i `2.1.A.0.435` 韌體內的 `2.1-update1` 原件。後續
Messaging 版本屬不同 Android／產品世代；未發現可直接視為本列較新版且保持
相同 Eclair 身分的候選。

## 保存候選版本

- 修復候選 APK SHA-256：
  `4b1949dbe8bfa43c268a63c47ce80a9acc1d9817262edb7aad87a03a9832e843`
- 候選 APK 已重新簽署，不含 Sony 發行者簽章。
- 安裝及已驗證的執行路徑均不需要 Root。

## 修復內容

- 封裝 Xperia X10 原有的 Suquashi 與 MIME/provider 相容類別。
- 將 Sony 私有的會話與通知查詢對應到標準 Android TelephonyProvider
  欄位，且不更改系統預設簡訊 App。
- 修復現代螢幕比例、密度、直橫屏、訊息撰寫、鍵盤與設定頁相容性。
- 只有在系統沒有對應處理程式時，才隱藏已退役的 WAP Push 設定項目。
- 將 Xperia X10 原有的媒體按鈕圖示與按壓狀態封裝進候選版本，避免
  舊 framework 資源 ID 在新系統被解析成不相關圖示。

## 驗證結果

- Sony Xperia 1 III／Android 13：主頁、安全的可見控制項、唯讀開啟
  真實會話、直屏與橫屏皆通過。
- HTC One M8／Android 6.0.1：安裝完全相同的 APK；經一般 HTC AppOps
  權限允許後，主頁、撰寫頁、直屏與橫屏皆通過。
- 測試期間沒有傳送或刪除訊息，也沒有把測試訊息偷偷標成已讀。

## 測試平台

| 平台 | Android | 安裝 | Root | 結果 |
|---|---:|---|---|---|
| Sony Xperia XQ-BC72 | 13 | 一般 Package Manager | 不需要 | 通過 |
| HTC One M8 | 6.0.1 | 一般 Package Manager；HTC AppOps 核准 | 不需要 | 通過 |

## 截圖

![Sony Android 13 直向空白訊息撰寫頁](screenshots/compose.png)

![Sony Android 13 直向設定頁](screenshots/settings.png)

## 已知限制

- 系統沒有對應 handler 時，已退役的 WAP Push 設定會隱藏。
- 沒有實際傳送、刪除訊息或改變預設 SMS role。
- HTC 需要透過一般 AppOps 畫面允許 SMS 讀寫權限。
- 本輪沒有宣稱已完成完整 TalkBack 語音巡覽。

## 檔案與完整性

- 原始 APK SHA-256：`42702916c46a8948f9e3d94b960d71b57ef8d273f553cc44be3f056cc6b2137a`
- 私人最終 v16 APK SHA-256：`4b1949dbe8bfa43c268a63c47ce80a9acc1d9817262edb7aad87a03a9832e843`
- 修復版由本地研究簽章簽署，不是 Sony production signer。
- Sony 現場拉回的 `base.apk` 與最終候選完全一致；HTC 先前測試亦使用同一雜湊。

## 安裝與回溯

以一般 Package Manager 安裝；不需要 Root、Magisk、系統替換或重開機。
回溯方式為解除安裝保存版。測試沒有變更 Google Messages 的預設 SMS role，
HTC 完成 exact-artifact 測試後已移除候選並恢復測試狀態。

## 研究與作者分工

本保存與相容性研究由 OpenAI Codex 協助完成。專案公開來源身分、雜湊、
修復範圍、測試界線與已知限制，讓結果可以被檢查與重現。

專案擁有者提供研究方向、實體設備與公開決策；OpenAI Codex 完成技術研究、
修復、測試自動化、證據核對與文件撰寫。實體手機結果由擁有者監督。

## 發布與法律聲明

GitHub 僅發布文件與已去識別化截圖，不提供 Sony 原始、重簽或重建 APK，
也不提供原廠專有程式碼或資源。私人自用 APK 只存於擁有者的受驗證私人
App Store。Sony、Sony Ericsson、Xperia、Android 與相關內容屬各自權利人。

## English summary

This record documents the preservation and compatibility repair of Sony Ericsson
Messaging `2.1-update1` from the Xperia X10i Android 2.1 firmware. The exact final
candidate passed its tested paths on Sony Android 13 and HTC Android 6.0.1 without
Root. GitHub contains documentation and privacy-reviewed screenshots only; it does
not distribute the original or rebuilt APK.
