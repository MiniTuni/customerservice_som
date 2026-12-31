CREATE TABLE `notifications` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`recipient_user_id` integer NOT NULL,
	`type` text NOT NULL,
	`title` text NOT NULL,
	`body` text,
	`link_path` text,
	`ref_entity` text,
	`ref_id` text,
	`is_read` integer DEFAULT false NOT NULL,
	`created_at` text DEFAULT (datetime('now')),
	`read_at` text,
	FOREIGN KEY (`recipient_user_id`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_notif_recipient_unread` ON `notifications` (`recipient_user_id`,`is_read`);--> statement-breakpoint
CREATE INDEX `ix_notif_recipient_created` ON `notifications` (`recipient_user_id`,`created_at`);