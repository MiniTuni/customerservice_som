CREATE TABLE `inventory_rows` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`stock_iso` text,
	`locator` text,
	`region` text,
	`key_brand` text,
	`product_type` text,
	`prd_short_name` text,
	`product_name` text,
	`is_packaged_sku` text,
	`loai` text NOT NULL,
	`lot` text,
	`expiry_iso` text,
	`remaining_shl` real,
	`rms_pct` real,
	`tins_barcode` text,
	`qty_carton` real NOT NULL,
	`qty_tins` real NOT NULL,
	FOREIGN KEY (`upload_id`) REFERENCES `inventory_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_inventory_rows_upload` ON `inventory_rows` (`upload_id`);--> statement-breakpoint
CREATE TABLE `inventory_uploads` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`stock_iso` text,
	`filename` text,
	`file_hash` text,
	`n_rows` integer,
	`n_canh_bao` integer,
	`r2_key` text,
	`uploaded_by` integer,
	`uploaded_at` text DEFAULT (datetime('now'))
);
