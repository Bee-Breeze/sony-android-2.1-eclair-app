# 驗證紀錄

## 精確候選

- Package：`com.android.calculator2.preserved`
- Version：`2.1-update1` (`versionCode 7`)
- SHA-256：`4af3d29aa380848cc5e191a859a0ae221d7ab998998658fb7b5d2803837bc600`
- 簽章：本地研究簽章，不是 Sony production signer。
- Runtime Root／Magisk／reboot：都不需要。

## 測試平台

| 平台 | Android | 精確 APK | 深度控制 | 結果 |
|---|---:|---|---:|---|
| Sony Xperia XQ-BC72 | 13 | pulled hash matched | 31/31 | 通過 |
| HTC One M8 | 6.0.1 | pulled hash matched | 31/31 | 通過 |

## 控制與計算

- 數字 `0` 至 `9`、小數點、加、減、乘、除、等號。
- `2+3=5`、`7-2=5`、`6x7=42`、`8/2=4`。
- 短按刪除與長按清除／清除歷史。
- `sin(0)=0`、`cos(0)=1`、`tan(0)=0`、`ln(1)=0`、`log(100)=2`。
- `5!=120`、`2^3=8`、`sqrt(9)=3`、`(2+3)x4=20`。
- π 與 e 顯示有效數值前綴。
- 除以零進入非空錯誤狀態，Activity 保持穩定。
- Home 後恢復、直橫屏切換、旋轉後重新開啟 advanced panel。

## 視覺與觸控

- Sony 與 HTC 的直屏、橫屏都填滿 App 可用區域。
- 無 App 造成的底部／側邊黑邊、裁切、按鍵重疊或不可讀文字。
- simple 與 advanced panel 的所有可見按鍵均以 UI hierarchy 中的真實 bounds 操作。
- 測試工具每次操作前確認 Calculator 是 `topResumedActivity`，避免座標落到其他 App。

## 啟動、生命週期與清理

- Sony 初次精確候選冷啟動：148 ms。
- HTC 初次精確候選冷啟動：222 ms。
- 兩台裝置深測後均恢復原本的自動旋轉設定並清除測試輸入／歷史。
- 最終 logcat 沒有屬於本 package 的 fatal exception、ANR 或 native crash。
- Sony 系統 App 未被替換；HTC 原有系統 Calculator 也未被替換。

## 回溯

HTC 實測先裝回保存版 `cee7ff5b...a725`，拉回 APK hash 完全相同；再重新
安裝 X10i 最終候選 `4af3d29a...c600`，拉回 hash 也完全相同，最終冷啟動成功。
HTC 安裝命令在回報 `Success` 後另印出 shell `Segmentation fault`，但 Package
Manager 已成功替換，App 正常啟動，且無 App 所屬 native crash；此現象保留在
內部原始安裝證據中。

## 公開重建腳本驗證

`scripts/build-and-sign.sh` 已以 hash 相符的 X10i 原件、Apktool 3.0.2 與測試
keystore 實際跑通。因 APK 簽章時間戳不同，重建整包 SHA-256 不要求等於內部
測試候選；兩份產物的 binary Manifest、`classes.dex`、`resources.arsc` 與排除
`META-INF` 後的 16 個 payload entry 均逐位元相同，payload digest 為
`595eccb84d85d14faf75903769331398d0ef074de5aec26f3bf06aacf2d02b7a`。

## 可存取性範圍

按鍵具可讀文字、enabled／focusable 狀態、可點擊 bounds，實際觸控已覆蓋。
本輪沒有執行完整 TalkBack 語音巡覽，因此不宣稱該專門測試已通過。
