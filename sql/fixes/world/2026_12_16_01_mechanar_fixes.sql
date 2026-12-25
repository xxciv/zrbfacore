-- The Mechanar (map 554): first pass, 2026-12-16.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's (the packs
-- on the bridge to Pathaleon stand in for the old bridge waves, which this core doesn't script); the scenario only
-- counts boss kills (all wired). Pathaleon's Domination charmed a lone player and reset him: that is the core patch
-- mechanar-pathaleon.patch. Changed here:
--
-- 1. Four Raging Flames stood around Nethermancer Sepethrea and four Nether Wraiths around Pathaleon as static
--    spawns. Both bosses summon these themselves in the fight. Parked (AzerothCore and TDB have none).
-- 2. Two Caches of the Legion stood on the same spot in both difficulties: the normal one and a locked heroic copy
--    nothing unlocks. The locked copy is parked; the open one serves both difficulties (TDB spawns only that one).
-- 3. Trash scripts: the dump's older scripts cast the normal spell with no difficulty flag next to a heroic-only
--    copy, so heroic cast both. TDB 8.3.7's scripts replace them for the 12 entries TDB scripts.
-- 4. Quests:
--    - Lost Treasure 29659: the artifact in the Cache of the Legion dropped 23%. Now 100% while on the quest.
--    - WANTED: Pathaleon's Projector 11386 (heroic daily): the projector only dropped from TDB's heroic Pathaleon
--      template, which this core never uses. Now 100% from Pathaleon while on the quest.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_mech_creatures`;
--       REPLACE INTO `gameobject` SELECT * FROM `zr_parked_mech_gameobjects`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (19166,19167,19168,19231,19510,19712,19713,19716,19735,20059,20988,20990);
--       INSERT IGNORE INTO `smart_scripts` SELECT * FROM `zr_backup_mech_smart_scripts`;
--       UPDATE `gameobject_loot_template` SET `Chance` = 23.306, `QuestRequired` = 0 WHERE `Entry` = 184465 AND `Item` = 72663;
--       DELETE FROM `creature_loot_template` WHERE `Entry` = 19220 AND `Item` = 33860;

-- 1. Static copies of boss summons
CREATE TABLE IF NOT EXISTS `zr_parked_mech_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_mech_creatures` SELECT * FROM `creature` WHERE `map` = 554 AND `id` IN (20481, 21062);
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_mech_creatures`);
DELETE FROM `creature` WHERE `map` = 554 AND `id` IN (20481, 21062);

-- 2. Locked heroic Cache of the Legion
CREATE TABLE IF NOT EXISTS `zr_parked_mech_gameobjects` LIKE `gameobject`;
INSERT IGNORE INTO `zr_parked_mech_gameobjects` SELECT * FROM `gameobject` WHERE `map` = 554 AND `id` = 184849;
DELETE FROM `gameobject_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_mech_gameobjects`);
DELETE FROM `gameobject` WHERE `map` = 554 AND `id` = 184849;

-- 3. Trash scripts
CREATE TABLE IF NOT EXISTS `zr_backup_mech_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_mech_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (19166,19167,19168,19231,19510,19712,19713,19716,19735,20059,20988,20990)
    AND (SELECT COUNT(*) FROM `zr_backup_mech_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (19166,19167,19168,19231,19510,19712,19713,19716,19735,20059,20988,20990);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19166,0,0,0,0,0,100,6,2000,2000,9000,11000,0,'',11,35012,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tempest-Forge Patroller - In Combat - Cast \'Charged Arcane Missile\' (Phase 1) (No Repeat)'),
