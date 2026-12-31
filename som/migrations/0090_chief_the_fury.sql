ALTER TABLE `delivery_po_info` ADD `vendor_name` text;--> statement-breakpoint
ALTER TABLE `delivery_po_info` ADD `vendor_address` text;--> statement-breakpoint
ALTER TABLE `delivery_po_info` ADD `store_code` text;
--> statement-breakpoint
-- Phiếu giao hàng Win (fix.md `phieu-giao/win-ma-ncc-khong-theo-cua-hang`, 27/10/2026): mã/tên/địa chỉ NCC theo TỪNG PO.
-- Học lại từ các job Convert Win đã xong: mỗi dòng hàng (PO, ShipTo) lấy NCC của khối cửa hàng cùng ShipTo trong
-- `meta.phieuGiao.cuaHang` của CHÍNH job đó. Đo bản sao prod 23/10: 79 job, MỖI file đúng MỘT mã NCC (cổng Win xuất
-- theo NCC) ⇒ ghép theo job là ghép theo bằng chứng. Ra 607 PO · 142 cửa hàng; riêng DC 1376 gặp 2 mã
-- (0002001599 sữa bột · 0002007604 sữa nước). Job sau thắng job trước (ORDER BY id). Số PO Win toàn chữ số ⇒ poCore = upper(trim).
INSERT INTO `delivery_po_info` (`nhom`,`po_key`,`store_code`,`vendor_code`,`vendor_name`,`vendor_address`,`source`,`source_job_id`)
SELECT 'WIN', `po`, `ship`, `ma`, `ten`, `dc`, 'convert', `jid` FROM (
  SELECT DISTINCT upper(trim(json_extract(r.value, '$.PO'))) AS `po`, trim(json_extract(r.value, '$.ShipTo')) AS `ship`,
         trim(json_extract(c.value, '$.nccMa')) AS `ma`, json_extract(c.value, '$.nccTen') AS `ten`,
         json_extract(c.value, '$.nccDiaChi') AS `dc`, j.id AS `jid`
    FROM `convert_jobs` j, json_each(j.result_rows) r, json_each(json_extract(j.result_meta, '$.phieuGiao.cuaHang')) c
   WHERE j.status = 'done' AND json_valid(j.result_rows) AND json_valid(j.result_meta)
     AND json_extract(j.result_meta, '$.adapter') IN ('VINMART', 'VINMARTPLUS')
     AND trim(json_extract(c.value, '$.shipTo')) = trim(json_extract(r.value, '$.ShipTo'))
     AND trim(coalesce(json_extract(c.value, '$.nccMa'), '')) <> ''
     AND trim(json_extract(r.value, '$.PO')) GLOB '[0-9]*' AND NOT trim(json_extract(r.value, '$.PO')) GLOB '*[^0-9]*'
   ORDER BY j.id
) WHERE true
ON CONFLICT (`nhom`, `po_key`) DO UPDATE SET
  `vendor_code` = excluded.`vendor_code`, `vendor_name` = excluded.`vendor_name`, `vendor_address` = excluded.`vendor_address`,
  `store_code` = excluded.`store_code`, `source_job_id` = excluded.`source_job_id`;