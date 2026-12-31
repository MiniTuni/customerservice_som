CREATE TABLE `personal_file_chunks` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`file_id` integer NOT NULL,
	`idx` integer NOT NULL,
	`data` text NOT NULL,
	FOREIGN KEY (`file_id`) REFERENCES `personal_files`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_personal_chunks_file` ON `personal_file_chunks` (`file_id`,`idx`);--> statement-breakpoint
CREATE TABLE `personal_files` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`owner_id` integer NOT NULL,
	`filename` text NOT NULL,
	`content_type` text,
	`size_bytes` integer,
	`note` text,
	`uploaded_at` text DEFAULT (datetime('now'))
);
--> statement-breakpoint
CREATE INDEX `ix_personal_files_owner` ON `personal_files` (`owner_id`);