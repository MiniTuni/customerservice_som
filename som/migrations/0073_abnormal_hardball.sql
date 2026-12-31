CREATE TABLE `portal_requests` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`portal` text DEFAULT 'winmart' NOT NULL,
	`status` text DEFAULT 'pending' NOT NULL,
	`from_date` text NOT NULL,
	`to_date` text NOT NULL,
	`portal_status` integer DEFAULT 0 NOT NULL,
	`requested_by` integer,
	`stats` text,
	`error` text,
	`phien_loi` text,
	`claimed_at` text,
	`finished_at` text,
	`created_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE INDEX `ix_portal_status` ON `portal_requests` (`status`,`id`);