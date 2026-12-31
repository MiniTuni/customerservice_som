CREATE TABLE `audit_log` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`user_id` integer,
	`action` text,
	`entity` text,
	`entity_id` text,
	`detail` text,
	`at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE TABLE `mapped_results` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`batch_id` integer NOT NULL,
	`line_id` integer NOT NULL,
	`overall_status` text NOT NULL,
	`store_check` text,
	`tin_check` text,
	`price_check` text,
	`promo_check` text,
	`error_codes` text,
	`abb_store_code` text,
	`price_list_code` text,
	`representative_code_reg` text,
	`representative_code_abb` text,
	`pricing_representative_code` text,
	`uom` text,
	`exchange` text,
	`unit_price_exvat` real,
	`unit_price_vat` real,
	`vat` real,
	`case_price_exvat` real,
	`discount_pct` real,
	FOREIGN KEY (`batch_id`) REFERENCES `raw_po_batches`(`id`) ON UPDATE no action ON DELETE cascade,
	FOREIGN KEY (`line_id`) REFERENCES `raw_po_lines`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_results_batch` ON `mapped_results` (`batch_id`);--> statement-breakpoint
CREATE INDEX `ix_results_status` ON `mapped_results` (`batch_id`,`overall_status`);--> statement-breakpoint
CREATE TABLE `master_uploads` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`dataset` text NOT NULL,
	`filename` text,
	`file_hash` text,
	`row_count` integer,
	`r2_key` text,
	`uploaded_by` integer,
	`uploaded_at` text DEFAULT (datetime('now')),
	`is_active` integer DEFAULT true NOT NULL
);
--> statement-breakpoint
CREATE TABLE `product_mapping` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`chain` text,
	`customer_code` text,
	`customer_product_name` text,
	`customer_uom` text,
	`representative_code_reg` text,
	`exchange` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_pmap_lookup` ON `product_mapping` (`upload_id`,`chain`,`customer_code`);--> statement-breakpoint
CREATE TABLE `product_master` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`product_code` text,
	`product_name` text,
	`status` text,
	`representative_code_abb` text,
	`representative_code_reg` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_pmaster_code` ON `product_master` (`upload_id`,`product_code`);--> statement-breakpoint
CREATE TABLE `product_price` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`price_list_code` text,
	`price_list_name` text,
	`product_code` text,
	`product_name` text,
	`effective_from` text,
	`effective_to` text,
	`effective_from_iso` text,
	`effective_to_iso` text,
	`case_price_exvat` real,
	`case_price_vat` real,
	`unit_price_exvat` real,
	`unit_price_vat` real,
	`vat` real,
	`status` text,
	`pricing_representative_code` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_price_lookup` ON `product_price` (`upload_id`,`price_list_code`,`pricing_representative_code`);--> statement-breakpoint
CREATE TABLE `product_promotion` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`representative_code_reg` text,
	`representative_code_abb` text,
	`product_name` text,
	`pack_size` text,
	`type_brand` text,
	`brand` text,
	`chain` text,
	`discount_pct` real,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_promo_lookup` ON `product_promotion` (`upload_id`,`chain`,`representative_code_reg`);--> statement-breakpoint
CREATE TABLE `product_rep` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`representative_code_reg` text,
	`representative_code_abb` text,
	`pricing_representative_code` text,
	`product_name` text,
	`pack_size` text,
	`product_type` text,
	`segment` text,
	`status` text,
	`quantity` text,
	`uom` text,
	`exchange` text,
	`category` text,
	`type_brand` text,
	`brand` text,
	`case_weight` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_prep_reg` ON `product_rep` (`upload_id`,`representative_code_reg`);--> statement-breakpoint
CREATE TABLE `raw_po_batches` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`filename` text,
	`file_hash` text NOT NULL,
	`content_signature` text,
	`r2_key` text,
	`status` text DEFAULT 'imported' NOT NULL,
	`template_ok` integer,
	`validation_report` text,
	`row_count` integer,
	`ok_count` integer,
	`warning_count` integer,
	`error_count` integer,
	`chain_scope` text,
	`uploaded_by` integer,
	`uploaded_at` text DEFAULT (datetime('now')),
	`mapped_at` text
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_batch_filehash` ON `raw_po_batches` (`file_hash`);--> statement-breakpoint
CREATE TABLE `raw_po_lines` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`batch_id` integer NOT NULL,
	`row_num` integer,
	`po` text,
	`order_date` text,
	`order_date_iso` text,
	`ship_to` text,
	`cus_product_code` text,
	`chain` text,
	`quantity` text,
	`uom` text,
	`raw_json` text,
	FOREIGN KEY (`batch_id`) REFERENCES `raw_po_batches`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_lines_batch` ON `raw_po_lines` (`batch_id`);--> statement-breakpoint
CREATE TABLE `store_master` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`chain` text,
	`customer_code` text,
	`dms_abb_code` text,
	`dms_abb_name` text,
	`distributor_code` text,
	`distributor_name` text,
	`nielsen_channel_name` text,
	`erp_precinct_name` text,
	`price_list_code` text,
	`price_list_name` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_store_lookup` ON `store_master` (`upload_id`,`chain`,`customer_code`);--> statement-breakpoint
CREATE TABLE `users` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`username` text NOT NULL,
	`password_hash` text NOT NULL,
	`full_name` text,
	`role` text DEFAULT 'operator' NOT NULL,
	`is_active` integer DEFAULT true NOT NULL,
	`token_version` integer DEFAULT 0 NOT NULL,
	`must_change_password` integer DEFAULT false NOT NULL,
	`created_at` text DEFAULT (datetime('now')),
	`last_login_at` text
);
--> statement-breakpoint
CREATE UNIQUE INDEX `users_username_unique` ON `users` (`username`);