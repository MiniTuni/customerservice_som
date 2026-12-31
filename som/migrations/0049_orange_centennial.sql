CREATE TABLE `po_line_issue_qty` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`period` text NOT NULL,
	`po_core` text NOT NULL,
	`abb_store_code` text NOT NULL,
	`product_cus_code` text NOT NULL,
	`issued_tin` real NOT NULL,
	`updated_by` integer,
	`updated_at` text DEFAULT (datetime('now')),
	FOREIGN KEY (`updated_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_line_issue_qty` ON `po_line_issue_qty` (`period`,`po_core`,`abb_store_code`,`product_cus_code`);