-- ─────────────────────────────────────────────────────────────────────────────
-- 0033 — Giá PO đóng băng trong snapshot  +  SỬA "sai giá" GIẢ do bụi làm tròn
--
-- (1) `po_raw_confirmed.price_po` — giá khách trả / 1 Tin (= `mapped_results.price_po_tin`).
--     Không suy lại được từ `value_order ÷ order_tin` ở tầng đọc: **68% dòng có value_order NULL**
--     (file PO không có cột "Value Order"; engine tự fallback `qty × Price`) ⇒ màn DSM sẽ hiện
--     "Sai giá" mà cột Giá PO TRỐNG ở 458/597 dòng — đúng chỗ DSM cần nhìn nhất.
--
-- (2) SỬA DỮ LIỆU ĐÃ ĐÓNG BĂNG: `pricePo = tổng tiền ÷ số lon` nên luôn có đuôi lẻ (347.962,75).
--     So thẳng với giá chuẩn (347.963) ra gap = +0,25đ ⇒ báo "Check price" trong khi tiền khách ghi ĐÚNG.
--     Đo trên prod: **24/621 dòng "Check price" là dương tính GIẢ kiểu này**. Nay so ở mức ĐỒNG
--     (làm tròn cả hai vế) — GIỐNG HỆT engine mới (`checkPriceGap`) nên KHÔNG cần map lại toàn bộ file.
--
-- Khoá nối `po_raw_confirmed` ↔ `mapped_results` là (batch_id, po, mã SP) — đã kiểm trên dữ liệu prod:
-- **duy nhất 1627/1627 dòng**. `ORDER BY r.id LIMIT 1` là chốt an toàn phòng dữ liệu tương lai trùng khoá.
-- ─────────────────────────────────────────────────────────────────────────────

ALTER TABLE `po_raw_confirmed` ADD `price_po` real;--> statement-breakpoint

-- (2a) Tính lại GAP + Confirm Price ở mức ĐỒNG (giữ đúng công thức nghiệp vụ: Check khi gap>0 hoặc gap<-1).
UPDATE mapped_results
SET gap_price = CAST(ROUND(final_price_dms) AS INTEGER) - CAST(ROUND(price_po_tin) AS INTEGER),
    confirm_price = CASE
      WHEN (CAST(ROUND(final_price_dms) AS INTEGER) - CAST(ROUND(price_po_tin) AS INTEGER)) > 0
        OR (CAST(ROUND(final_price_dms) AS INTEGER) - CAST(ROUND(price_po_tin) AS INTEGER)) < -1
      THEN 'Check price' ELSE 'OK' END
WHERE price_po_tin IS NOT NULL AND final_price_dms IS NOT NULL;--> statement-breakpoint

-- (2b) Dòng vừa hết "Check price" thì bỏ luôn mã cảnh báo PRICE_GAP...
UPDATE mapped_results
SET error_codes = (SELECT json_group_array(value) FROM json_each(mapped_results.error_codes) WHERE value <> 'PRICE_GAP')
WHERE confirm_price = 'OK' AND error_codes LIKE '%PRICE_GAP%';--> statement-breakpoint

-- (2c) ...và hạ overall về OK nếu KHÔNG còn mã cảnh báo nào (ERROR giữ nguyên — lỗi khác nặng hơn).
UPDATE mapped_results
SET overall_status = 'OK'
WHERE overall_status = 'WARNING' AND (error_codes IS NULL OR error_codes = '[]' OR json_array_length(error_codes) = 0);--> statement-breakpoint

-- (3a) Backfill Giá PO vào snapshot (đóng băng — không suy lại ở tầng đọc).
UPDATE po_raw_confirmed
SET price_po = (
  SELECT r.price_po_tin FROM mapped_results r
  JOIN raw_po_lines l ON l.id = r.line_id
  WHERE l.batch_id = po_raw_confirmed.batch_id
    AND IFNULL(l.po, '') = IFNULL(po_raw_confirmed.po, '')
    AND IFNULL(l.cus_product_code, '') = IFNULL(po_raw_confirmed.product_cus_code, '')
  ORDER BY r.id LIMIT 1
);--> statement-breakpoint

-- (3b) Đồng bộ trạng thái giá + overall ĐÃ ĐÓNG BĂNG theo kết quả (2) — nếu không, màn DSM vẫn thấy
-- "sai giá" giả và sẽ ẩn oan bảng quà của nhóm SKU đó.
UPDATE po_raw_confirmed
SET price_status = (
  SELECT r.confirm_price FROM mapped_results r
  JOIN raw_po_lines l ON l.id = r.line_id
  WHERE l.batch_id = po_raw_confirmed.batch_id
    AND IFNULL(l.po, '') = IFNULL(po_raw_confirmed.po, '')
    AND IFNULL(l.cus_product_code, '') = IFNULL(po_raw_confirmed.product_cus_code, '')
  ORDER BY r.id LIMIT 1
),
overall_status = (
  SELECT r.overall_status FROM mapped_results r
  JOIN raw_po_lines l ON l.id = r.line_id
  WHERE l.batch_id = po_raw_confirmed.batch_id
    AND IFNULL(l.po, '') = IFNULL(po_raw_confirmed.po, '')
    AND IFNULL(l.cus_product_code, '') = IFNULL(po_raw_confirmed.product_cus_code, '')
  ORDER BY r.id LIMIT 1
)
WHERE EXISTS (
  SELECT 1 FROM mapped_results r
  JOIN raw_po_lines l ON l.id = r.line_id
  WHERE l.batch_id = po_raw_confirmed.batch_id
    AND IFNULL(l.po, '') = IFNULL(po_raw_confirmed.po, '')
    AND IFNULL(l.cus_product_code, '') = IFNULL(po_raw_confirmed.product_cus_code, '')
);
