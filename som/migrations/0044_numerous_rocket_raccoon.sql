CREATE TABLE `po_extension` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`po_core` text NOT NULL,
	`store` text NOT NULL,
	`iso_month` text,
	`end_date_iso` text NOT NULL,
	`extended_by` integer,
	`extended_at` text DEFAULT (datetime('now')),
	FOREIGN KEY (`extended_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_extension` ON `po_extension` (`po_core`,`store`);--> statement-breakpoint
CREATE INDEX `ix_po_extension_month` ON `po_extension` (`iso_month`);--> statement-breakpoint
CREATE TABLE `po_price_approval` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`period` text NOT NULL,
	`po_core` text NOT NULL,
	`abb_store_code` text NOT NULL,
	`product_cus_code` text NOT NULL,
	`approved_by` integer,
	`approved_at` text DEFAULT (datetime('now')),
	FOREIGN KEY (`approved_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_price_approval` ON `po_price_approval` (`period`,`po_core`,`abb_store_code`,`product_cus_code`);