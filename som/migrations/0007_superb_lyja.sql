CREATE TABLE `credit_due` (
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
	`delivery_date` text,
	`sale_due_date` text,
	`sale_due_date_iso` text,
	`aging` real,
	FOREIGN KEY (`upload_id`) REFERENCES `credit_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_credit_due` ON `credit_due` (`upload_id`,`cust_code`);--> statement-breakpoint
CREATE TABLE `credit_overdue` (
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
	`delivery_date` text,
	`sale_due_date` text,
	`sale_due_date_iso` text,
	`overdue_days` real,
	`invoice_amount` real,
	`received` real,
	`aging_overdue` real,
	`aging_bucket` text,
	FOREIGN KEY (`upload_id`) REFERENCES `credit_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_credit_overdue` ON `credit_overdue` (`upload_id`,`cust_code`);--> statement-breakpoint
CREATE TABLE `credit_summary` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`channel` text,
	`program_group` text,
	`on_time` real,
	`over_1_7` real,
	`over_8_15` real,
	`over_16_30` real,
	`over_90` real,
	`total_overdue` real,
	`total_ar` real,
	`credit_limit` real,
	`remaining` real,
	FOREIGN KEY (`upload_id`) REFERENCES `credit_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_credit_summary` ON `credit_summary` (`upload_id`,`program_group`);--> statement-breakpoint
CREATE TABLE `credit_uploads` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`snapshot_date` text,
	`label` text,
	`filename` text,
	`file_hash` text,
	`n_summary` integer,
	`n_overdue` integer,
	`n_due` integer,
	`uploaded_by` integer,
	`uploaded_at` text DEFAULT (datetime('now')),
	`is_current` integer DEFAULT false NOT NULL
);
--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `credit_limited` text;