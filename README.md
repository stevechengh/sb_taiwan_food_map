# SB Taiwan Food Map V2.3 — Final Visual Edition

**升級前：V2.0–2.2 請匯出完整 ZIP；只用 Excel 無法還原照片、旅行及日記。** 新版沿用原本 LocalStorage、IndexedDB 名稱及 ZIP schema version 2，不會主動搬移或刪除舊資料。不同本機 HTML 路徑可能有不同儲存區。

## 新版內容
- 從 V2.0 可執行基礎重新整合，避開 V2.2 缺少 CITY_VISUALS 的問題。
- 五個不同主視覺（首張為使用者提供老街照片；其餘為 AI 食旅拼圖），可切換、暫停；22 縣市獨立示意圖，首頁僅六個縣市。
- 預設料理分類圖、個人照片優先、最近收藏、卡片／清單、詳細資訊、行政區篩選。料理圖為 AI 生成的分類代表素材，不是店家實拍，部分料理使用相近的示意素材。
- 圖片壓縮 WebP 並嵌入 HTML，不依賴外部圖床。使用者提供的老街圖片權利未核實，公開上線前請確認使用授權。
- PWA shell cache v23，更新時提醒重新整理；不會強制重新整理正在編輯的頁面。
- 本版不強制全面 IndexedDB 遷移，保留舊資料相容；未加入跨裝置自動同步。正式行政區圖資尚未下載成功，沿用既有手動匯入與 GitHub Actions 固定版本 checksum 驗證。

## GitHub Pages
將 ZIP 根目錄全部檔案（含隱藏的 .github）放到 repo 根目錄，Settings > Pages > GitHub Actions；Actions 成功後開啟網址。也可選 main/root，這種方式不會自動下載行政區圖資。詳細設定請見下方舊版說明。不要上傳私人備份。

# SB Taiwan Food Map V2.0 · Premium Edition

免登入、免 Firebase、免付費 API 的私人美食生活地圖。

## 先備份，再升級
1. 在 V1.3 或更早版本匯出 Excel 或 JSON 並確認檔案已存好。
2. 以 Chrome / Edge 開啟 V2.0 HTML（或解壓縮 ZIP 的 index.html）。
3. 如未出現原收藏，在「資料管理 → 匯入 Excel」選擇舊檔，確認差異預覽後安全合併。JSON 可由「收藏備份與歷史快照」匯入。
4. 不同本機 HTML 路徑不保證共用儲存。原網站同源、同瀏覽器更新時，沿用 `sb-food-map-v1` 收藏鍵；首次仍建議先備份。

## 六個頁面
- 首頁：統計、近期收藏、縣市快捷入口、快速收藏、附近搜尋、隨機抽選、批次收藏。
- 美食探索：台灣縣市地圖、收藏熱度（正式圖資載入後）、篩選、座標標記、全螢幕地圖。僅本人核對座標會用於附近搜尋及精確導航。
- 我的收藏：搜尋、標籤、狀態、縣市、消費篩選、Google Maps、原始推薦文章、個人照片、一鍵標記已吃。原始推薦文章網址在完整編輯模式填寫。
- 旅行計畫：建立旅行及起始日期、加入收藏店家、設定第幾天及時間；按日期、時間排序。透過「調整」修改日期／時間，非拖曳式行程。店家刪除後仍保留原行程名稱及網址。Excel 提供行程表；無自動路程估算。
- 美食日記：同一家店可記錄多次用餐、日期、評分、消費、心得；年度造訪統計。每次用餐獨立保存，若需要更改，可刪除該筆後重新建立。個人照片附於店家而非某一次用餐。
- 資料管理：Excel、JSON、CSV、快照、完整 ZIP、最近刪除、自訂美食分類、示範資料。桌面側邊導覽，手機底部六頁導覽；首頁與收藏頁皆可快速新增。

## Google Maps 收藏
短網址只能可靠保存原連結，無法保證自動取得店名、地址或縣市。可貼完整 Google Maps 分享文字、店家地址或完整網址，辨識其中明確資訊；如只有短網址，手動選縣市或先存待整理。店名關鍵字分類僅為建議。座標需本人確認，地圖中心 `@lat,lng` 不視為店家座標。選高雄市即可將該店列入高雄，即使尚未有精確座標。批次收藏每次最多 200 個有效網址，可選共用縣市；重複 URL/Place ID 略過。

