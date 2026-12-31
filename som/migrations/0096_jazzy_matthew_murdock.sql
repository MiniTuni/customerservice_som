CREATE TABLE `data_version` (
	`k` text PRIMARY KEY NOT NULL,
	`v` integer DEFAULT 0 NOT NULL
);
--> statement-breakpoint
INSERT OR IGNORE INTO `data_version` (`k`, `v`) VALUES ('convert', abs(random() % 1000000000));
--> statement-breakpoint
CREATE TRIGGER `trg_dv_convert_ins` AFTER INSERT ON `convert_jobs` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('convert', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_convert_upd` AFTER UPDATE ON `convert_jobs` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('convert', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_convert_del` AFTER DELETE ON `convert_jobs` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('convert', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_filing_ins` AFTER INSERT ON `drive_filings` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('convert', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_filing_upd` AFTER UPDATE ON `drive_filings` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('convert', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
--> statement-breakpoint
CREATE TRIGGER `trg_dv_filing_del` AFTER DELETE ON `drive_filings` BEGIN
  INSERT INTO `data_version` (`k`, `v`) VALUES ('convert', 1) ON CONFLICT(`k`) DO UPDATE SET `v` = `v` + 1;
END;
