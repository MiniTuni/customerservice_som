CREATE TABLE `gift_transfer` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`period` text NOT NULL,
	`item_key` text NOT NULL,
	`loai_gift` text,
	`ten_sp` text,
	`from_ma_kh` text NOT NULL,
	`to_ma_kh` text NOT NULL,
	`qty` real NOT NULL,
	`from_chain` text,
	`to_chain` text,
	`from_dsm` text,
	`to_dsm` text,
	`from_fom` text,
	`tier` integer NOT NULL,
	`approver_type` text NOT NULL,
	`approver_scope` text,
	`status` text DEFAULT 'pending' NOT NULL,
	`reason` text,
	`requested_by` integer NOT NULL,
	`requested_at` text DEFAULT (datetime('now')),
	`decided_by` integer,
	`decided_at` text,
	`decision_note` text,
	FOREIGN KEY (`requested_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`decided_by`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE INDEX `ix_gift_transfer_period_status` ON `gift_transfer` (`period`,`status`);--> statement-breakpoint
CREATE INDEX `ix_gift_transfer_approver` ON `gift_transfer` (`status`,`approver_type`,`approver_scope`);--> statement-breakpoint
CREATE INDEX `ix_gift_transfer_period_item` ON `gift_transfer` (`period`,`item_key`);