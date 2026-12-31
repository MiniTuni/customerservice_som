CREATE TABLE `po_raw_version` (
	`k` text PRIMARY KEY NOT NULL,
	`v` integer DEFAULT 0 NOT NULL
);
--> statement-breakpoint
-- Hạt giống '*' NGẪU NHIÊN: dựng lại bảng (mirror local, khôi phục) không lặp lại số cũ ⇒ không trúng nhầm report_cache cũ.
INSERT OR IGNORE INTO `po_raw_version` (`k`, `v`) VALUES ('*', abs(random() % 1000000000));
--> statement-breakpoint
-- Mọi bước đều là UPSERT + COALESCE: thiếu dòng '*' cũng KHÔNG được làm hỏng lệnh ghi snapshot (NOT NULL).
-- Dòng tháng mới lấy giá trị khởi đầu = số '*' hiện tại (luôn tăng) ⇒ không trùng chữ ký đã từng phát ra.
CREATE TRIGGER `trg_po_raw_ver_ins` AFTER INSERT ON `po_raw_confirmed` BEGIN
  INSERT INTO `po_raw_version` (`k`, `v`) VALUES ('*', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
  INSERT INTO `po_raw_version` (`k`, `v`)
    VALUES (COALESCE(substr(COALESCE(NEW.`po_raw_date`, NEW.`order_date_iso`), 1, 7), ''),
            COALESCE((SELECT `v` FROM `po_raw_version` WHERE `k` = '*'), 0))
    ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_po_raw_ver_del` AFTER DELETE ON `po_raw_confirmed` BEGIN
  INSERT INTO `po_raw_version` (`k`, `v`) VALUES ('*', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
  INSERT INTO `po_raw_version` (`k`, `v`)
    VALUES (COALESCE(substr(COALESCE(OLD.`po_raw_date`, OLD.`order_date_iso`), 1, 7), ''),
            COALESCE((SELECT `v` FROM `po_raw_version` WHERE `k` = '*'), 0))
    ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_po_raw_ver_upd` AFTER UPDATE ON `po_raw_confirmed` BEGIN
  INSERT INTO `po_raw_version` (`k`, `v`) VALUES ('*', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
  INSERT INTO `po_raw_version` (`k`, `v`)
    VALUES (COALESCE(substr(COALESCE(OLD.`po_raw_date`, OLD.`order_date_iso`), 1, 7), ''),
            COALESCE((SELECT `v` FROM `po_raw_version` WHERE `k` = '*'), 0))
    ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
  INSERT INTO `po_raw_version` (`k`, `v`)
    VALUES (COALESCE(substr(COALESCE(NEW.`po_raw_date`, NEW.`order_date_iso`), 1, 7), ''),
            COALESCE((SELECT `v` FROM `po_raw_version` WHERE `k` = '*'), 0))
    ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
