# Round 42 修復清單

本清單描述專案自行完成的相容性修改，不收錄 Sony 原始程式碼。

| 區域 | 主要檔案／類別 | 修改目的 |
|---|---|---|
| Package 隔離 | `AndroidManifest.xml`, resource package references | 改用 `.eclair` 平行 package，保護現代 Contacts |
| Vendor 相依 | 必要 vendor interface class stubs | 讓一般安裝可解析 X10 私有相依 |
| 版面 | editor layouts, `ButtonGridLayout` | 修正巨型 divider、黑邊與響應式 3x4 撥號盤 |
| 色彩 | recent call layout/resources | 修正深色背景上的低對比文字 |
| Contacts provider | editor/query/group/export smali | 改用公開 `ContactsContract` Cursor/Data/Groups API |
| 聯絡人開啟 | `ContactsListActivity`, list adapter | 移除 Timescape／舊 QuickContact 崩潰路徑，改開本地 editor |
| 備份 | export path and composer | 使用 App 專屬外部資料夾並輸出有效 vCard |
| 分享 | `SendVcardActivity`, `SendVcardProvider` | 私有暫存檔、`content://` 與一次性讀取授權 |

最終候選沒有把測試聯絡人、測試 vCard、裝置資料或私人憑證打包進 APK。
