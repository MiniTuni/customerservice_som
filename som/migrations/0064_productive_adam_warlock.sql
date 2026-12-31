CREATE TABLE `drive_filings` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`job_id` integer NOT NULL,
	`po` text NOT NULL,
	`abb_store_code` text,
	`store_name` text,
	`chain` text,
	`log_code` text,
	`dest_path` text NOT NULL,
	`page_from` integer,
	`page_to` integer,
	`status` text DEFAULT 'pending' NOT NULL,
	`attempts` integer DEFAULT 0 NOT NULL,
	`error` text,
	`claimed_at` text,
	`created_at` text DEFAULT (datetime('now')),
	`done_at` text,
	FOREIGN KEY (`job_id`) REFERENCES `convert_jobs`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_drive_filings_job_po` ON `drive_filings` (`job_id`,`po`);--> statement-breakpoint
CREATE INDEX `ix_drive_filings_status` ON `drive_filings` (`status`,`id`);