(19166,0,1,0,0,0,100,6,8000,8000,14000,16000,0,'',11,35011,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tempest-Forge Patroller - In Combat - Cast \'Knockdown\' (Phase 1) (No Repeat)'),
(19167,0,0,0,0,0,100,6,6000,6000,12000,14000,0,'',11,13736,1,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodwarder Slayer - In Combat - Cast \'Whirlwind\' (Phase 1) (No Repeat)'),
(19167,0,1,0,0,0,100,6,10000,10000,15000,17000,0,'',11,15708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Slayer - In Combat - Cast \'Mortal Strike\' (Phase 1) (No Repeat)'),
(19167,0,2,0,0,0,100,6,3000,3000,18000,20000,0,'',11,35189,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Slayer - In Combat - Cast \'Solar Strike\' (Phase 1) (No Repeat)'),
(19168,0,0,0,0,0,100,2,6000,6000,6000,8000,0,'',11,17195,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Astromage - In Combat - Cast \'Scorch\' (Phase 1) (No Repeat)'),
(19168,0,1,0,0,0,100,4,6000,6000,6000,8000,0,'',11,36807,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Astromage - In Combat - Cast \'Scorch\' (Phase 1) (No Repeat)'),
(19168,0,2,0,0,0,100,2,3000,3000,10000,12000,0,'',11,35267,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Astromage - In Combat - Cast \'Solarburn\' (Phase 1) (No Repeat)'),
(19168,0,3,0,0,0,100,4,3000,3000,10000,12000,0,'',11,38930,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Astromage - In Combat - Cast \'Solarburn\' (Phase 1) (No Repeat)'),
(19168,0,4,0,0,0,100,2,1000,1000,120000,120000,0,'',11,35265,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Astromage - In Combat - Cast \'Fire Shield\' (Phase 1) (No Repeat)'),
(19168,0,5,0,0,0,100,4,1000,1000,120000,120000,0,'',11,38933,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Astromage - In Combat - Cast \'Fire Shield\' (Phase 1) (No Repeat)'),
(19231,0,0,0,0,0,100,6,6000,6000,10000,12000,0,'',11,35055,0,0,0,0,0,2,0,0,0,0,0,0,0,'Mechanar Crusher - In Combat - Cast \'The Claw\' (No Repeat)'),
(19510,0,0,0,0,0,100,6,6000,6000,8000,9000,0,'',11,35178,0,0,0,0,0,5,0,0,0,0,0,0,0,'Bloodwarder Centurion - In Combat - Cast \'Shield Bash\' (No Repeat) (Dungeon)'),
(19712,0,0,0,0,0,100,6,10000,10000,20000,22000,0,'',11,35049,0,0,0,0,0,5,0,0,0,0,0,0,0,'Mechanar Driller - In Combat - Cast \'Pound\' (No Repeat)'),
(19712,0,1,0,0,0,100,6,8000,8000,6000,8000,0,'',11,35047,0,0,0,0,0,2,0,0,0,0,0,0,0,'Mechanar Driller - In Combat - Cast \'Drill Armor\' (No Repeat)'),
(19712,0,2,0,0,0,100,6,6000,6000,15000,17000,0,'',11,30981,0,0,0,0,0,2,0,0,0,0,0,0,0,'Mechanar Driller - In Combat - Cast \'Crippling Poison\' (No Repeat)'),
(19713,0,0,0,0,0,100,6,6000,6000,18000,20000,0,'',11,35049,0,0,0,0,0,5,0,0,0,0,0,0,0,'Mechanar Wrecker - In Combat - Cast \'Pound\' (No Repeat)'),
(19716,0,0,0,0,0,100,2,1000,1000,8000,10000,0,'',11,35057,0,0,0,0,0,2,0,0,0,0,0,0,0,'Mechanar Tinkerer - In Combat - Cast \'Netherbomb\' (No Repeat)'),
(19716,0,1,0,0,0,100,4,1000,1000,8000,10000,0,'',11,38925,0,0,0,0,0,2,0,0,0,0,0,0,0,'Mechanar Tinkerer - In Combat - Cast \'Netherbomb\' (No Repeat)'),
(19716,0,2,0,2,0,100,7,0,20,0,0,0,'',11,35062,0,0,0,0,0,5,0,0,0,0,0,0,0,'Mechanar Tinkerer - Between 0-20% Health - Cast \'Maniacal Charge\' (No Repeat)'),
(19716,0,3,0,2,0,100,7,0,29,0,0,0,'',11,35058,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mechanar Tinkerer - Between 0-29% Health - Cast \'Nether Explosion\' (No Repeat)'),
(19735,0,0,0,0,0,100,6,10000,10000,17000,17000,0,'',11,36582,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tempest-Forge Destroyer - In Combat - Cast \'Charged Fist\' (Phase 4) (No Repeat)'),
(19735,0,1,0,0,0,100,6,8000,8000,10000,10000,0,'',11,35783,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tempest-Forge Destroyer - In Combat - Cast \'Knockdown\' (Phase 4) (No Repeat)'),
(20059,0,0,0,0,0,100,2,6000,6000,11000,13000,0,'',11,35261,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Netherbinder - In Combat - Cast \'Arcane Nova\' (Phase 1) (No Repeat)'),
(20059,0,1,0,0,0,100,4,6000,6000,11000,13000,0,'',11,38936,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Netherbinder - In Combat - Cast \'Arcane Nova\' (Phase 1) (No Repeat)'),
(20059,0,2,0,0,0,100,6,6000,6000,12000,17000,0,'',11,17201,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Netherbinder - In Combat - Cast \'Dispel Magic\' (Phase 1) (No Repeat)'),
(20988,0,0,0,0,0,100,6,1000,1000,10000,12000,0,'',11,36341,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Engineer - In Combat - Cast \'Super Shrink Ray\' (No Repeat) (Dungeon)'),
(20988,0,1,0,0,0,100,6,5000,5000,14000,16000,0,'',11,36346,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Engineer - In Combat - Cast \'Growth Ray\' (No Repeat) (Dungeon)'),
(20988,0,2,0,0,0,100,2,3000,3000,8000,10000,0,'',11,36345,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Engineer - In Combat - Cast \'Death Ray\' (No Repeat) (Dungeon)'),
(20988,0,3,0,0,0,100,4,3000,3000,8000,10000,0,'',11,39196,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Engineer - In Combat - Cast \'Death Ray\' (No Repeat) (Dungeon)'),
(20990,0,0,0,0,0,100,6,1000,1000,5000,6000,0,'',11,36333,0,0,0,0,0,6,0,0,0,0,0,0,0,'Bloodwarder Physician - In Combat - Cast \'Anesthetic\' (No Repeat) (Dungeon)'),
(20990,0,1,0,0,0,100,2,4000,4000,9000,10000,0,'',11,36340,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Physician - In Combat - Cast \'Holy Shock\' (No Repeat) (Dungeon)'),
(20990,0,2,0,0,0,100,4,4000,4000,9000,10000,0,'',11,38921,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Physician - In Combat - Cast \'Holy Shock\' (No Repeat) (Dungeon)'),
(20990,0,3,0,2,0,100,2,0,50,10000,10000,0,'',11,36348,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodwarder Physician - Between 0-50% Health - Cast \'Bandage\' (No Repeat) (Dungeon)'),
(20990,0,4,0,2,0,100,4,0,50,10000,10000,0,'',11,38919,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodwarder Physician - Between 0-50% Health - Cast \'Bandage\' (No Repeat) (Dungeon)');

