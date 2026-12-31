-- 14/11/2026 — số phiên bản 'batches' cho danh sách file Validation (`GET /api/batches`): trang Dữ liệu gốc tải lại cả
-- danh sách (~460 KB, +≈500 file/tháng) sau mỗi thao tác. Trigger tăng số khi một trong các nguồn của danh sách đổi ⇒
-- server nhớ bản đã dựng theo số này và trả 304 khi trình duyệt đã có đúng bản.
-- Nguồn của danh sách: raw_po_batches (mọi cột) · users (tên người nạp) · convert_jobs (batch_id, r2_key → đếm file gốc).
INSERT OR IGNORE INTO `data_version` (`k`, `v`) VALUES ('batches', abs(random() % 1000000000));
--> statement-breakpoint
CREATE TRIGGER `trg_dv_batches_ins` AFTER INSERT ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_batches_upd` AFTER UPDATE ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_batches_del` AFTER DELETE ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_batches_user_upd` AFTER UPDATE OF `full_name`, `username` ON `users` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_batches_job_ins` AFTER INSERT ON `convert_jobs` WHEN NEW.`batch_id` IS NOT NULL BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_batches_job_upd` AFTER UPDATE OF `batch_id`, `r2_key` ON `convert_jobs` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_batches_job_del` AFTER DELETE ON `convert_jobs` WHEN OLD.`batch_id` IS NOT NULL BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