## 本機儲存及備份
- 為維持舊版相容性，店家仍儲存在 LocalStorage，V2.0 的旅行、用餐紀錄、照片、自訂分類和最近刪除使用 IndexedDB。未全面遷移至 IndexedDB。若 IndexedDB 無法開啟，收藏及 Excel 仍可使用，新功能會提示錯誤。建議使用同一瀏覽器、同一網站，避免多分頁同時編輯。
- 照片支援 JPG/PNG/WebP，單檔最多 15 MB，縮圖最長邊 960 px，每店最多 8 張；附加資料合計上限 15 MB。使用者上傳的照片不會送往任何伺服器。
- 店家透過編輯刪除時保留最近刪除記錄（最多 50 筆），可還原；舊版歷史快照最多 10 份，僅涵蓋店家收藏。不能視為獨立備份。
- Excel 匯出八張表：美食收藏清單、縣市統計、美食分類統計、使用說明、Dashboard、旅行計畫、用餐紀錄、資料版本。店家原始及補充 Google Maps URL、推薦文章 URL 均保留；Excel 安全合併只匯入收藏工作表。若跨裝置用 Excel 匯入含自訂分類，先建立同名分類。
- 完整 ZIP 含 `sb-backup.json`，可還原店家、旅行、日記、個人照片、最近刪除與自訂分類。完整備份內容上限 20 MB，ZIP 匯入上限 22 MB。ZIP 還原為取代目前收藏及附加資料，不是合併；操作前務必先獨立下載現有完整備份。圖資、畫面偏好、舊快照不包含在 ZIP 中。
- 切勿把私人 Excel / JSON / ZIP 上傳公開 GitHub。無自動跨裝置同步；可將備份存在自己既有的雲端硬碟。瀏覽器儲存可能被清除，請定期匯出。Excel 備份確認與修改次數僅針對店家，不涵蓋附加資料。

## 台灣行政區圖資
本發行檔的正式圖資仍未包入：製作環境無法解析外部圖資下載主機。預設近似輪廓、縣市參考點，並非真實行政區界線或街道底圖，不使用舊版 OSM 圖磚。
- 可自行至 https://geo.maderaojen.me/ 下載 Taiwan County/City Boundaries GeoJSON，於探索頁點「載入行政區圖資」，或透過專案的 PowerShell 腳本下載並驗證 SHA256 後保存為 counties.geojson。
- 保留 V1.3 的 GitHub Actions 工作流：部署時嘗試下載既定 release 並校驗；失敗則發布備援圖。外部 URL/雜湊本次未重新驗證，正式圖資載入及 Actions 仍待實測。
- 原圖資標示：內政部國土測繪中心 2025 直轄市、縣（市）界線（1140318），政府資料開放授權條款第1版：https://data.gov.tw/license 。原始資料集 https://data.gov.tw/dataset/7442 。轉換發布者 Geodata。實際自行下載之圖資請確認授權與版本。

## GitHub Pages 部署
1. 建立或沿用 `sb-taiwan-food-map` repo，將發行 ZIP 內所有檔案（含 `.github/workflows/pages.yml`、`.nojekyll`）放在根目錄，勿放私人備份。
2. Settings → Pages → Build and deployment → Source → GitHub Actions。
3. Actions → Publish SB Taiwan Food Map → Run workflow（main）。後續 push main 自動部署。亦可選分支部署 main / root，但需要自己下載 counties.geojson。
4. 完成後開啟 `https://你的帳號.github.io/sb-taiwan-food-map/`，在手機瀏覽器加入主畫面。網頁更新後重新開啟確認版本 V2.0；如仍顯示舊版請重新整理，先備份資料，不要清除網站資料。GPS 需定位權限。

## QA 結果與未驗證事項
Chromium DOM 自動化測試通過：智慧收藏地址、海鮮分類、推薦網址、照片縮圖、旅行新增和加入店家、多次用餐、Excel 八張表與兩個超連結（openpyxl 開啟驗證）、ZIP 資料完整性及還原、最近刪除還原、批次收藏去重、模擬本機資料讀回、六頁 320/390/768/1440 px 無橫向溢出、無 JS 例外。測試用店名及地址為虛構範例，不代表實際店家資訊。
本環境實際 HTTP/HTTPS/file 導覽被政策阻擋，故 LocalStorage 及 IndexedDB 是模擬測試；真實 IndexedDB 交易與跨頁儲存、手機 GPS、PWA 安裝、Microsoft Excel 桌面版、正式地圖、GitHub Pages 均需使用者環境驗收。未實作 Google Places API、全自動短網址辨識、跨裝置同步、拖曳式行程、一次用餐專屬照片、全量 IndexedDB 遷移。
