CREATE TABLE `store_address_alias` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`chain` text,
	`customer_code` text,
	`store_name` text,
	`address` text,
	`address_old` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_store_address_alias_upload` ON `store_address_alias` (`upload_id`,`customer_code`);