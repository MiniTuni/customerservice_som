CREATE INDEX `ix_convert_created` ON `convert_jobs` (`created_at`);
--> statement-breakpoint
-- 16/11/2026 — số phiên bản 'issueqty' cho SL Tin xuất (`po_line_issue_qty`): trang Confirm dựng lại đơn của kỳ đọc cả
-- bảng của kỳ mỗi lượt (prod: 941 lượt/ngày × ~6,7 nghìn dòng). Trigger tăng số khi bảng đổi ⇒ isolate nhớ bản đã đọc
-- theo số này, lượt sau chỉ đọc MỘT dòng `data_version`.
INSERT OR IGNORE INTO `data_version` (`k`, `v`) VALUES ('issueqty', abs(random() % 1000000000));
--> statement-breakpoint
CREATE TRIGGER `trg_dv_issueqty_ins` AFTER INSERT ON `po_line_issue_qty` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('issueqty', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_issueqty_upd` AFTER UPDATE ON `po_line_issue_qty` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('issueqty', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_issueqty_del` AFTER DELETE ON `po_line_issue_qty` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('issueqty', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
