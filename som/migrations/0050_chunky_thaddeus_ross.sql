ALTER TABLE `notifications` ADD `count` integer;--> statement-breakpoint
CREATE INDEX `ix_notif_rollup` ON `notifications` (`recipient_user_id`,`type`,`ref_id`,`is_read`);