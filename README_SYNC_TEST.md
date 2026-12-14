# SB Google Sheets API Lab 1.0

1. 建議先備份 Google Sheets。維持試算表私人、Apps Script 網頁應用程式執行身分為自己、允許未登入者連線；所有讀寫由家庭金鑰驗證。
2. 將 sync-test.html 放到 Git 專案根目錄；將 .github/workflows/pages.yml 覆蓋原檔（以 V2.3.1 原工作流程為基礎，僅多一行 cp sync-test.html _site/）。若曾自行改 workflow，只增加該行即可。
3. PowerShell: git add sync-test.html .github/workflows/pages.yml ; git commit -m "Add Google Sheets sync test" ; git push origin main
4. 等 Actions 成功，開啟 https://stevechengh.github.io/sb-taiwan-food-map/sync-test.html
5. 填 /exec 網址與家庭金鑰及裝置暱稱。GET、POST Ping、錯誤金鑰、List 依序測試。A 新增；B List、修改；A List、衝突測試、刪除；B List 確認測試店家數回零（原有測試資料除外）。
6. 寫入逾時/失敗先重新 List，不要盲目重送。資料不完整時禁止寫入。測試店家寫入同一份 Restaurants，刪除後保留墓碑。正式收藏不提供編輯操作。金鑰不保存於網頁儲存區或 GitHub。
7. 本工具不是正式同步功能。測試通過後才整合 V2.4 前端。Google Apps Script 後端 API v1 V2.5/2.5.1 為目標；建議 V2.5.1。

驗證：Node.js 語法、模擬 DOM/API 流程、V2.5.1 後端 25 組模擬測試。Chromium 導覽遭環境政策阻擋，未完成瀏覽器真實 CORS、實機和 Google Sheets 測試。
