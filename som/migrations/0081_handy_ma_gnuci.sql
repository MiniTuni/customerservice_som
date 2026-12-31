CREATE TABLE `po_confirm_history` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`period` text NOT NULL,
	`po_core` text NOT NULL,
	`abb_store_code` text NOT NULL,
	`po` text,
	`store_name` text,
	`chain` text,
	`dsm` text,
	`fom` text,
	`version` integer DEFAULT 0 NOT NULL,
	`action` text NOT NULL,
	`confirmation_id` integer,
	`user_id` integer,
	`user_name` text,
	`user_dsm` text,
	`at` text NOT NULL,
	`gift_qty` integer,
	`gifts` text,
	`lines` text,
	`note` text,
	`dms_status` text,
	`dms_at` text,
	`dms_do` integer DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE INDEX `ix_po_confirm_history_don` ON `po_confirm_history` (`period`,`po_core`,`abb_store_code`);--> statement-breakpoint
CREATE INDEX `ix_po_confirm_history_at` ON `po_confirm_history` (`at`);