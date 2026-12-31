CREATE TABLE `po_raw_confirmed` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`batch_id` integer NOT NULL,
	`po_raw_date` text,
	`po` text,
	`abb_store_code` text,
	`store_name` text,
	`fom` text,
	`dsm` text,
	`chain` text,
	`region` text,
	`product_cus_code` text,
	`product_name` text,
	`order_tin` real,
	`price_dms` real,
	`value_order` real,
	`credit_status` text,
	`price_status` text,
	`overall_status` text,
	FOREIGN KEY (`batch_id`) REFERENCES `raw_po_batches`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_po_raw_confirmed_date` ON `po_raw_confirmed` (`po_raw_date`);--> statement-breakpoint
CREATE INDEX `ix_po_raw_confirmed_batch` ON `po_raw_confirmed` (`batch_id`);--> statement-breakpoint
ALTER TABLE `raw_po_batches` ADD `confirmed_at` text;--> statement-breakpoint
ALTER TABLE `raw_po_batches` ADD `confirmed_by` integer;--> statement-breakpoint
ALTER TABLE `raw_po_batches` ADD `po_raw_date` text;