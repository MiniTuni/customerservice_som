CREATE TABLE `asp_price` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`cycle` text NOT NULL,
	`short_code` text NOT NULL,
	`product_name` text,
	`asp` real NOT NULL,
	`sum_tins` real NOT NULL,
	`sum_operation` real NOT NULL,
	`src_rows` integer NOT NULL,
	`filled_from_cycle` text,
	`import_id` integer,
	`updated_at` text
);
--> statement-breakpoint
CREATE UNIQUE INDEX `idx_asp_uniq` ON `asp_price` (`cycle`,`short_code`);--> statement-breakpoint
CREATE INDEX `idx_asp_short` ON `asp_price` (`short_code`);--> statement-breakpoint
CREATE INDEX `idx_asp_import` ON `asp_price` (`import_id`);--> statement-breakpoint
CREATE TABLE `import_logs` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`type` text NOT NULL,
	`filename` text NOT NULL,
	`cycle` text,
	`rows_ok` integer DEFAULT 0 NOT NULL,
	`rows_error` integer DEFAULT 0 NOT NULL,
	`rows_replaced` integer DEFAULT 0 NOT NULL,
	`errors_json` text,
	`status` text DEFAULT 'running' NOT NULL,
	`created_by` integer,
	`created_at` text DEFAULT (datetime('now')) NOT NULL,
	`voided_by` integer,
	`voided_at` text
);
--> statement-breakpoint
CREATE INDEX `idx_import_logs_type` ON `import_logs` (`type`,`cycle`);--> statement-breakpoint
CREATE TABLE `ims_daily` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`cycle` text NOT NULL,
	`invoice_date` text NOT NULL,
	`cust_code` text NOT NULL,
	`customer_name` text,
	`short_code` text NOT NULL,
	`product_name` text,
	`sub_brand` text,
	`qty_tins` real DEFAULT 0 NOT NULL,
	`qty_cartons` real DEFAULT 0 NOT NULL,
	`value_operation_vnd` real DEFAULT 0 NOT NULL,
	`value_incentive_vnd` real DEFAULT 0 NOT NULL,
	`import_id` integer NOT NULL
);
--> statement-breakpoint
CREATE INDEX `idx_ims_cycle` ON `ims_daily` (`cycle`);--> statement-breakpoint
CREATE INDEX `idx_ims_short` ON `ims_daily` (`short_code`,`cycle`);--> statement-breakpoint
CREATE INDEX `idx_ims_import` ON `ims_daily` (`import_id`);--> statement-breakpoint
CREATE TABLE `targets` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`cycle` text NOT NULL,
	`cust_code` text NOT NULL,
	`brand` text NOT NULL,
	`product_group` text NOT NULL,
	`sub_brand_key` text,
	`target_vnd` real DEFAULT 0 NOT NULL,
	`import_id` integer NOT NULL
);
--> statement-breakpoint
CREATE INDEX `idx_targets_cycle` ON `targets` (`cycle`);--> statement-breakpoint
CREATE INDEX `idx_targets_cust` ON `targets` (`cust_code`,`cycle`);--> statement-breakpoint
CREATE INDEX `idx_targets_import` ON `targets` (`import_id`);--> statement-breakpoint
ALTER TABLE `convert_jobs` ADD `type` text;--> statement-breakpoint
ALTER TABLE `convert_jobs` ADD `params_json` text;--> statement-breakpoint
ALTER TABLE `convert_jobs` ADD `r2_key_out` text;--> statement-breakpoint
ALTER TABLE `convert_jobs` ADD `out_filename` text;