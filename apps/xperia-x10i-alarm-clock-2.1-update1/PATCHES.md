# Patch 說明

`patches/0001-modern-android-compatibility.patch` 是相對於 Xperia X10i `2.1.A.0.435` 原始 `AlarmClock.apk` 的 apktool 文字差異。

套用前提：

1. 使用 apktool 解碼合法持有的原始 APK。
2. 從相同 X10i framework 取得直向與橫向 `semc_bg.png`，放入 patch 所引用的位置。
3. 套用 patch。
4. 使用支援 `Theme.Material` 的 Android framework 資源重新連結。
5. 對產物執行 zipalign，再用自己的簽章簽署。

Patch 不含 Sony 原始 APK、原廠背景圖片、官方簽章、測試 keystore 或任何私鑰。
