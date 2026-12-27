-- The Black Morass / Opening of the Dark Portal (map 269): first pass, 2026-12-16.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the dump added AzerothCore's 55 Darkwater
-- Crocolisks (17952) on top of Pandaria's and TDB's 56 (20075), and four rift mobs as static spawns. The scenario
-- counts Chrono Lord Deja and Temporus by scenario events nothing sent: that is the core patch
-- black-morass-scenario.patch. No boss or wave ability ends combat on a lone player. Changed here:
--
-- 1. The second crocolisk set (17952, 55) is parked; the swamp has TDB's and Pandaria's 56 again.
-- 2. Two Infinite Assassins, a Rift Lord and a Rift Keeper stood as static spawns by the rift spots and in the
--    swamp (TDB, AzerothCore and Pandaria have none; the rifts summon them during the event). Parked.
-- 3. Wave scripts:
--    - Infinite Chronomancer had no spells at all (the dump kept only its Corrupt Medivh and phase rows; TDB's
--      script picks a random phase none of its spell rows use). It gets the Frostbolt caster script TDB gives the
--      Infinite Vanquisher: Frostbolt at range, Frost Nova, walk in when out of mana, TDB's spells for each mode.
--    - Infinite Vanquisher had TDB 7.3.5 and dump rows mixed (two script sets at once). TDB 8.3.7's script, with
--      its out-of-mana return limited to the out-of-mana phase (TDB's caster template bug, see Steamvault).
--    - Infinite Assassin Backstab, Infinite Executioner Strike and Overpower, Rift Keeper Shadow Bolt Volley: the
--      normal spell had no difficulty flag next to the heroic copy, so heroic cast both. Normal-only now.
-- 4. Quests:
--    - WANTED: Aeonus's Hourglass 11382 (heroic daily): the hourglass only dropped from TDB's heroic Aeonus
--      template and an unused heroic loot table. Now 100% from Aeonus while on the quest.
--    - The Black Morass 10296 is the breadcrumb to Sa'at; Sa'at offered it too (an instant turn-in). Removed, as TDB.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_bm_creatures`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17835, 17892, 18994, 18995, 21104);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_bm_smart_scripts`;
--       DELETE FROM `creature_loot_template` WHERE `Entry` = 17881 AND `Item` = 33858;
--       INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`) VALUES (20201, 10296);

-- 1 + 2. Second crocolisk set, static rift mobs
CREATE TABLE IF NOT EXISTS `zr_parked_bm_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_bm_creatures` SELECT * FROM `creature` WHERE `map` = 269 AND (`id` = 17952 OR `guid` IN (351933, 351935, 351936, 351937));
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_bm_creatures`);
DELETE FROM `creature` WHERE `map` = 269 AND (`id` = 17952 OR `guid` IN (351933, 351935, 351936, 351937));

