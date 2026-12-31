ALTER TABLE `po_raw_confirmed` ADD `discount_pct` real;--> statement-breakpoint
-- Điền ngược %KM cho snapshot đã Chốt từ lần đối chiếu mới nhất của chính batch đó (cùng câu với poRawRepo.syncDiscountFromMapping).
UPDATE `po_raw_confirmed` SET `discount_pct` = (
  SELECT mr.discount_pct FROM mapped_results mr JOIN raw_po_lines l ON l.id = mr.line_id
  WHERE mr.batch_id = po_raw_confirmed.batch_id AND l.po IS po_raw_confirmed.po
    AND mr.abb_store_code IS po_raw_confirmed.abb_store_code
    AND l.cus_product_code IS po_raw_confirmed.product_cus_code
  ORDER BY mr.id LIMIT 1);
