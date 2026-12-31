CREATE TABLE `dms_account` (
	`id` integer PRIMARY KEY NOT NULL,
	`username` text NOT NULL,
	`password_enc` text NOT NULL,
	`updated_by` integer,
	`updated_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE TABLE `dms_requests` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`status` text DEFAULT 'pending' NOT NULL,
	`from_date` text NOT NULL,
	`to_date` text NOT NULL,
	`sale_channel` text DEFAULT 'MT' NOT NULL,
	`requested_by` integer,
	`stats` text,
	`error` text,
	`phien_loi` text,
	`claimed_at` text,
	`finished_at` text,
	`created_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE INDEX `ix_dms_req_status` ON `dms_requests` (`status`,`id`);