CREATE TABLE `convert_jobs` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`filename` text,
	`chain_hint` text,
	`source_kind` text,
	`file_hash` text,
	`r2_key` text,
	`source_b64` text,
	`status` text DEFAULT 'pending' NOT NULL,
	`result_rows` text,
	`result_meta` text,
	`error` text,
	`batch_id` integer,
	`uploaded_by` integer,
	`claimed_at` text,
	`finished_at` text,
	`created_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE INDEX `ix_convert_status` ON `convert_jobs` (`status`,`id`);--> statement-breakpoint
CREATE TABLE `convert_worker` (
	`id` integer PRIMARY KEY NOT NULL,
	`hostname` text,
	`version` text,
	`last_seen_at` text
);
