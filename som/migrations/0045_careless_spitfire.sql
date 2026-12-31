ALTER TABLE `po_cancel_reason` ADD `updated_at` text;--> statement-breakpoint
ALTER TABLE `raw_po_batches` ADD `lock_kind` text;--> statement-breakpoint
ALTER TABLE `raw_po_batches` ADD `lock_at` text;--> statement-breakpoint
--> Dọn TRƯỚC khi tạo index: nếu DB đã có dòng map trùng (sinh ra do 2 lượt "Đối chiếu lại" chạy chồng nhau
--> trước bản vá này) thì CREATE UNIQUE INDEX sẽ vỡ. Giữ bản GHI SAU (id lớn nhất) — bản của lượt map hoàn
--> tất cuối cùng. Đo trên prod 27/07: 0 dòng trùng ⇒ câu này không xoá gì.
DELETE FROM `mapped_results` WHERE `id` NOT IN (
  SELECT MAX(`id`) FROM `mapped_results` GROUP BY `batch_id`, `line_id`
);--> statement-breakpoint
CREATE UNIQUE INDEX `ux_mapped_batch_line` ON `mapped_results` (`batch_id`,`line_id`);