-- 4. Quest drops
UPDATE `gameobject_loot_template` SET `Chance` = 100, `QuestRequired` = 1 WHERE `Entry` = 184465 AND `Item` = 72663;
DELETE FROM `creature_loot_template` WHERE `Entry` = 19220 AND `Item` = 33860;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(19220, 33860, 0, 100, 1, 1, 0, 1, 1, 'Pathaleon''s Projector (quest 11386)');

-- Check: expect parked 8 + 1, static summons 0, caches 1, script rows 35, quest drops 2
SELECT CONCAT('parked ', (SELECT COUNT(*) FROM `zr_parked_mech_creatures`), ' + ', (SELECT COUNT(*) FROM `zr_parked_mech_gameobjects`),
    ', static summons ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 554 AND `id` IN (20481, 21062)),
    ', caches ', (SELECT COUNT(*) FROM `gameobject` WHERE `map` = 554 AND `id` IN (184465, 184849)),
    ', script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (19166,19167,19168,19231,19510,19712,19713,19716,19735,20059,20988,20990)),
    ', quest drops ', (SELECT COUNT(*) FROM `gameobject_loot_template` WHERE `Entry` = 184465 AND `Item` = 72663 AND `Chance` = 100 AND `QuestRequired` = 1)
        + (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Entry` = 19220 AND `Item` = 33860 AND `QuestRequired` = 1)) AS `check`;
