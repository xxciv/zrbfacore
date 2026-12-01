-- The Blood Furnace (map 542): green fel swirl at the entrance, 2026-11-30.
--
-- Found (Four, 2026-11-30): a green swirling mist floating between Gunny, Caza'rez and the Thrallmar Scryer.
-- It is the invisible Generic Bunny there (54638, guid 350224). Generic Bunny is a shared helper used in 300+ places;
-- its template carries a later expansion's fel set-up (aura Fel Empowerment 251467, a script casting Chain Beam
-- 167505 and Fel Lava Pillar Cosmetic 195751) that has nothing to do with the Blood Furnace. In Pandaria this spawn
-- only has Arcane Power State (49411), a crackling arcane ball by the Scryer.
-- Changed, for this one spawn only: its own addon row with no aura (Four, 2026-11-30, after seeing Pandaria's arcane
-- ball there: cleared), and its own one-line script (a spawn script replaces the template script) that just clears
-- Fel Empowerment. The template is not touched. Safe to run again.
-- Undo: DELETE FROM `creature_addon` WHERE `guid` = 350224; DELETE FROM `smart_scripts` WHERE `entryorguid` = -350224 AND `source_type` = 0;

DELETE FROM `creature_addon` WHERE `guid` = 350224;
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(350224,0,0,50331648,1,0,0,0,0,0,'');
DELETE FROM `smart_scripts` WHERE `entryorguid` = -350224 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-350224,0,0,0,11,0,100,0,0,0,0,0,0,'',28,251467,0,0,0,0,0,1,0,0,0,0,0,0,0,'Generic Bunny (Blood Furnace entrance) - On Spawn - Remove Fel Empowerment (replaces the template fel script)');

-- Check: expect bunny auras none, spawn script rows 1
SELECT CONCAT('Bunny auras ', (SELECT IF(`auras` = '', 'none', `auras`) FROM `creature_addon` WHERE `guid` = 350224),
    ', spawn script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = -350224 AND `source_type` = 0)) AS `check`;
