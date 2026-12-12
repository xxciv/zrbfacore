-- Auchenai Crypts (map 558): first pass, 2026-12-08.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's plus critters
-- and a set of extras; the scenario (Shirrak the Dead Watcher, Exarch Maladaar) is fine. Changed here:
--
-- 1. Auchenai Soulpriests (18493) call up the dead when you pull them: Unliving Soldiers, Sorcerers, Clerics and
--    Stalkers and Phantasmal Possessors (18498-18501, 18503). 30 of those summons stood in the halls as permanent
--    spawns, a yard or two from the Auchenai packs (none in Pandaria, AzerothCore or TDB). Parked.
--    The Soulpriest script itself ran two overlapping sets: every 25 s it cast four summons from each set, up to
--    eight adds per Soulpriest, plus doubled spells. Pandaria's script replaces it, except the summons: Pandaria casts
--    all five summons at once on the pull (5 adds per Soulpriest, 15 Soulpriests); here each Soulpriest calls one
--    of the five at random on the pull, as AzerothCore does (action lists 1849300-1849304).
-- 2. Exarch Maladaar summons the Avatar of the Martyred at 25% health, Stolen Souls during the fight and D'ore when
--    he dies. Static copies of all three stood in the room (Avatar 350829 and Stolen Soul 351718 beside him, D'ore
--    351719 up on the ledge). Parked; D'ore (Auchindoun... 10167 turn-in, What the Soul Sees 10168) still appears
--    beside Maladaar's body when he dies and stays 10 minutes, as in Pandaria.
-- 3. Phasing Sorcerer 18558 and Phasing Stalker 18559 ran doubled scripts (Fireball/Frostbolt/Blast Wave and
--    Shoot/Serpent Sting/Viper Sting twice); Pandaria's scripts replace them.
-- 4. Raging Spirits (29591) needs 5 Raging Skeletons (18521); the crypts held only 3 (Pandaria too). Two more at
--    TDB 8.3.7 spots in the same hall (735480001, 735480002).
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_acr_creatures`;
--       DELETE FROM `smart_scripts` WHERE (`source_type` = 0 AND `entryorguid` IN (18493, 18558, 18559)) OR (`source_type` = 9 AND `entryorguid` BETWEEN 1849300 AND 1849304);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_acr_smart_scripts`;
--       DELETE FROM `creature` WHERE `guid` IN (735480001, 735480002);

-- 1 + 2. Static summons
CREATE TABLE IF NOT EXISTS `zr_parked_acr_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_acr_creatures` SELECT * FROM `creature` WHERE `map` = 558 AND `id` IN (18498, 18499, 18500, 18501, 18503, 18478, 18441, 19412)
    AND `guid` IN (350794,350795,350796,350797,350798,350799,350801,350802,350803,350804,350805,350806,350807,350808,350809,350810,350811,350812,350813,350814,350815,350816,350817,350818,350819,350820,350821,350822,350824,350825,350829,351718,351719);
DELETE FROM `creature` WHERE `map` = 558 AND `id` IN (18498, 18499, 18500, 18501, 18503, 18478, 18441, 19412) AND `guid` IN (350794,350795,350796,350797,350798,350799,350801,350802,350803,350804,350805,350806,350807,350808,350809,350810,350811,350812,350813,350814,350815,350816,350817,350818,350819,350820,350821,350822,350824,350825,350829,351718,351719);
DELETE FROM `creature_addon` WHERE `guid` IN (350794,350795,350796,350797,350798,350799,350801,350802,350803,350804,350805,350806,350807,350808,350809,350810,350811,350812,350813,350814,350815,350816,350817,350818,350819,350820,350821,350822,350824,350825,350829,351718,351719);

