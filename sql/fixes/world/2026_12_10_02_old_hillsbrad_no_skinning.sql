-- Escape from Durnholde: the Tarren Mill Guardsman, Protector and Lookout (and their heroic copies)
-- were skinnable for Knothide Leather. TrinityCore 8.3.7 and AzerothCore have no skinning on them.
-- Four chose to remove it (2026-12-10). The skinning_loot_template rows are left in place, unused.
CREATE TABLE IF NOT EXISTS `zr_backup_ohb_skinloot` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `skinloot` INT UNSIGNED NOT NULL);
INSERT IGNORE INTO `zr_backup_ohb_skinloot` SELECT `entry`, `skinloot` FROM `creature_template` WHERE `entry` IN (18092, 18093, 18094, 20545, 20546, 20547);

UPDATE `creature_template` SET `skinloot` = 0 WHERE `entry` IN (18092, 18093, 18094, 20545, 20546, 20547);

SELECT CONCAT('Skinnable Tarren Mill humans left: ', COUNT(*)) AS `check` FROM `creature_template`
WHERE `entry` IN (18092, 18093, 18094, 20545, 20546, 20547) AND `skinloot` <> 0;
