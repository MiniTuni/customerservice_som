CREATE TABLE `po_confirm_gifts` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`confirmation_id` integer NOT NULL,
	`period` text NOT NULL,
	`abb_store_code` text NOT NULL,
	`group_sku` text,
	`gift_code` text NOT NULL,
	`gift_name` text,
	`scheme` integer,
	`entitlement` integer,
	`qty` integer NOT NULL,
	`remaining_at_submit` real,
	FOREIGN KEY (`confirmation_id`) REFERENCES `po_confirmations`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_po_confirm_gifts_conf` ON `po_confirm_gifts` (`confirmation_id`);--> statement-breakpoint
CREATE INDEX `ix_po_confirm_gifts_hold` ON `po_confirm_gifts` (`period`,`abb_store_code`,`gift_code`);--> statement-breakpoint
CREATE TABLE `po_confirmations` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`period` text NOT NULL,
	`po_raw_date` text,
	`po` text NOT NULL,
	`po_core` text NOT NULL,
	`abb_store_code` text NOT NULL,
	`store_name` text,
	`chain` text,
	`dsm` text,
	`fom` text,
	`status` text DEFAULT 'submitted' NOT NULL,
	`note` text,
	`gift_qty` integer DEFAULT 0 NOT NULL,
	`line_count` integer DEFAULT 0 NOT NULL,
	`submitted_by` integer,
	`submitted_at` text,
	`keyed_by` integer,
	`keyed_at` text,
	FOREIGN KEY (`submitted_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`keyed_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_confirm_po_store` ON `po_confirmations` (`po_core`,`abb_store_code`);--> statement-breakpoint
CREATE INDEX `ix_po_confirm_period` ON `po_confirmations` (`period`);--> statement-breakpoint
CREATE INDEX `ix_po_confirm_status` ON `po_confirmations` (`status`);--> statement-breakpoint
ALTER TABLE `po_raw_confirmed` ADD `representative_code_reg` text;--> statement-breakpoint
ALTER TABLE `product_gift` ADD `scheme` integer;--> statement-breakpoint
ALTER TABLE `product_master` ADD `group_sku` text;