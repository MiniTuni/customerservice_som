CREATE TABLE `delivery_product_info` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`nhom` text NOT NULL,
	`product_code` text NOT NULL,
	`barcode` text,
	`product_name` text,
	`uom` text,
	`source` text NOT NULL,
	`source_job_id` integer,
	`updated_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_delivery_product_info` ON `delivery_product_info` (`nhom`,`product_code`);--> statement-breakpoint
CREATE TABLE `delivery_store_info` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`nhom` text NOT NULL,
	`store_code` text NOT NULL,
	`store_label` text,
	`delivery_address` text,
	`buyer_name` text,
	`buyer_address` text,
	`vendor_code` text,
	`vendor_name` text,
	`vendor_address` text,
	`source` text NOT NULL,
	`source_job_id` integer,
	`updated_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_delivery_store_info` ON `delivery_store_info` (`nhom`,`store_code`);
--> statement-breakpoint
-- Nạp sẵn sổ tra cứu phiếu giao hàng từ 3 file mẫu user gửi 02/10/2026 (source = mau). PO đi qua Convert sẽ ghi đè.
-- Khoá: cửa hàng = normPart(mã cửa hàng phía chuỗi) · mã hàng = chỉ giữ A-Z0-9 (Lotte ghi 1-184163-000 lẫn 1184163000).
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1563','1563 - WM VCP AGG Long Xuyên','Phường Mỹ Bình, Thành phố Long Xuyên, T. An Giang,Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1519','1519 - WM CTO Ninh Kiều','42 đường 30/4, P. An Phú, Q. Ninh Kiều, TP. Cần Thơ Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1602','1602 - WM VCP HUG Vị Thanh','TTTM Vincom Plaza Hậu Giang, Khu vực 3,Phường 5, TP. Vị Thanh, tỉnh Hậu Giang,Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1547','1547 - WM VCP CTO Cần Thơ','2 Hùng Vương, P. Thới Bình, Q. Ninh Kiều, TP. Cần Thơ Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1587','1587 - WM VCP CTO Xuân Khánh','209, đường 30/4, Phường Xuân Khánh , Q. Ninh Kiều , TP. Cần Thơ, Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1639','1639 - WM VCP STG Sóc Trăng','Tầng 2 TTTM Vincom Plaza Sóc Trăng, đường Trần Hưng Đạo, Phường 2, Thành phố Sóc Trăng, T. Sóc Trăng Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1640','1640 - WM VCP CMU Cà Mau','TTTM Vincom Plaza Cà Mau, Phường 1, Thành phố Cà Mau, T. Cà Mau ,Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1703','1703 - WM VCP BLU Bạc Liêu','Gian hàng L2-01 TTTM Vincom Plaza Trần Huỳnh, Bạc Liêu, số 109 Trần Huỳnh, P7, T. Bạc Liêu Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('WIN','1599','1599 - WM VCP KGG Rạch Giá','TTTM Vincom Plaza Kiên Giang Lô A12 , Khu phố 1, Phường Vĩnh Bảo , Thành Phố Rạch Giá , T. Kiên Giang, Việt Nam',NULL,NULL,'2007602','CN Cty TNHH Dinh Dưỡng 3A (Việt Nam) Tại Cần Thơ',NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('LOTTE','TAY NINH','Lotte Mart Tây Ninh','TTC PLAZA TÂY NINH,Số 217-219 Đường 30/04,Khu phố 15, Phường Tây Ninh,Tỉnh Tây Nình','Lotte Mart Tây Ninh','TTC PLAZA TÂY NINH,Số 217-219 Đường 30/04,Khu phố 15, Phường Tây Ninh,Tỉnh Tây Nình',NULL,NULL,NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_store_info` (`nhom`,`store_code`,`store_label`,`delivery_address`,`buyer_name`,`buyer_address`,`vendor_code`,`vendor_name`,`vendor_address`,`source`) VALUES ('MEGA','10012',NULL,'QL1A, P Tân Thới Hiệp, Quận 12, HCM',NULL,NULL,NULL,NULL,NULL,'mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10142239','8886451008909','Sữa bột hương vani Ensure Gold hộp 850g/800g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10142238','8886451008855','Sữa bột hương vani Ensure Gold hộp 400g/380g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010449','8886451071323','PEDIASURE Sữa bột hương VANI 800G T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010450','8886451071316','PEDIASURE Sữa bột hương VANI 380G T24','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010451','8886451071330','PEDIASURE SB HUONG VANI 1.6KG T6','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010452','8886451000057','SIMILAC SB MOM 900G T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10639845','5391523059503','sữa bột SIMILAC IQ3vani 900g HMO','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10195065','509964010008','SIMILAC SDD HMO IQ HƯƠNG VANI 110ML*4','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10142245','8886451008923','Ensure Gold huong CA PHE 800g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010556','8886451071446','SB Abbott Grow4 (GPower) 900g >2T T24','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010558','8886451071392','SB Abbott G.Gold3+ 900g trẻ 3-6 tuoi T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010560','8886451071422','SB Abbott G.Gold6+ 900g/850g 6tuoi trở lên T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010561','8886451008541','ABBOTT SB GLUCERNA SR 380G','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010562','8886451008558','Sữa bột h.vani Glucerna Abbott hộp 800g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10141648','8886451006981','ENSURE ĐẠM THƯC VẬT 800G','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10639844','5391523059480','Sữa bột SIMILAC IQ 2 ( HMO)900G T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10639846','5391523059510','SỮA BỘT SIMILAC 3 1,7KG','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10639848','5391523059534','SB Similac IQ 4 (HMO) vani 900g 2-6 tuoi T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10011169','5099864010046','SB Abbott Grow Gold 180ml 2 tuoi trở lên','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10011170','070074117591','Sữa AB.vani Ensure Gold Vigor 237ml','CHAI','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10639842','5391523059466','SB Similac Newborn IQ HMO 900gr','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10181063','8886451004956','Ensure Gold huong ca phe 400g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10639849','5391523059541','SB Similac IQ 4 (HMO) vani 1.7kg T6','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10142240','8886451008879','SB Ensure Gold Ít Ngọt Hương Vani 380g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10142241','8886451008886','SB Ensure Gold Ít Ngọt Hương Vani 800g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10281000','8886451008589','Glucerna Hương Lúa Mạch 800g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10142243','8886451008954','SB Ensure Gold H.Lúa Mạch 800g','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10317250','8710428009791','Sữa Glucerna Liquid Vanilla 220ml','CHAI','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10601706','8886451001955','sữa bột SIMILAC IQ 1 new born (HMO) 900G T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10601711','8886451002006','SB Similac IQ 3 (HMO) vani 1.7kg T6','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10638799','5099864010053','ABBOTT GROW SDD h.vani 110ml T48','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010554','8886451008206','SB Abbott Grow (GPower)900g/850g 1-2tuoi T12','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10601709','8886451002044','Sữa bột SIMILAC IQ 3(HMO) 400G T24','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010557','8886451071453','ABBOTT Sữa bột GROW 4 1.7KG T6','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10280999','8886451002051','GLUCERNA LÚA MẠCH 400G','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10325038','070074118659','Sữa ab Ensure Immune 237 ml','CHAI','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10317251','070074125794','Sữa ab Pediasure 1+ vani 237 ml','CHAI','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10325037','070074120058','Sữa ab Pediasure 1+ socola 237 ml','CHAI','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10010447','8938508603015','sữa Ensure bột vani 850g t12','GÓI 2','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10170141','2050000829741','PEDIASURE Sữa dinh dưỡng h. vani 180ml','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10170142','2050000829758','PEDIASURE Sữa dinh dưỡng h. vani 110ml','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10600867','5099864017694','SIMILAC SDD Eye-Q hương vani 180ml*4','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10195052','5099864013207','PEDIASURE Sữa d.dưỡngvani 10+180ml*4 48T','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10639841','5391523059459','SB Similac Newborn IQ HMO 400gr','LON','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10266321','5099864016451','ABBOTT GROW SDD vị cacao 180ml*4','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10170443','2050000854415','PEDIASURE TPDD hương socola 180ml','G4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('WIN','10198115','070074127309','ENSURE GOLD Thực phẩm d.dưỡng yhọc 237ml','CHAI','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('LOTTE','1174450000','5099864017397','SUA PEDIASURE VANI 110ML*4','Lốc*4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('LOTTE','1180060000','5099864017427','SUA PEDIASURE CHOCOLATE 180ML*4','Lốc*4','mau');
--> statement-breakpoint
INSERT OR IGNORE INTO `delivery_product_info` (`nhom`,`product_code`,`barcode`,`product_name`,`uom`,`source`) VALUES ('LOTTE','1184163000','5099864013207','SBPS PEDIASURE 10+ VANI 180ML','Lốc*4','mau');
