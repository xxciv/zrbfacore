-- Stray "Fledgling Brave" guid scripts (world-wide) and Old Hillsbrad "OOC attack" guid scripts, 2026-12-09.
--
-- Found (Four, Escape from Durnholde): a Durnholde Cook and a Tracking Hound lay "dead" and burning in the keep,
-- with a tooltip but nothing to do with them. Their spawns carry guid scripts that cast Feign Death (228659) and
-- Flames (104724) on reset, commented "for Fledgling Brave". In the source database those guids were Fledgling
-- Braves (36942, Mulgore); here the guids belong to other creatures, so 36 unrelated spawns play dead on fire:
-- in Old Hillsbrad a Durnholde Sentry, Rifleman, Cook, Tracking Hound and two Pit Spectators; elsewhere Miner
-- Grumnal, Foreman Stonebrow, Tisa Martine, Daera Brightspear, Amberstill Mountaineers, Sergeant Flinthammer,
-- Argent Peacekeepers, Ruby Sanctum drakonids and more. Pandaria and TDB 8.3.7 have none of these rows (TDB
-- scripts the Fledgling Brave by entry). All 72 guid rows removed; the Vrykul Corpse entry row with the same
-- comment stays (a corpse should play dead).
-- Six more Old Hillsbrad spawns (Durnholde Sentries, Rifleman, Tracking Hound, Lordaeron Watchman, Forest Creeper)
-- had a guid script "OOC attack nearby enemies" (attack the closest enemy within 30 yards every 2-5 s out of
-- combat), also absent from Pandaria and TDB; removed.
--
-- Safe to run again.
-- Undo: INSERT IGNORE INTO `smart_scripts` SELECT * FROM `zr_backup_stray_guid_smart_scripts`;

CREATE TABLE IF NOT EXISTS `zr_backup_stray_guid_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_stray_guid_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` < 0
      AND (`comment` IN ('Feign Death for Fledgling Brave', 'Flames for Fledgling Brave')
        OR (`comment` = 'OOC attack nearby enemies' AND `entryorguid` IN (-93254, -93258, -93259, -93260, -93264, -93265)));
DELETE FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` < 0
      AND (`comment` IN ('Feign Death for Fledgling Brave', 'Flames for Fledgling Brave')
        OR (`comment` = 'OOC attack nearby enemies' AND `entryorguid` IN (-93254, -93258, -93259, -93260, -93264, -93265)));

-- Check: expect backed up 78, Fledgling Brave guid rows 0, Vrykul Corpse row 1, Hillsbrad guid scripts 0
SELECT CONCAT('Backed up ', (SELECT COUNT(*) FROM `zr_backup_stray_guid_smart_scripts`),
    ', Fledgling Brave guid rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` < 0 AND `comment` LIKE '%Fledgling Brave%'),
    ', Vrykul Corpse row ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 24467 AND `source_type` = 0),
    ', Hillsbrad guid scripts ', (SELECT COUNT(*) FROM `smart_scripts` s JOIN `creature` c ON c.`guid` = -s.`entryorguid` WHERE s.`source_type` = 0 AND c.`map` = 560)) AS `Check`;
