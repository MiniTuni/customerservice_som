DROP INDEX `ux_po_confirm_po_store`;--> statement-breakpoint
CREATE UNIQUE INDEX `ux_po_confirm_period_po_store` ON `po_confirmations` (`period`,`po_core`,`abb_store_code`);--> statement-breakpoint
CREATE INDEX `ix_master_uploads_active` ON `master_uploads` (`dataset`,`is_active`);