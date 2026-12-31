CREATE TABLE `store_master_internal` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`abbott_code` text,
	`store_name` text,
	`chain` text,
	`region` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_store_internal_lookup` ON `store_master_internal` (`upload_id`,`abbott_code`);--> statement-breakpoint
ALTER TABLE `gift_dms` ADD `ten_loai_kh` text;