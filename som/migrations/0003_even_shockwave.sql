ALTER TABLE `mapped_results` ADD `product_name` text;--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `category` text;--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `brand` text;--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `type_brand` text;--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `per_case` text;--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `final_price_dms` real;--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `gap_price` real;--> statement-breakpoint
ALTER TABLE `mapped_results` ADD `confirm_price` text;--> statement-breakpoint
ALTER TABLE `raw_po_lines` ADD `end_date` text;--> statement-breakpoint
ALTER TABLE `raw_po_lines` ADD `end_date_iso` text;--> statement-breakpoint
ALTER TABLE `raw_po_lines` ADD `product_name` text;--> statement-breakpoint
ALTER TABLE `raw_po_lines` ADD `price_po` real;