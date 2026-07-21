# Patch 說明

`calculator-2.1-update1-portable-responsive-v4.patch` 以 Xperia X10i
`2.1.A.0.435` 的原始 `Calculator.apk` apktool 解碼樹為基準。

Patch 只修改 Manifest 並新增直／橫屏 style；不包含 Sony APK、完整反編譯
程式碼、原廠圖像、簽章或私鑰。重建腳本會從暫存解碼樹移除過期的 publisher
signature 檔，再由使用者以自己的 keystore 簽署。
