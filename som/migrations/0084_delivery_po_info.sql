CREATE TABLE `delivery_po_info` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`nhom` text NOT NULL,
	`po_key` text NOT NULL,
	`vendor_code` text,
	`source` text NOT NULL,
	`source_job_id` integer,
	`updated_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_delivery_po_info` ON `delivery_po_info` (`nhom`,`po_key`);
--> statement-breakpoint
-- Phiếu giao hàng Lotte: ô MÃ VẠCH SẢN PHẨM = **Sale cd** của PO (Excel: "Mã bán hàng") — user chốt 02/10/2026.
-- Nạp sẵn 17 mã đọc từ file mẫu Lotte (purchaseOrderList + 5 PO PDF) — phủ 1.067/1.162 dòng đặt Lotte từ 08/2026.
-- CHỈ nạp mã vạch, KHÔNG nạp tên: tên trong file 07/2026 đã cũ (1-021818-000 ghi "ENSURE GOLD 800G" trong khi Product
-- Mapping nay là 850G) — sổ thắng Mapping nên nạp tên cũ là in sai tên. Không đè mã đã học từ PO (COALESCE).
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1001305000','8886451008855','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1021818000','8886451008909','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1035903000','8886451071330','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1042079000','8886451000057','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1053495000','8886451071392','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1053498000','8886451071422','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1053919000','5099864010046','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1133278000','0070074125794','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1133280000','0070074118659','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1143660000','8886451008954','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1156568000','8710428009791','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1156591000','5099864017694','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1169759000','5099864010053','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1174451000','5099864017403','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1177459000','8886451008589','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1179073000','8886451008541','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
--> statement-breakpoint
INSERT INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`source`) VALUES ('LOTTE','1179074000','8886451008558','mau') ON CONFLICT (`nhom`,`product_code`) DO UPDATE SET `barcode` = COALESCE(`delivery_product_info`.`barcode`, excluded.`barcode`);
