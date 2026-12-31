CREATE TABLE `credit_upcoming` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`region` text,
	`channel` text,
	`sub_channel` text,
	`cust_program` text,
	`cust_code` text,
	`cust_name` text,
	`invoice_no` text,
	`invoice_date` text,
	`sale_due_date` text,
	`sale_due_date_iso` text,
	`invoice_amount` real,
	`aging_ontime` real,
	FOREIGN KEY (`upload_id`) REFERENCES `credit_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_credit_upcoming` ON `credit_upcoming` (`upload_id`,`cust_code`);--> statement-breakpoint
ALTER TABLE `credit_uploads` ADD `n_upcoming` integer;