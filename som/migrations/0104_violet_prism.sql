CREATE INDEX `ix_convert_cho_tinh` ON `convert_jobs` (`status`,`batch_id`,`id`);--> statement-breakpoint
CREATE INDEX `ix_notif_don` ON `notifications` (`is_read`,`created_at`);