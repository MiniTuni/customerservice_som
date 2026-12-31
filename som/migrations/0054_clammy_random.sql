ALTER TABLE `email_scan_requests` ADD `until_iso` text;--> statement-breakpoint
ALTER TABLE `email_scan_requests` ADD `advance_watermark` integer DEFAULT true NOT NULL;