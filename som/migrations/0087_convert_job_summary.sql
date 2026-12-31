ALTER TABLE `convert_jobs` ADD `row_count` integer;--> statement-breakpoint
ALTER TABLE `convert_jobs` ADD `po_list` text;--> statement-breakpoint
-- Điền tóm tắt cho mọi job đã có kết quả — CÙNG công thức `listJobs` dùng trước đây (convertRepo.ts).
UPDATE `convert_jobs` SET
  `row_count` = json_array_length(`result_rows`),
  `po_list` = (SELECT group_concat(DISTINCT nullif(trim(json_extract(e.value, '$.PO')), ''))
                 FROM json_each(`result_rows`) e)
WHERE `result_rows` IS NOT NULL AND json_valid(`result_rows`);
