CREATE TABLE `forecast_rows` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`kam` text,
	`sku_code` text,
	`sku_name` text,
	`region` text,
	`case_count` real,
	`forecast_cases` real,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_forecast_lookup` ON `forecast_rows` (`upload_id`,`sku_code`);--> statement-breakpoint
ALTER TABLE `store_master_internal` ADD `kam` text;