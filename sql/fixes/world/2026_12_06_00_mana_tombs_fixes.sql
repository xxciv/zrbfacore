-- Mana-Tombs (map 557): first pass, 2026-12-06.
--
-- Found (survey against Pandaria 5.4.8 and AzerothCore): the creature spawns are Pandaria's plus critters and a few
-- extras; the scenario (Pandemonius, Tavarok, Nexus-Prince Shaffar) and the kill quest are fine. Changed here:
--
-- 1. Nexus-Prince Shaffar summons his three Ethereal Beacons himself whenever he resets (and one more every 10 s
--    in the fight; each beacon becomes an Ethereal Apprentice after 20 s). Three static beacons (18431, guids
--    59053, 62756, 65565) stood beside those, and three static Ethereal Apprentices (18430, guids 351720-351722,
--    Pandaria and AzerothCore have none) next to him, so the pull started with twice the beacons plus three
--    apprentices. All six parked in zr_parked_mt_creatures. No quest ties.
-- 2. Intriguing Specimens (29574): Pandemonius's 72126 and Tavarok's 72127 were only on the unused "(1)" loot
--    tables 418341 / 418343, so they never dropped. Added to the bosses' own tables (100%, quest only).
-- 3. Mining: the two node spots each held Adamantite, Khorium and Rich Adamantite stacked. The pools exist
--    (2319, 2320) but had no members; Pandaria's members restored (80/10/10, one node per spot).
-- 4. Ethereal Transporter Control Panel (183877, guid 55182) stood up in Shaffar's corridor, far from the Consortium
--    Transporter it belongs to; moved to Pandaria's and AzerothCore's spot beside the transporter.
-- 5. Script slips: Ethereal Sorcerer 18313 cast Slow from two rows (id 5 removed); Ethereal Scavenger 18309 cast
--    Shield Bash on a timer as well as on your spellcasts (timer row id 2 removed); Ethereal Crypt Raider 18311
--    said its enrage line twice (id 5 removed); Nexus Terror 19307's Curse of Impotence row cast Shadows Embrace
--    (34922 -> 34925, as Pandaria). Backup in zr_backup_mt_smart_scripts.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_mt_creatures`;
--       DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((18341, 72126), (18343, 72127));
--       DELETE FROM `pool_gameobject` WHERE `pool_entry` IN (2319, 2320);
--       UPDATE `gameobject` SET `position_x` = -99.3691, `position_y` = -50.3548, `position_z` = 16.7878, `orientation` = 4.77147,
--           `rotation2` = 0.685913, `rotation3` = -0.727684 WHERE `guid` = 55182;
--       REPLACE INTO `smart_scripts` SELECT * FROM `zr_backup_mt_smart_scripts`;

-- 1. Static beacons and apprentices by Shaffar
CREATE TABLE IF NOT EXISTS `zr_parked_mt_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_mt_creatures` SELECT * FROM `creature` WHERE `map` = 557 AND
    ((`id` = 18431 AND `guid` IN (59053, 62756, 65565)) OR (`id` = 18430 AND `guid` IN (351720, 351721, 351722)));
DELETE FROM `creature` WHERE `map` = 557 AND
    ((`id` = 18431 AND `guid` IN (59053, 62756, 65565)) OR (`id` = 18430 AND `guid` IN (351720, 351721, 351722)));

-- 2. Intriguing Specimens items on the bosses' loot
DELETE FROM `creature_loot_template` WHERE (`Entry` = 18341 AND `Item` = 72126) OR (`Entry` = 18343 AND `Item` = 72127);
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(18341,72126,0,100,1,1,0,1,1,'Pandemonius - Intriguing Specimens (29574)'),
(18343,72127,0,100,1,1,0,1,1,'Tavarok - Intriguing Specimens (29574)');

-- 3. Mining node pools
DELETE FROM `pool_gameobject` WHERE `guid` IN (40076, 40077, 75155, 75156, 76232, 76233);
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(40076, 2319, 80, 'Mana-Tombs - Adamantite Deposit'),
(75155, 2319, 10, 'Mana-Tombs - Khorium Vein'),
(76232, 2319, 10, 'Mana-Tombs - Rich Adamantite Deposit'),
(40077, 2320, 80, 'Mana-Tombs - Adamantite Deposit'),
(75156, 2320, 10, 'Mana-Tombs - Khorium Vein'),
(76233, 2320, 10, 'Mana-Tombs - Rich Adamantite Deposit');

-- 4. Transporter control panel beside the transporter
UPDATE `gameobject` SET `position_x` = -355.297, `position_y` = -64.4767, `position_z` = 0.437066, `orientation` = 3.85718,
    `rotation0` = 0, `rotation1` = 0, `rotation2` = -0.936673, `rotation3` = 0.350206, `spawntimesecs` = 300
WHERE `guid` = 55182 AND `id` = 183877;

-- 5. Script slips
CREATE TABLE IF NOT EXISTS `zr_backup_mt_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_mt_smart_scripts` SELECT * FROM `smart_scripts` WHERE `source_type` = 0 AND
    ((`entryorguid` = 18313 AND `id` = 5) OR (`entryorguid` = 18309 AND `id` = 2) OR (`entryorguid` = 18311 AND `id` = 5) OR (`entryorguid` = 19307 AND `id` = 3));
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `link` = 0 AND (
       (`entryorguid` = 18313 AND `id` = 5 AND `action_type` = 11 AND `action_param1` = 25603)
    OR (`entryorguid` = 18309 AND `id` = 2 AND `event_type` = 0 AND `action_param1` = 33871)
    OR (`entryorguid` = 18311 AND `id` = 5 AND `action_type` = 1));
UPDATE `smart_scripts` SET `action_param1` = 34925, `comment` = 'Nexus Terror - In Combat - Cast Curse of Impotence'
WHERE `entryorguid` = 19307 AND `source_type` = 0 AND `id` = 3 AND `action_param1` = 34922;

-- Check: expect beacons 0, apprentices 0, parked 6, specimen drops 2, pooled nodes 6, panel by transporter 1, script fixes 4
SELECT CONCAT('Beacons ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 557 AND `id` = 18431),
    ', apprentices ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 557 AND `id` = 18430),
    ', parked ', (SELECT COUNT(*) FROM `zr_parked_mt_creatures`),
    ', specimen drops ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE (`Entry` = 18341 AND `Item` = 72126) OR (`Entry` = 18343 AND `Item` = 72127)),
    ', pooled nodes ', (SELECT COUNT(*) FROM `pool_gameobject` WHERE `pool_entry` IN (2319, 2320)),
    ', panel by transporter ', (SELECT COUNT(*) FROM `gameobject` WHERE `guid` = 55182 AND `position_x` BETWEEN -356 AND -355),
    ', script fixes ', (SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18313 AND `action_param1` = 25603) = 1)
        + (SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18309 AND `action_param1` = 33871) = 1)
        + (SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18311 AND `action_type` = 1) = 1)
        + (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 19307 AND `action_param1` = 34925)) AS `check`;
