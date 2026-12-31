-- Phiếu giao hàng Mega: địa chỉ in lấy từ khung "ĐỊA ĐIỂM GIAO HÀNG" của PO Mega (user chốt 02/10/2026).
-- Nạp sẵn Mega Đà Nẵng (cửa hàng 70010) đọc từ PO 70010.91075539 (job convert 3984) — các cửa hàng khác tự học
-- khi PO PDF mẫu 2026 của chúng đi qua Convert. Không đè địa chỉ đã có.
INSERT INTO `delivery_store_info` (`nhom`, `store_code`, `delivery_address`, `source`, `source_job_id`)
VALUES ('MEGA', '70010', '167, Nguyễn Sinh Sắc, P Hòa Khánh, TP Đà Nẵng', 'convert', 3984)
ON CONFLICT (`nhom`, `store_code`) DO UPDATE SET
  `delivery_address` = COALESCE(`delivery_store_info`.`delivery_address`, excluded.`delivery_address`);
