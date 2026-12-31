CREATE TABLE `gift_allocation` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`ma_kh` text,
	`ma_sp` text,
	`loai_gift` text,
	`period` text,
	`phan_bo` real,
	FOREIGN KEY (`upload_id`) REFERENCES `gift_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_gift_alloc_lookup` ON `gift_allocation` (`upload_id`,`ma_kh`);--> statement-breakpoint
CREATE TABLE `gift_dms` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`upload_id` integer NOT NULL,
	`ma_kh` text,
	`ten_kh` text,
	`ma_sp` text,
	`ten_sp` text,
	`quy_cach` real,
	`sl_thung` real,
	`sl_le` real,
	`sl_km_thung` real,
	`trang_thai` text,
	`chuong_trinh` text,
	`ma_chuoi` text,
	`ten_chuoi` text,
	`mien` text,
	`ngay_giao_hang` text,
	`ngay_giao_hang_iso` text,
	FOREIGN KEY (`upload_id`) REFERENCES `gift_uploads`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `ix_gift_dms_lookup` ON `gift_dms` (`upload_id`,`ma_kh`);--> statement-breakpoint
CREATE TABLE `gift_group` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`group_name` text NOT NULL,
	`loai_gift` text DEFAULT 'Sachet' NOT NULL,
	`brand_keyword` text NOT NULL,
	`size_keyword` text NOT NULL,
	`sachet_count` integer,
	`active` integer DEFAULT true NOT NULL
);
--> statement-breakpoint
CREATE TABLE `gift_group_override` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`ma_sp` text NOT NULL,
	`group_name` text NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `ux_gift_override_masp` ON `gift_group_override` (`ma_sp`);--> statement-breakpoint
CREATE TABLE `gift_uploads` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`kind` text NOT NULL,
	`period` text,
	`label` text,
	`filename` text,
	`file_hash` text,
	`row_count` integer,
	`uploaded_by` integer,
	`uploaded_at` text DEFAULT (datetime('now')),
	`is_current` integer DEFAULT false NOT NULL
);
--> statement-breakpoint
CREATE INDEX `ix_gift_uploads_kind_period` ON `gift_uploads` (`kind`,`period`);