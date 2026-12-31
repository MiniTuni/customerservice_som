CREATE TABLE `email_folder_map` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`folder_path` text NOT NULL,
	`folder_key` text NOT NULL,
	`chain` text NOT NULL,
	`enabled` integer DEFAULT true NOT NULL,
	`note` text,
	`created_at` text DEFAULT (datetime('now')),
	`updated_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_email_folder_key` ON `email_folder_map` (`folder_key`);--> statement-breakpoint
CREATE TABLE `email_ingested` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`message_id` text NOT NULL,
	`attachment_name` text DEFAULT '' NOT NULL,
	`job_id` integer,
	`file_hash` text,
	`folder_path` text,
	`chain` text,
	`reason` text,
	`subject` text,
	`sender` text,
	`received_at` text,
	`created_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_email_ingested` ON `email_ingested` (`message_id`,`attachment_name`);--> statement-breakpoint
CREATE TABLE `email_scan_requests` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`mode` text DEFAULT 'scan' NOT NULL,
	`status` text DEFAULT 'pending' NOT NULL,
	`since_iso` text,
	`max_attachments` integer,
	`requested_by` integer,
	`stats` text,
	`error` text,
	`claimed_at` text,
	`finished_at` text,
	`created_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE INDEX `ix_email_scan_status` ON `email_scan_requests` (`status`,`id`);