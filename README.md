# weather36hr

## 專案簡介
weather36hr 是一個以 Flutter 實作的 MVVM 範例，目標整合中央氣象局「今明 36 小時天氣預報」API。專案強調乾淨的 Repository 架構、以 Dio 進行網路存取，以及清楚的 UI 狀態，協助使用者了解載入、空資料與錯誤情況。

## 快速開始
1. 安裝 Flutter（建議使用 stable channel），並透過 Xcode 建立 iOS 模擬器環境。
2. 執行 `flutter pub get` 安裝依賴套件。
3. 使用 `flutter run` 啟動應用程式；後續功能可在後續階段逐步擴充。

## 環境設定
請參考 `docs/env-setup.md` 了解 `.env` 設定、Dio 與 flutter_dotenv 安裝，以及建置時的設定注意事項。

## 專案結構
```
lib/
  core/            # 共用工具與錯誤定義
  data/            # DTO、遠端服務、Repository 與資料映射
  domain/          # Domain Model 與 Repository 介面
  presentation/    # ViewModel、狀態物件與 UI 元件
```
docs/
  spec.md          # 架構與規劃說明

## 四種 UI 狀態
- `Loading`：正在載入或重新整理資料。
- `ContentReady`：取得並顯示完整的天氣資料。
- `EmptyResult`：輸入經正規化後仍找不到對應地點。
- `Error`：包含輸入錯誤、網路問題、解析失敗、查無資料或未知錯誤。

## 文件索引
- `docs/spec.md`：專案概觀、需求、架構與測試計畫。
- `docs/env-setup.md`：環境與組態設定流程。
- `docs/env-verify.md`：確認 `.env` 與依賴安裝的檢查清單。
