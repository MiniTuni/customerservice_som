ALTER TABLE `users` ADD `scope_type` text DEFAULT 'all' NOT NULL;--> statement-breakpoint
ALTER TABLE `users` ADD `scope_value` text;