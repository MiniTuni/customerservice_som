CREATE TABLE `promo_generations` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`k` text NOT NULL,
	`chain` text,
	`representative_code_reg` text,
	`discount_pct` real,
	`effective_from_iso` text,
	`effective_to_iso` text,
	`source` text,
	`upload_id` integer,
	`created_by` integer,
	`created_at` text,
	`closed_at` text,
	`closed_by` integer
);
--> statement-breakpoint
CREATE INDEX `ix_promo_gen_k` ON `promo_generations` (`k`);--> statement-breakpoint
CREATE UNIQUE INDEX `ux_promo_gen_open` ON `promo_generations` (`k`) WHERE effective_to_iso IS NULL;