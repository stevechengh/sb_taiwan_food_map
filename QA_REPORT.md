# V2.4 Family Edition QA — 2026-12-14

Base: SB Taiwan Food Map V2.3.1. Existing LocalStorage key and IndexedDB names preserved; API v1 schema retained; no live credentials used. Frontend only patch.

## New functionality
Chromium Playwright, two isolated browser instances (additional device for duplicate check), simulated shared API v1 and LocalStorage/IndexedDB. Each PASS represents a scenario group, not independent assertion count.

PASS initial local upload; excludes demos and API lab tombstones
PASS second device initial download
PASS new store cross-device
PASS update cross-device
PASS revision conflict keeps both versions; adopt cloud explicitly
PASS lost response replay uses same operation ID, subsequent edits preserved
PASS offline outbox survives simulated reload
PASS delete propagates and retains revision tombstone
PASS first merge duplicate prompts; no silent ID rewrite
PASS incomplete cloud list blocks writes, retry recovers
PASS pause/resume preserves outbox
PASS optional key persistence, no key in backups, forget key
PASS protect against full restore replacing family cloud
PASS mobile UI 320/390/768/1440 without page errors

## V2.3.1 regression with family disabled

PASS simulated LocalStorage reload
PASS mobile county click, zoom, clear filters, no-coordinate record and original URL
PASS reopen and reset
PASS pending reason and correction
PASS empty county and prefill add
PASS marker opens detail
PASS home card and full list
PASS simulated GeoJSON shape selection and bounds
PASS Excel regression
PASS responsive sheet 320/390/768/1440 and no page errors
PASS launch and simulated IndexedDB
PASS smart collection and article
PASS photo IDB and card
PASS trip create and day item
PASS multiple visits
PASS 8 Excel sheets and hyperlinks
PASS full backup archive
PASS trash restore
PASS simulated database readback
PASS ZIP restore
PASS batch dedup
PASS responsive 6 pages, 320/390/768/1440px, no JS errors

## Static checks
- Node.js syntax check of complete inline application JavaScript: PASS.
- Original workflow only requires existing three modified static files; test page and workflow remain unchanged.
- Actual Google Sheets API, mobile Safari/Chrome, background/foreground behavior, service worker updates, storage quota recovery and real county GeoJSON: pending real-device verification. Actual existing API v1 CRUD was previously verified by user in API Lab; does not constitute V2.4 acceptance.
- The simulation checks operation ID replay, revision and tombstone semantics; it is not a Google Apps Script implementation or security audit.
