CREATE TABLE `cancel_reason` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`reason` text,
	`note` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_cancel_reason_upload` ON `cancel_reason` (`upload_id`,`reason`);--> statement-breakpoint
CREATE TABLE `po_cancel_reason` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`po_core` text NOT NULL,
	`store` text NOT NULL,
	`comp` text NOT NULL,
	`product_name` text,
	`reason` text,
	`note` text
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_cancel_reason` ON `po_cancel_reason` (`po_core`,`store`,`comp`);--> statement-breakpoint
CREATE INDEX `ix_po_cancel_reason_month` ON `po_cancel_reason` (`po_core`,`store`);--> statement-breakpoint
CREATE TABLE `po_cancellation` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`po_core` text NOT NULL,
	`store` text NOT NULL,
	`iso_month` text,
	`cancelled_by` integer,
	`cancelled_at` text DEFAULT (datetime('now')),
	FOREIGN KEY (`cancelled_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_cancellation` ON `po_cancellation` (`po_core`,`store`);--> statement-breakpoint
CREATE INDEX `ix_po_cancellation_month` ON `po_cancellation` (`iso_month`);--> statement-breakpoint
ALTER TABLE `po_raw_confirmed` ADD `order_date_iso` text;--> statement-breakpoint
ALTER TABLE `po_raw_confirmed` ADD `end_date_iso` text;--> statement-breakpoint
UPDATE `po_raw_confirmed` SET `order_date_iso` = (
	SELECT l.order_date_iso FROM raw_po_lines l
	WHERE l.batch_id = po_raw_confirmed.batch_id
		AND IFNULL(l.po,'') = IFNULL(po_raw_confirmed.po,'')
		AND IFNULL(l.cus_product_code,'') = IFNULL(po_raw_confirmed.product_cus_code,'')
	ORDER BY l.id LIMIT 1)
WHERE `order_date_iso` IS NULL;--> statement-breakpoint
UPDATE `po_raw_confirmed` SET `end_date_iso` = (
	SELECT l.end_date_iso FROM raw_po_lines l
	WHERE l.batch_id = po_raw_confirmed.batch_id
		AND IFNULL(l.po,'') = IFNULL(po_raw_confirmed.po,'')
		AND IFNULL(l.cus_product_code,'') = IFNULL(po_raw_confirmed.product_cus_code,'')
	ORDER BY l.id LIMIT 1)
WHERE `end_date_iso` IS NULL;