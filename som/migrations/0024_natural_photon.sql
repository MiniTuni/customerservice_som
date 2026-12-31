ALTER TABLE `users` ADD `scope_fom` text;--> statement-breakpoint
ALTER TABLE `users` ADD `scope_dsm` text;--> statement-breakpoint
--> Backfill mô hình 2 trường: FOM = vùng dữ liệu, DSM = định danh duyệt. DSM cũ giữ scope_fom NULL →
--> runtime tự suy FOM từ scope_dsm (giữ nguyên hành vi cũ; admin có thể gán FOM tường minh sau).
UPDATE `users` SET `scope_fom` = `scope_value` WHERE `scope_type` = 'fom';--> statement-breakpoint
UPDATE `users` SET `scope_dsm` = `scope_value` WHERE `scope_type` = 'dsm';