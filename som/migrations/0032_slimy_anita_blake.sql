ALTER TABLE `store_master` ADD `fom` text;--> statement-breakpoint
CREATE INDEX `ix_store_abb` ON `store_master` (`upload_id`,`dms_abb_code`);