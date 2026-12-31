-- 22/12/2026 — số phiên bản cho cache kết quả của trang (`server/services/trangCache.ts`): mỗi bảng mà một trang được
-- cache có đọc thì có một dòng `t:<tên bảng>` trong `data_version`, trigger tăng số ở MỌI INSERT/UPDATE/DELETE ⇒ sửa ở
-- cửa nào cũng làm cache của trang hết hiệu lực ngay, không phải nhớ gọi hàm xoá cache.
-- Không gắn trên hai bảng lớn: `gift_dms` (mọi lượt ghi đều kết thúc bằng một câu ghi `gift_uploads`) và `ims_daily`
-- (mọi lượt ghi / huỷ đều kết thúc bằng một câu ghi `import_logs`).
-- ⚠️ D1 cộng cả dòng do trigger ghi vào `meta.changes` ⇒ trên các bảng này đừng đếm dòng bằng `meta.changes`, dùng RETURNING.
INSERT OR IGNORE INTO `data_version` (`k`, `v`) VALUES
  ('t:po_confirmations', abs(random() % 1000000000)),
  ('t:po_confirm_gifts', abs(random() % 1000000000)),
  ('t:po_tra_ve', abs(random() % 1000000000)),
  ('t:po_extension', abs(random() % 1000000000)),
  ('t:po_cancellation', abs(random() % 1000000000)),
  ('t:po_cancel_reason', abs(random() % 1000000000)),
  ('t:po_price_approval', abs(random() % 1000000000)),
  ('t:gift_uploads', abs(random() % 1000000000)),
  ('t:gift_allocation', abs(random() % 1000000000)),
  ('t:gift_transfer', abs(random() % 1000000000)),
  ('t:gift_group', abs(random() % 1000000000)),
  ('t:gift_group_override', abs(random() % 1000000000)),
  ('t:gift_sku_scope', abs(random() % 1000000000)),
  ('t:master_uploads', abs(random() % 1000000000)),
  ('t:asp_price', abs(random() % 1000000000)),
  ('t:targets', abs(random() % 1000000000)),
  ('t:import_logs', abs(random() % 1000000000)),
  ('t:raw_po_lines', abs(random() % 1000000000)),
  ('t:mapped_results', abs(random() % 1000000000)),
  ('t:raw_po_batches', abs(random() % 1000000000)),
  ('t:drive_filings', abs(random() % 1000000000)),
  ('t:users', abs(random() % 1000000000)),
  ('t:app_settings', abs(random() % 1000000000)),
  ('chotfile', abs(random() % 1000000000));
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_confirmations_ins` AFTER INSERT ON `po_confirmations` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_confirmations', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_confirmations_upd` AFTER UPDATE ON `po_confirmations` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_confirmations', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_confirmations_del` AFTER DELETE ON `po_confirmations` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_confirmations', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_confirm_gifts_ins` AFTER INSERT ON `po_confirm_gifts` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_confirm_gifts', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_confirm_gifts_upd` AFTER UPDATE ON `po_confirm_gifts` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_confirm_gifts', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_confirm_gifts_del` AFTER DELETE ON `po_confirm_gifts` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_confirm_gifts', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_tra_ve_ins` AFTER INSERT ON `po_tra_ve` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_tra_ve', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_tra_ve_upd` AFTER UPDATE ON `po_tra_ve` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_tra_ve', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_tra_ve_del` AFTER DELETE ON `po_tra_ve` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_tra_ve', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_extension_ins` AFTER INSERT ON `po_extension` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_extension', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_extension_upd` AFTER UPDATE ON `po_extension` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_extension', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_extension_del` AFTER DELETE ON `po_extension` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_extension', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_cancellation_ins` AFTER INSERT ON `po_cancellation` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_cancellation', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_cancellation_upd` AFTER UPDATE ON `po_cancellation` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_cancellation', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_cancellation_del` AFTER DELETE ON `po_cancellation` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_cancellation', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_cancel_reason_ins` AFTER INSERT ON `po_cancel_reason` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_cancel_reason', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_cancel_reason_upd` AFTER UPDATE ON `po_cancel_reason` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_cancel_reason', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_cancel_reason_del` AFTER DELETE ON `po_cancel_reason` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_cancel_reason', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_price_approval_ins` AFTER INSERT ON `po_price_approval` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_price_approval', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_price_approval_upd` AFTER UPDATE ON `po_price_approval` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_price_approval', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_po_price_approval_del` AFTER DELETE ON `po_price_approval` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:po_price_approval', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_uploads_ins` AFTER INSERT ON `gift_uploads` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_uploads', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_uploads_upd` AFTER UPDATE ON `gift_uploads` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_uploads', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_uploads_del` AFTER DELETE ON `gift_uploads` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_uploads', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_allocation_ins` AFTER INSERT ON `gift_allocation` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_allocation', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_allocation_upd` AFTER UPDATE ON `gift_allocation` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_allocation', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_allocation_del` AFTER DELETE ON `gift_allocation` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_allocation', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_transfer_ins` AFTER INSERT ON `gift_transfer` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_transfer', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_transfer_upd` AFTER UPDATE ON `gift_transfer` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_transfer', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_transfer_del` AFTER DELETE ON `gift_transfer` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_transfer', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_group_ins` AFTER INSERT ON `gift_group` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_group', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_group_upd` AFTER UPDATE ON `gift_group` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_group', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_group_del` AFTER DELETE ON `gift_group` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_group', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_group_override_ins` AFTER INSERT ON `gift_group_override` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_group_override', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_group_override_upd` AFTER UPDATE ON `gift_group_override` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_group_override', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_group_override_del` AFTER DELETE ON `gift_group_override` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_group_override', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_sku_scope_ins` AFTER INSERT ON `gift_sku_scope` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_sku_scope', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_sku_scope_upd` AFTER UPDATE ON `gift_sku_scope` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_sku_scope', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_gift_sku_scope_del` AFTER DELETE ON `gift_sku_scope` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:gift_sku_scope', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_master_uploads_ins` AFTER INSERT ON `master_uploads` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:master_uploads', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_master_uploads_upd` AFTER UPDATE ON `master_uploads` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:master_uploads', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_master_uploads_del` AFTER DELETE ON `master_uploads` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:master_uploads', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_asp_price_ins` AFTER INSERT ON `asp_price` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:asp_price', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_asp_price_upd` AFTER UPDATE ON `asp_price` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:asp_price', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_asp_price_del` AFTER DELETE ON `asp_price` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:asp_price', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_targets_ins` AFTER INSERT ON `targets` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:targets', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_targets_upd` AFTER UPDATE ON `targets` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:targets', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_targets_del` AFTER DELETE ON `targets` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:targets', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_import_logs_ins` AFTER INSERT ON `import_logs` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:import_logs', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_import_logs_upd` AFTER UPDATE ON `import_logs` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:import_logs', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_import_logs_del` AFTER DELETE ON `import_logs` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:import_logs', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_raw_po_lines_ins` AFTER INSERT ON `raw_po_lines` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:raw_po_lines', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_raw_po_lines_upd` AFTER UPDATE ON `raw_po_lines` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:raw_po_lines', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_raw_po_lines_del` AFTER DELETE ON `raw_po_lines` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:raw_po_lines', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_mapped_results_ins` AFTER INSERT ON `mapped_results` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:mapped_results', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_mapped_results_upd` AFTER UPDATE ON `mapped_results` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:mapped_results', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_mapped_results_del` AFTER DELETE ON `mapped_results` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:mapped_results', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_raw_po_batches_ins` AFTER INSERT ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:raw_po_batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_raw_po_batches_upd` AFTER UPDATE ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:raw_po_batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_raw_po_batches_del` AFTER DELETE ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:raw_po_batches', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_drive_filings_ins` AFTER INSERT ON `drive_filings` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:drive_filings', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_drive_filings_upd` AFTER UPDATE ON `drive_filings` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:drive_filings', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_drive_filings_del` AFTER DELETE ON `drive_filings` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:drive_filings', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
-- users: bỏ qua cột đổi mỗi lần đăng nhập (last_login_at, mật khẩu…).
CREATE TRIGGER `trg_dv_t_users_ins` AFTER INSERT ON `users` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:users', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_users_upd` AFTER UPDATE OF `username`, `full_name`, `role`, `is_active`, `scope_fom`, `scope_dsm` ON `users` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:users', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_users_del` AFTER DELETE ON `users` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:users', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
-- app_settings: bỏ qua khoá ghi liên tục mà không trang được cache nào đọc (khoá tạm `lock:…`, mốc của bộ hâm).
CREATE TRIGGER `trg_dv_t_app_settings_ins` AFTER INSERT ON `app_settings` WHEN NEW.`key` NOT LIKE 'lock:%' AND NEW.`key` NOT IN ('lastUserApiAt', 'xinHamLuc', 'hamLuc', 'precompute_next_from', 'don_du_lieu_lan_cuoi', 'mail.config', 'may_nap_thuc_24_24', 'dms_auto') BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:app_settings', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_app_settings_upd` AFTER UPDATE ON `app_settings` WHEN NEW.`key` NOT LIKE 'lock:%' AND NEW.`key` NOT IN ('lastUserApiAt', 'xinHamLuc', 'hamLuc', 'precompute_next_from', 'don_du_lieu_lan_cuoi', 'mail.config', 'may_nap_thuc_24_24', 'dms_auto') BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:app_settings', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_t_app_settings_del` AFTER DELETE ON `app_settings` WHEN OLD.`key` NOT LIKE 'lock:%' AND OLD.`key` NOT IN ('lastUserApiAt', 'xinHamLuc', 'hamLuc', 'precompute_next_from', 'don_du_lieu_lan_cuoi', 'mail.config', 'may_nap_thuc_24_24', 'dms_auto') BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('t:app_settings', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
-- 'chotfile': riêng mốc CHỐT của file Validation — trang Confirm PO chỉ cần mốc này, không cần mỗi nhịp đếm tiến độ đối chiếu.
CREATE TRIGGER `trg_dv_chotfile_upd` AFTER UPDATE OF `confirmed_at` ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('chotfile', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_chotfile_del` AFTER DELETE ON `raw_po_batches` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('chotfile', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