-- 3. Wave scripts
CREATE TABLE IF NOT EXISTS `zr_backup_bm_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_bm_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (17835, 17892, 18994, 18995, 21104)
    AND (SELECT COUNT(*) FROM `zr_backup_bm_smart_scripts`) = 0;
UPDATE `smart_scripts` SET `event_flags` = `event_flags` | 2 WHERE `source_type` = 0 AND `event_flags` & 6 = 0 AND (
       (`entryorguid` = 17835 AND `id` = 4 AND `action_param1` = 7159)
    OR (`entryorguid` = 18994 AND `id` = 4 AND `action_param1` = 15580)
    OR (`entryorguid` = 18994 AND `id` = 6 AND `action_param1` = 17198)
    OR (`entryorguid` = 21104 AND `id` = 2 AND `action_param1` = 36275));
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17892, 18995);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17892,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Out of Combat - Disable Combat Movement'),
(17892,0,1,0,1,0,100,7,1000,1000,0,0,0,'',11,31326,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Out of Combat - Cast \'Corrupt Medivh\''),
(17892,0,2,3,4,0,100,3,0,0,0,0,0,'',11,15497,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Chronomancer - On Aggro - Cast \'Frostbolt\' (Normal)'),
(17892,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - On Aggro - Increment Phase By 1 (Normal)'),
(17892,0,4,0,9,1,100,2,0,40,2900,5400,0,'',11,15497,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Chronomancer - Within 0-40 Range - Cast \'Frostbolt\' (Phase 1) (Normal)'),
(17892,0,5,6,4,0,100,5,0,0,0,0,0,'',11,12675,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Chronomancer - On Aggro - Cast \'Frostbolt\' (Heroic)'),
(17892,0,6,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - On Aggro - Increment Phase By 1 (Heroic)'),
(17892,0,7,0,9,1,100,4,0,40,2900,5400,0,'',11,12675,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Chronomancer - Within 0-40 Range - Cast \'Frostbolt\' (Phase 1) (Heroic)'),
(17892,0,8,9,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Between 0-15% Mana - Enable Combat Movement (Phase 1)'),
(17892,0,9,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Between 0-15% Mana - Increment Phase By 1 (Phase 1)'),
(17892,0,10,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Within 35-80 Range - Enable Combat Movement (Phase 1)'),
(17892,0,11,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Within 5-15 Range - Disable Combat Movement (Phase 1)'),
(17892,0,12,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Within 0-5 Range - Enable Combat Movement (Phase 1)'),
(17892,0,13,0,3,2,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - Between 30-100% Mana - Decrement Phase By 1 (Phase 2)'),
(17892,0,14,0,0,0,100,2,3700,12900,33800,39800,0,'',11,15063,1,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - In Combat - Cast \'Frost Nova\' (Normal)'),
(17892,0,15,0,0,0,100,4,3600,8300,22200,25700,0,'',11,15531,1,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - In Combat - Cast \'Frost Nova\' (Heroic)'),
(17892,0,16,0,0,0,100,7,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - In Combat - Say Line 0'),
(17892,0,17,0,4,0,100,519,0,0,0,0,0,'',28,31326,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - On Aggro - Remove Aura \'Corrupt Medivh\''),
(17892,0,18,0,7,0,100,7,0,0,0,0,0,'',11,31326,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Chronomancer - On Evade - Cast \'Corrupt Medivh\'');
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18995,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Out of Combat - Disable Combat Movement (No Repeat)'),
(18995,0,1,0,1,0,100,7,1000,1000,0,0,0,'',11,31326,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Out of Combat - Cast \'Corrupt Medivh\' (No Repeat)'),
(18995,0,2,3,4,0,100,3,0,0,0,0,0,'',11,12739,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18995,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18995,0,4,0,9,1,100,2,0,40,3500,4700,0,'',11,12739,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18995,0,5,6,4,0,100,5,0,0,0,0,0,'',11,15472,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18995,0,6,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18995,0,7,0,9,1,100,4,0,40,3500,4700,0,'',11,15472,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18995,0,8,9,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,9,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,10,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,11,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,12,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,13,0,0,0,100,2,7500,9000,2400,5500,0,'',11,15241,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - In Combat - Cast \'Scorch\' (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,14,0,0,0,100,4,7500,9000,2400,5500,0,'',11,36807,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - In Combat - Cast \'Scorch\' (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,15,0,0,0,100,2,5900,6000,5900,6000,0,'',11,13341,1,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,16,0,0,0,100,4,5900,6000,5900,6000,0,'',11,38526,1,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Vanquisher - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,17,0,3,2,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18995,0,18,0,7,0,100,7,0,0,0,0,0,'',11,31326,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Vanquisher - On Evade - Cast \'Corrupt Medivh\' (Phase 1) (No Repeat) (Dungeon)');


-- 4. Quests
DELETE FROM `creature_loot_template` WHERE `Entry` = 17881 AND `Item` = 33858;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(17881, 33858, 0, 100, 1, 1, 0, 1, 1, 'Aeonus''s Hourglass (quest 11382)');
DELETE FROM `creature_queststarter` WHERE `id` = 20201 AND `quest` = 10296;

-- Check: expect crocolisks 56, static rift mobs 0, normal-only rows 4, Chronomancer rows 19, Vanquisher rows 19, every-phase mana returns 0, hourglass 1, Sa'at offers breadcrumb 0
SELECT CONCAT('crocolisks ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 269 AND `id` IN (17952, 20075)),
    ', static rift mobs ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 269 AND `id` IN (17835, 17839, 21104, 21140, 21148)),
    ', normal-only rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `event_flags` & 2 AND ((`entryorguid` = 17835 AND `id` = 4) OR (`entryorguid` = 18994 AND `id` IN (4, 6)) OR (`entryorguid` = 21104 AND `id` = 2))),
    ', Chronomancer rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 17892),
    ', Vanquisher rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18995),
    ', every-phase mana returns ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17892, 18995) AND `event_type` = 3 AND `action_type` = 23 AND `action_param2` > 0 AND `event_phase_mask` = 0),
    ', hourglass ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Entry` = 17881 AND `Item` = 33858 AND `QuestRequired` = 1),
    ', Sa''at offers breadcrumb ', (SELECT COUNT(*) FROM `creature_queststarter` WHERE `id` = 20201 AND `quest` = 10296)) AS `check`;
