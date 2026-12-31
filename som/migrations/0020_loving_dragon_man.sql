CREATE TABLE `product_gift` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`ma_sp` text,
	`ten_sp` text,
	`brand` text,
	`group_sku` text,
	FOREIGN KEY (`upload_id`) REFERENCES `master_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_product_gift_code` ON `product_gift` (`upload_id`,`ma_sp`);