CREATE TABLE `po_tra_ve` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`period` text NOT NULL,
	`po_core` text NOT NULL,
	`abb_store_code` text NOT NULL,
	`po` text,
	`store_name` text,
	`chain` text,
	`dsm` text,
	`fom` text,
	`ly_do` text NOT NULL,
	`tra_ve_by` integer,
	`tra_ve_by_name` text,
	`tra_ve_at` text NOT NULL,
	`trang_thai` text DEFAULT 'khoa' NOT NULL,
	`mo_by` integer,
	`mo_by_name` text,
	`mo_at` text,
	`xong_at` text
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_tra_ve` ON `po_tra_ve` (`period`,`po_core`,`abb_store_code`);--> statement-breakpoint
CREATE INDEX `ix_po_tra_ve_ky` ON `po_tra_ve` (`period`,`trang_thai`);