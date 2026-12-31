CREATE TABLE `mail_message_files` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`message_id` integer NOT NULL,
	`filing_id` integer NOT NULL,
	`chain` text,
	`dest_path` text NOT NULL,
	`zip_name` text NOT NULL,
	FOREIGN KEY (`message_id`) REFERENCES `mail_messages`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_mail_message_files_filing` ON `mail_message_files` (`filing_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `ux_mail_message_files_msg_filing` ON `mail_message_files` (`message_id`,`filing_id`);--> statement-breakpoint
CREATE TABLE `mail_messages` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`run_id` integer NOT NULL,
	`log_code` text NOT NULL,
	`part` integer DEFAULT 1 NOT NULL,
	`part_total` integer DEFAULT 1 NOT NULL,
	`to_addrs` text NOT NULL,
	`cc_addrs` text DEFAULT '[]' NOT NULL,
	`subject` text NOT NULL,
	`body` text DEFAULT '' NOT NULL,
	`status` text DEFAULT 'pending' NOT NULL,
	`attempts` integer DEFAULT 0 NOT NULL,
	`file_count` integer DEFAULT 0 NOT NULL,
	`byte_size` integer DEFAULT 0 NOT NULL,
	`entry_id` text,
	`sent_at` text,
	`error` text,
	`created_at` text DEFAULT (datetime('now')),
	FOREIGN KEY (`run_id`) REFERENCES `mail_runs`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_mail_messages_run_log_part` ON `mail_messages` (`run_id`,`log_code`,`part`);--> statement-breakpoint
CREATE INDEX `ix_mail_messages_status` ON `mail_messages` (`status`,`id`);--> statement-breakpoint
CREATE TABLE `mail_runs` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`run_date` text NOT NULL,
	`slot` text NOT NULL,
	`mode` text DEFAULT 'test' NOT NULL,
	`status` text DEFAULT 'pending' NOT NULL,
	`claimed_at` text,
	`done_at` text,
	`error` text,
	`created_by` integer,
	`created_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_mail_runs_date_slot` ON `mail_runs` (`run_date`,`slot`);--> statement-breakpoint
CREATE INDEX `ix_mail_runs_status` ON `mail_runs` (`status`,`id`);