ALTER TABLE `roles` ADD `read_only` integer DEFAULT false NOT NULL;--> statement-breakpoint
ALTER TABLE `roles` ADD `mirrors_role` text;