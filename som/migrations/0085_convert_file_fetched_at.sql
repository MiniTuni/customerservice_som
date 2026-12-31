ALTER TABLE `convert_jobs` ADD `file_fetched_at` text;
--> statement-breakpoint
-- Job ĐANG chạy lúc migration: máy nạp đã tải file từ trước khi có cột này ⇒ coi như đã tải, lấy luôn mốc
-- claim. Không điền thì luật "claim quá 90 giây mà chưa tải file" sẽ thu hồi nhầm một job đang làm dở.
UPDATE `convert_jobs` SET `file_fetched_at` = `claimed_at` WHERE `status` = 'processing' AND `claimed_at` IS NOT NULL;
