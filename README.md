# Sony Android 2.1 Eclair App

這是一套以 Xperia X10／X10i Android 2.1 Eclair 原廠韌體為基準的 Sony
Ericsson 應用程式保存、相容性修復與實機驗證紀錄。

本系列研究與實作由專案擁有者提出方向，並使用 **OpenAI Codex** 完成韌體
整理、反編譯分析、修復、測試自動化、證據彙整與文件撰寫；所有實體手機
測試均由專案擁有者監督。本專案為獨立研究，與 Sony、Sony Ericsson 或
Google 無隸屬、合作或背書關係。

## 目前進度

| App | 原始版本 | 修復候選 | Sony Android 13 | HTC Android 6.0.1 |
|---|---:|---:|---|---|
| [Phonebook](apps/x10i-phonebook-1.0/) | 1.0 | Round 42 | 通過 | 通過 |
| [Alarm Clock](apps/xperia-x10i-alarm-clock-2.1-update1/) | 2.1-update1 | Round 6 | 通過 | 通過 |
| [Messaging](apps/xperia-x10i-messaging-2.1-update1/) | 2.1-update1 | v16 | 通過 | 通過 |
| [Calculator](apps/xperia-x10i-calculator-2.1-update1/) | 2.1-update1 | Responsive v4 | 通過 | 通過 |

## 公開原則

- 公開歷史、用途、修復項目、雜湊、測試結果、限制、乾淨截圖與重建說明。
- 不在 GitHub 提供 Sony 原始 APK、重簽 APK、韌體或原廠受著作權保護的程式碼。
- 公開修復資訊採 `patchset_only + evidence`；使用者須自行合法取得雜湊相符的原始檔。
- 專案自有文件與工具可另行授權；Sony 名稱、商標、程式、圖片與其他原廠素材仍屬其權利人。

## 系列範圍

目前短期主線以 Xperia X10／X10i 的 Android 2.1 Eclair 應用程式為準。
同名但來自其他 Android 世代的 App 會分開建檔，不會因 package 名稱相似而合併。

## 導覽

- [Phonebook 1.0 個案](apps/x10i-phonebook-1.0/)
- [Alarm Clock 2.1-update1 個案](apps/xperia-x10i-alarm-clock-2.1-update1/)
- [Messaging 2.1-update1 個案](apps/xperia-x10i-messaging-2.1-update1/)
- [Calculator 2.1-update1 個案](apps/xperia-x10i-calculator-2.1-update1/)
- [專案公開與權利說明](LEGAL.md)
