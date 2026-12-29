-- Trapping the Light Fantastic (10674): the Multi-Spectrum Light Trap (item 30852, spell 37899) summons the
-- Multi-Spectrum Light Trap Bunny 21926, which had AIName SmartAI but no scripts, so nothing happened
-- (Four, 2026-12-26: "no object is spawned"). TDB 8.3.7 SmartAI imported: the bunny places the trap object
-- 185011, after 3 s casts Magnetic Pull on the nearest Razaani Light Orb (20635) or Light Orb - Mini (20771)
-- within 20 yd, the orb (its script is already ours, 2026_12_15_70) flies in, pops and sets data 1 1 on the
-- bunny, and the bunny gives the credit. TDB's credit spell 37903 is not in the 8.3.7 client; it is a kill
-- credit for 21929 given to the player who placed the trap (target 23 summoner; TDB cast it on the orb).
-- Also Razaani Light Orb 20635 gets TDB's trigger flags (its body is invisible, the pink light is aura 32566).
DELETE FROM `smart_scripts` WHERE `entryorguid`=21926 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21926,0,0,0,54,0,100,513,0,0,0,0,0,'',50,185011,30,0,0,0,0,1,0,0,0,0,0,0,0,'Multi-Spectrum Light Trap Bunny - On Just Summoned - Summon Gameobject \'Multi-Spectrum Light Trap\' (Phase 1) (No Repeat)'),
(21926,0,1,0,1,0,100,513,0,0,0,0,0,'',9,0,0,0,0,0,0,15,185011,0,0,0,0,0,0,'Multi-Spectrum Light Trap Bunny - Out of Combat - Activate Gameobject (Phase 1) (No Repeat)'),
(21926,0,2,0,1,0,100,1,3000,3000,3000,3000,0,'',11,28337,0,0,0,0,0,19,20635,20,0,0,0,0,0,'Multi-Spectrum Light Trap Bunny - Out of Combat - Cast \'Magnetic Pull\' (Phase 1) (No Repeat)'),
(21926,0,3,0,1,0,100,1,3000,3000,3000,3000,0,'',11,28337,0,0,0,0,0,19,20771,20,0,0,0,0,0,'Multi-Spectrum Light Trap Bunny - Out of Combat - Cast \'Magnetic Pull\' (Phase 1) (No Repeat)'),
(21926,0,4,5,38,0,100,1,1,1,0,0,0,'',33,21929,0,0,0,0,0,23,0,0,0,0,0,0,0,'Multi-Spectrum Light Trap Bunny - On Data Set 1 1 - Cast Trapping the Light: Kill Credit (spell 37903 not in client: action 33 21929 to the summoner)'),
(21926,0,5,0,61,0,100,513,0,0,0,0,0,'',9,0,0,0,0,0,0,15,185011,0,0,0,0,0,0,'Multi-Spectrum Light Trap Bunny - On Data Set 1 1 - Activate Gameobject (No Repeat)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21926 AND `ScriptName`='';

UPDATE `creature_template` SET `flags_extra` = `flags_extra` | 130, `unit_flags` = `unit_flags` | 33554432 WHERE `entry` = 20635;

SELECT 'trap_bunny_rows' AS `check`, COUNT(*) AS `n` FROM `smart_scripts` WHERE `entryorguid` = 21926 AND `source_type` = 0;
