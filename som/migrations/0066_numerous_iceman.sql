ALTER TABLE `drive_filings` ADD `old_dest_path` text;--> statement-breakpoint
CREATE INDEX `ix_drive_filings_log` ON `drive_filings` (`log_code`);