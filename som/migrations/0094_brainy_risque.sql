CREATE INDEX IF NOT EXISTS `ix_lines_batch_po` ON `raw_po_lines` (`batch_id`,`po`);--> statement-breakpoint
CREATE INDEX IF NOT EXISTS `ix_convert_file_hash` ON `convert_jobs` (`file_hash`);--> statement-breakpoint
CREATE INDEX IF NOT EXISTS `ix_convert_r2_key` ON `convert_jobs` (`r2_key`);--> statement-breakpoint
DROP INDEX IF EXISTS `ix_lines_batch`;--> statement-breakpoint
DROP INDEX IF EXISTS `ix_results_batch`;--> statement-breakpoint
DROP INDEX IF EXISTS `ix_po_cancel_reason_month`;--> statement-breakpoint
DROP INDEX IF EXISTS `ix_po_confirm_period`;
