CREATE TABLE `report_cache` (
	`key` text PRIMARY KEY NOT NULL,
	`sig` text NOT NULL,
	`r2_key` text NOT NULL,
	`bytes` integer DEFAULT 0 NOT NULL,
	`computed_at` text DEFAULT (datetime('now'))
);
