CREATE TABLE `gift_sku_scope` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`gift_code` text NOT NULL,
	`group_sku` text NOT NULL,
	`product_code` text NOT NULL,
	`updated_by` integer,
	`updated_at` text DEFAULT (datetime('now')),
	FOREIGN KEY (`updated_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_gift_sku_scope` ON `gift_sku_scope` (`gift_code`,`group_sku`,`product_code`);--> statement-breakpoint
CREATE INDEX `ix_gift_sku_scope_group` ON `gift_sku_scope` (`group_sku`);