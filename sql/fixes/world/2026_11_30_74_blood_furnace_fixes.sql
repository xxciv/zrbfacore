-- The Blood Furnace (map 542): first pass, 2026-11-30.
--
-- 1. A Seductress (345980) and a Felhound Manastalker (350229) stood as static spawns in two Shadowmoon Summoner
--    packs (BFA only; Pandaria and AzerothCore have none). Shadowmoon Summoners summon both themselves (Summon
--    Seductress 30853, Summon Felhound Manastalker 30851), so these were extra pets on top. Removed.
-- 2. Shadowmoon Summoner 17395 had its script twice: rows 20-23 repeat rows 2-5 (Flamestrike normal and heroic,
--    Summon Seductress, Summon Felhound Manastalker), so on normal each Summoner cast two Flamestrikes and summoned
--    every pet twice. The copies are removed.
-- 3. Two doors the instance script expects were missing (Pandaria and AzerothCore have both): the Broggok door
--    between the prison cells and Broggok (181819, opens after the fourth cell, like AzerothCore) and Keli'dan's
--    exit door (181823, opens when Keli'dan dies). Added at Pandaria's guids and spots.
-- 4. The entrance has Gunny (54629, Alliance, quests for Honor Hold) and Caza'rez (54636, Horde) with a Thrallmar
--    Scryer (54637): opposite factions side by side, hostile to each other and to the other faction's players.
--    All three are now immune to players and NPCs (they still give quests and talk), so nobody fights at the door.
-- Backups zr_backup_bf_creature, zr_backup_bf_smart_scripts, zr_backup_bf_creature_template.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_backup_bf_creature`; REPLACE INTO `smart_scripts` SELECT * FROM `zr_backup_bf_smart_scripts`; REPLACE INTO `creature_template` SELECT * FROM `zr_backup_bf_creature_template`; DELETE FROM `gameobject` WHERE `guid` IN (66584,21701);

CREATE TABLE IF NOT EXISTS `zr_backup_bf_creature` LIKE `creature`;
INSERT IGNORE INTO `zr_backup_bf_creature` SELECT * FROM `creature` WHERE `map` = 542 AND `guid` IN (345980,350229);
CREATE TABLE IF NOT EXISTS `zr_backup_bf_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_bf_smart_scripts` SELECT * FROM `smart_scripts` WHERE `entryorguid` = 17395 AND `source_type` = 0 AND `id` IN (20,21,22,23);
CREATE TABLE IF NOT EXISTS `zr_backup_bf_creature_template` LIKE `creature_template`;
INSERT IGNORE INTO `zr_backup_bf_creature_template` SELECT * FROM `creature_template` WHERE `entry` IN (54629,54636,54637);

-- 1. Static pets
DELETE FROM `creature_addon` WHERE `guid` IN (345980,350229);
DELETE FROM `creature` WHERE `map` = 542 AND `guid` = 345980 AND `id` = 17399;
DELETE FROM `creature` WHERE `map` = 542 AND `guid` = 350229 AND `id` = 17401;

-- 2. Summoner script copies
DELETE FROM `smart_scripts` WHERE `entryorguid` = 17395 AND `source_type` = 0 AND `id` IN (20,21,22,23);

-- 3. Doors (state 1 = closed; the instance script opens them)
DELETE FROM `gameobject` WHERE `guid` IN (66584,21701);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`isActive`,`ScriptName`,`VerifiedBuild`) VALUES
(66584,181819,542,3713,3713,'1,2',0,0,0,-1,456.291,34.1513,23.8317,0,0,0,0,1,180,100,1,0,'',0),
(21701,181823,542,3713,3713,'1,2',0,0,0,-1,260.408,-125.812,-10.3249,3.14159,0,0,1,0,180,100,1,0,'',0);

-- 4. Entrance quest givers out of each other's way (256 immune to players, 512 immune to NPCs)
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 768 WHERE `entry` IN (54629,54636,54637);

-- Check: expect static pets 0, Summoner rows 20, doors 2, entrance NPCs immune 3
SELECT CONCAT('Static pets ', (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (345980,350229)),
    ', Summoner rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 17395 AND `source_type` = 0),
    ', doors ', (SELECT COUNT(*) FROM `gameobject` WHERE `map` = 542 AND `id` IN (181819,181823)),
    ', entrance NPCs immune ', (SELECT COUNT(*) FROM `creature_template` WHERE `entry` IN (54629,54636,54637) AND `unit_flags` & 768 = 768)) AS `check`;
