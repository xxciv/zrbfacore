-- Hellfire Ramparts (map 543): first pass, 2026-11-30.
--
-- 1. Fiendish Hound 352078 stood 1.9 yards from Omor the Unscarred as a static spawn (BFA only; Pandaria and
--    AzerothCore have none). Omor summons his own hound during the fight (Summon Fiendish Hound 30707), so the
--    static one only added a second, permanent hound to the boss pull. Removed.
-- 2. Reinforced Fel Iron Chest: the normal chest (185168, guid 40114) and the heroic chest (185169, guid 26314)
--    were both spawned on normal and heroic, stacked on the same spot. The instance script keeps only one chest
--    and unlocks it once Vazruden and Nazan are dead, so on normal it could unlock the heroic chest, or leave a
--    second chest on top that never opens. Normal chest now normal only, heroic chest heroic only.
-- 3. Six "Liquid Fire" traps (180125, 181890 x4, 182533) lay around Vazruden's landing spot all the time. They
--    are left-overs of Nazan's fire bombs caught in a sniff (Nazan spawns his own Liquid Fire during the fight);
--    Pandaria and AzerothCore have none. Removed.
-- 4. Bonechewer Beastmaster 17455 yells "Hold them back while I release the warhounds!" and 20 seconds later
--    "My pets are hungry...", but his summon rows used SAI action 32 (reset gameobject in this core), so no
--    hounds ever came. Now two Shattered Hand Warhounds 17280 run in from AzerothCore's kennel spots and attack
--    whoever he is fighting (Pandaria sends four, AzerothCore three; two keeps it solo friendly). They despawn a
--    minute after the fight.
-- Backups zr_backup_hr_creature, zr_backup_hr_gameobject, zr_backup_hr_smart_scripts.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_backup_hr_creature`; REPLACE INTO `gameobject` SELECT * FROM `zr_backup_hr_gameobject`; DELETE FROM `smart_scripts` WHERE `entryorguid` = 17455 AND `source_type` = 0; INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_hr_smart_scripts`;

CREATE TABLE IF NOT EXISTS `zr_backup_hr_creature` LIKE `creature`;
INSERT IGNORE INTO `zr_backup_hr_creature` SELECT * FROM `creature` WHERE `map` = 543 AND `guid` = 352078;
CREATE TABLE IF NOT EXISTS `zr_backup_hr_gameobject` LIKE `gameobject`;
INSERT IGNORE INTO `zr_backup_hr_gameobject` SELECT * FROM `gameobject` WHERE `map` = 543 AND `guid` IN (40114,26314,191714,192276,192277,192278,192279,192350);
CREATE TABLE IF NOT EXISTS `zr_backup_hr_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_hr_smart_scripts` SELECT * FROM `smart_scripts` WHERE `entryorguid` = 17455 AND `source_type` = 0;

-- 1. Omor's static hound
DELETE FROM `creature_addon` WHERE `guid` = 352078;
DELETE FROM `creature` WHERE `map` = 543 AND `guid` = 352078 AND `id` = 17540;

-- 2. One chest per difficulty
UPDATE `gameobject` SET `spawnDifficulties` = '1' WHERE `guid` = 40114 AND `id` = 185168;
UPDATE `gameobject` SET `spawnDifficulties` = '2' WHERE `guid` = 26314 AND `id` = 185169;

-- 3. Liquid Fire left-overs
DELETE FROM `gameobject_addon` WHERE `guid` IN (191714,192276,192277,192278,192279,192350);
DELETE FROM `gameobject` WHERE `map` = 543 AND `guid` IN (191714,192276,192277,192278,192279,192350) AND `id` IN (180125,181890,182533);

-- 4. Beastmaster's warhounds: rows 3 and 4 summon, rows 5 and 6 (two more no-op summons) go
DELETE FROM `smart_scripts` WHERE `entryorguid` = 17455 AND `source_type` = 0 AND `id` IN (5,6);
UPDATE `smart_scripts` SET `action_type` = 12, `action_param1` = 17280, `action_param2` = 4, `action_param3` = 60000, `action_param4` = 1,
    `target_type` = 8, `target_x` = -1256.94, `target_y` = 1483.12, `target_z` = 68.5702, `target_o` = 2.57843,
    `comment` = 'Bonechewer Beastmaster - In Combat - Summon Shattered Hand Warhound (attacks his target)'
    WHERE `entryorguid` = 17455 AND `source_type` = 0 AND `id` = 3;
UPDATE `smart_scripts` SET `link` = 0, `action_type` = 12, `action_param1` = 17280, `action_param2` = 4, `action_param3` = 60000, `action_param4` = 1,
    `target_type` = 8, `target_x` = -1256.01, `target_y` = 1477.52, `target_z` = 68.561, `target_o` = 2.30607,
    `comment` = 'Bonechewer Beastmaster - In Combat - Summon Shattered Hand Warhound (attacks his target)'
    WHERE `entryorguid` = 17455 AND `source_type` = 0 AND `id` = 4;

-- Check: expect Omor hound 0, chests 1 and 2, liquid fire 0, hound summons 2
SELECT CONCAT('Omor hound ', (SELECT COUNT(*) FROM `creature` WHERE `guid` = 352078),
    ', chests ', (SELECT GROUP_CONCAT(`spawnDifficulties` ORDER BY `id` SEPARATOR ' and ') FROM `gameobject` WHERE `guid` IN (40114,26314)),
    ', liquid fire ', (SELECT COUNT(*) FROM `gameobject` WHERE `map` = 543 AND `id` IN (180125,181890,182533)),
    ', hound summons ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 17455 AND `source_type` = 0 AND `action_type` = 12 AND `action_param1` = 17280)) AS `check`;
