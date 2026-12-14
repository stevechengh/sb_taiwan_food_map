# V2.3 驗證紀錄

Chromium headless，直接載入 HTML，使用模擬 LocalStorage／IndexedDB；未使用實體手機或公開網站。

- PASS：JavaScript syntax（node --check）及 Chromium 無 pageerror。
- PASS：5 張獨立主視覺切換／暫停、首頁 6 縣市、探索 22 縣市、17 種料理入口。
- PASS：智慧收藏、縣市與行政區篩選、原始推薦文章、店家詳細資訊、卡片／清單切換。
- PASS：照片上傳、個人照片優先、旅行與行程、兩次用餐紀錄。
- PASS：8 張 Excel 工作表及 Google Maps/文章超連結（openpyxl 驗證）。
- PASS：完整 ZIP 匯出／匯入、最近刪除還原、批次去重、模擬資料讀回。
- PASS：6 個頁面於 320、390、768、1440px 無水平溢出。
- 待實測：實際網站 origin 儲存、正式 GeoJSON、GitHub Pages／PWA、實體手機 GPS、Microsoft Excel。
- 不包含：全面 IndexedDB 遷移、跨裝置自動同步、每店真實照片；本版保留相容架構。
