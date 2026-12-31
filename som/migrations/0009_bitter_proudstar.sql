CREATE TABLE `credit_netoff` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`region` text,
	`cust_program` text,
	`cust_code` text,
	`cust_name` text,
	`invoice_no` text,
	`netoff_amount` real,
	`overdue_days` real,
	`status` text,
	`otc_note` text,
	`pic` text,
	FOREIGN KEY (`upload_id`) REFERENCES `credit_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_credit_netoff` ON `credit_netoff` (`upload_id`,`cust_code`);--> statement-breakpoint
ALTER TABLE `credit_uploads` ADD `n_netoff` integer;