-- 1 + 3. Soulpriest, Phasing Sorcerer, Phasing Stalker scripts
CREATE TABLE IF NOT EXISTS `zr_backup_acr_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_acr_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (18493, 18558, 18559) AND (SELECT COUNT(*) FROM `zr_backup_acr_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE (`source_type` = 0 AND `entryorguid` IN (18493, 18558, 18559)) OR (`source_type` = 9 AND `entryorguid` BETWEEN 1849300 AND 1849304);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18493,0,0,0,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Out of Combat - Disable Combat Movement'),
(18493,0,1,2,4,0,100,3,0,0,0,0,0,'',11,32860,0,0,0,0,0,2,0,0,0,0,0,0,0,'Auchenai Soulpriest - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18493,0,2,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18493,0,3,0,9,1,100,2,0,40,2400,3800,0,'',11,32860,0,0,0,0,0,2,0,0,0,0,0,0,0,'Auchenai Soulpriest - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18493,0,4,5,4,0,100,5,0,0,0,0,0,'',11,38378,0,0,0,0,0,2,0,0,0,0,0,0,0,'Auchenai Soulpriest - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18493,0,5,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18493,0,6,0,9,1,100,4,0,40,2400,3800,0,'',11,38378,0,0,0,0,0,2,0,0,0,0,0,0,0,'Auchenai Soulpriest - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18493,0,7,8,3,1,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18493,0,8,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18493,0,9,0,9,1,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18493,0,10,0,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18493,0,11,0,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18493,0,12,0,3,0,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18493,0,13,0,0,0,100,3,8000,8000,0,0,0,'',11,32858,1,0,0,0,0,2,0,0,0,0,0,0,0,'Auchenai Soulpriest - In Combat - Cast \'Touch of the Forgotten\' (Phase 1) (No Repeat) (Dungeon)'),
(18493,0,14,0,0,0,100,5,8000,8000,0,0,0,'',11,38377,1,0,0,0,0,2,0,0,0,0,0,0,0,'Auchenai Soulpriest - In Combat - Cast \'Touch of the Forgotten\' (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,0,0,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - Out of Combat - Disable Combat Movement'),
(18558,0,1,2,4,0,100,3,0,0,0,0,0,'',11,12466,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Sorcerer - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(18558,0,2,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18558,0,3,0,9,1,100,2,0,40,2400,3800,0,'',11,12466,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Sorcerer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(18558,0,4,5,4,0,100,5,0,0,0,0,0,'',11,17290,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Sorcerer - On Aggro - Cast \'Fireball\' (No Repeat) (Heroic Dungeon)'),
(18558,0,5,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18558,0,6,0,9,1,100,4,0,40,2400,3800,0,'',11,17290,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Sorcerer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Heroic Dungeon)'),
(18558,0,7,8,3,1,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,8,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,9,0,9,1,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,10,0,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,11,0,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,12,0,3,0,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,13,0,0,0,100,2,5000,7000,9000,14000,0,'',11,15043,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Sorcerer - In Combat - Cast \'Frostbolt\' (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,14,0,0,0,100,4,5000,7000,9000,14000,0,'',11,15530,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Sorcerer - In Combat - Cast \'Frostbolt\' (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,15,0,0,0,100,2,10000,10000,10000,13000,0,'',11,15744,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - In Combat - Cast \'Blast Wave\' (Phase 1) (No Repeat) (Dungeon)'),
(18558,0,16,0,0,0,100,4,10000,10000,10000,13000,0,'',11,22424,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Sorcerer - In Combat - Cast \'Blast Wave\' (Phase 1) (No Repeat) (Dungeon)'),
(18559,0,0,1,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(18559,0,1,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(18559,0,2,3,4,0,100,3,0,0,0,0,0,'',11,15547,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Stalker - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(18559,0,3,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18559,0,4,5,9,0,100,2,5,30,2300,5000,0,'',11,15547,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-30 Range - Cast \'Shoot\' (Normal Dungeon)'),
(18559,0,5,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-30 Range - Set Sheath Ranged (Normal Dungeon)'),
(18559,0,6,7,4,0,100,5,0,0,0,0,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Stalker - On Aggro - Cast \'Shoot\' (No Repeat) (Heroic Dungeon)'),
(18559,0,7,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18559,0,8,9,9,0,100,4,5,30,2300,5000,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-30 Range - Cast \'Shoot\' (Heroic Dungeon)'),
(18559,0,9,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-30 Range - Set Sheath Ranged (Heroic Dungeon)'),
(18559,0,10,11,9,0,100,6,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 25-80 Range - Enable Combat Movement (Dungeon)'),
(18559,0,11,0,61,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 25-80 Range - Start Attacking (Dungeon)'),
(18559,0,12,13,9,0,100,6,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 0-5 Range - Enable Combat Movement (Dungeon)'),
(18559,0,13,14,61,0,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 0-5 Range - Set Sheath Melee (Dungeon)'),
(18559,0,14,0,61,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 0-5 Range - Start Attacking (Dungeon)'),
(18559,0,15,16,9,0,100,6,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-15 Range - Disable Combat Movement (Dungeon)'),
(18559,0,16,17,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-15 Range - Stop Attacking (Dungeon)'),
(18559,0,17,0,61,0,100,0,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-15 Range - Disable Combat Movement (Dungeon)'),
(18559,0,18,0,0,0,100,6,5000,5000,20000,20000,0,'',11,32829,1,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - In Combat - Cast \'Spirit Vengeance\' (Dungeon)'),
(18559,0,19,0,9,0,100,2,5,20,10000,12000,0,'',11,31975,1,0,0,0,0,5,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-20 Range - Cast \'Serpent Sting\' (Dungeon)'),
(18559,0,20,0,9,0,100,4,5,20,10000,12000,0,'',11,35511,1,0,0,0,0,5,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-20 Range - Cast \'Serpent Sting\' (Dungeon)'),
(18559,0,21,22,9,0,100,6,5,20,15000,16000,0,'',11,37551,1,0,0,0,0,5,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-20 Range - Cast \'Viper Sting\' (Dungeon)'),
(18559,0,22,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - Within 5-20 Range - Set Sheath Ranged (Dungeon)'),
(18559,0,23,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Phasing Stalker - On Evade - Set Sheath Melee (Dungeon)'),
(18493,0,15,0,4,0,100,7,0,0,0,0,0,'',88,1849300,1849304,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - On Aggro - Summon one random Unliving or Phantasmal Possessor (No Repeat) (Dungeon)'),
(1849300,9,0,0,0,0,100,0,0,0,0,0,0,'',11,32853,2,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Action list - Cast (triggered) Summon Unliving Soldier'),
(1849301,9,0,0,0,0,100,0,0,0,0,0,0,'',11,32854,2,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Action list - Cast (triggered) Summon Unliving Sorcerer'),
(1849302,9,0,0,0,0,100,0,0,0,0,0,0,'',11,32855,2,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Action list - Cast (triggered) Summon Unliving Cleric'),
(1849303,9,0,0,0,0,100,0,0,0,0,0,0,'',11,32856,2,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Action list - Cast (triggered) Summon Unliving Stalker'),
(1849304,9,0,0,0,0,100,0,0,0,0,0,0,'',11,32857,2,0,0,0,0,1,0,0,0,0,0,0,0,'Auchenai Soulpriest - Action list - Cast (triggered) Summon Phantasmal Possessor');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (18493, 18558, 18559);

-- 4. Two more Raging Skeletons (TDB 8.3.7 spots 83403, 83411)
DELETE FROM `creature` WHERE `guid` IN (735480001, 735480002);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735480001,18521,558,3790,3790,'1,2',0,0,0,-1,0,0,-136.742,-263.15,27.3932,0.401329,3600,0,0,0,0,0,0,0,0,0,0,'',0),
(735480002,18521,558,3790,3790,'1,2',0,0,0,-1,0,0,-140.358,-316.297,26.591,3.27667,3600,0,0,0,0,0,0,0,0,0,0,'',0);

-- Check: expect static summons 0, parked 33, Soulpriest rows 16, random lists 5, Phasing rows 17 24, Raging Skeletons 5
SELECT CONCAT('Static summons ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 558 AND `id` IN (18498, 18499, 18500, 18501, 18503, 18478, 18441, 19412)),
    ', parked ', (SELECT COUNT(*) FROM `zr_parked_acr_creatures`),
    ', Soulpriest rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18493),
    ', random lists ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` BETWEEN 1849300 AND 1849304),
    ', Phasing rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18558),
    ' ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18559),
    ', Raging Skeletons ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 558 AND `id` = 18521)) AS `check`;
