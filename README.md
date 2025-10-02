# weather36hr

## 專案簡介
weather36hr 是一個以 Flutter 實作的 MVVM 範例，整合中央氣象局「今明 36 小時天氣預報」API。專案強調乾淨的 Repository 架構、以 Dio 進行網路存取，以及清楚的 UI 狀態，協助使用者了解載入、空資料與錯誤情況。

## 快速開始
1. 安裝 Flutter（建議使用 stable channel），並透過 Xcode 建立 iOS 模擬器環境。
2. 執行 `flutter pub get` 安裝依賴套件。
3. 於專案根目錄新增 `.env`（可複製 `.env.example`）並填入 `CWA_API_KEY`，或在 `main.dart` 直接植入自己的金鑰（僅限測試）。
4. 使用 `flutter run` 啟動應用程式；後續功能可在實作階段逐步擴充。

### 主要套件
- `dio`：HTTP 客戶端，用於呼叫中央氣象局 API。
- `flutter_dotenv`：載入 `.env` 設定（開發模式）。
- `flutter_test` / `test`：測試框架（預設依賴）。

## 環境設定
- `.env`：存放 `CWA_API_KEY` 與可選的 `CWA_API_BASE`。
- 開發階段透過 `flutter_dotenv` 載入；正式版建議改用 `--dart-define` 傳遞。
- 相關筆記與檢查清單已整理於 `docs/`（為避免意外上傳，已加入 `.gitignore`）。

## 架構設計圖
```
┌────────────┐      ┌──────────────┐      ┌────────────────┐
│ Presentation│ --> │  ViewModel   │ --> │   Repository    │
│ (Widgets)   │ <-- │ (State Flow) │ <-- │ (Domain + 調度) │
└────────────┘      └─────┬────────┘      └────────┬───────┘
                           │                         │
                           │                         ▼
                           │                 ┌──────────────┐
                           │                 │ WeatherApiSvc │
                           │                 │   (Dio)       │
                           │                 └──────┬───────┘
                           │                        │
                           ▼                        ▼
                  ┌────────────────┐       ┌─────────────────┐
                  │ Domain Models  │       │  Forecast DTOs   │
                  └────────────────┘       └─────────────────┘
```
- **Presentation**：`weather_page.dart` 依 ViewState 顯示四種畫面（Idle / Loading / Result / Error）。
- **ViewModel**：`WeatherViewModelImpl` 控制狀態流，至少顯示 1 秒 Loading，再發出結果。
- **Repository**：處理台／臺別名正規化、錯誤映射與 Domain Model 組裝。
- **Service / DTO**：`DioWeatherApiService` 呼叫 CWA API，`ForecastResponseDto` 解析回傳結構。

## 專案結構
```
lib/
  core/            # 共用工具、錯誤定義與別名表
  data/            # DTO、遠端服務、Repository 實作
  domain/          # Domain Model 與 Repository 介面
  presentation/    # ViewModel、狀態物件、UI 元件
```

## UI 狀態
- `Idle`：尚未搜尋，顯示輸入提示。
- `Loading`：以 LinearProgressIndicator 呈現，至少顯示 1 秒。
- `Loaded`：卡片列表顯示時段、天氣概述、溫度、降雨率與舒適度。
- `Error`：依類型顯示訊息，並提供「重試 / 清空」操作。

## 版權說明
此專案僅做面試與學習用途，資料來源為中央氣象局開放資料平臺。
