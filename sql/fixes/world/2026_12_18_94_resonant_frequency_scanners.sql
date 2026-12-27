-- Gauging the Resonant Frequency 10594 (Four 2026-12-18): placing an Oscillating Frequency Scanner
-- put the player in combat with it and nothing else happened.
-- 1) Master Bunny 21760 (summoned by item spell 37390, C++ npc_oscillating_frequency_scanner_master_bunny):
--    dump faction 1801 (hostile) -> it attacked its owner; on evade Reset() finds its own Top Bunny
--    within 25 yd and despawns, so the Oscillation Field 37408 stopped. TDB: faction 35, flags_extra 130, no AIName.
UPDATE `creature_template` SET `faction`=35, `flags_extra`=130, `AIName`='' WHERE `entry`=21760;
-- 2) Top Bunny (Caster) 21759: TDB flags_extra 130 + SAI casting Top Bunny Beam 37418 (beam between
--    scanners, periodic 37697 aimed at other Top Bunnies). Dump had AIName SmartAI with no rows.
UPDATE `creature_template` SET `flags_extra`=130 WHERE `entry`=21759;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=37697;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,37697,0,0,31,0,3,21759,0,0,0,0,'','Top Bunny Beam Test Visual targets Oscillating Frequency Scanner Top Bunny');
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21759,0,0,0,11,0,100,0,0,0,0,0,0,'',11,37418,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oscillating Frequency Scanner Top Bunny (Caster) - On Respawn - Cast \'Top Bunny Beam\' (Phase 1) (No Repeat)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21759 AND `ScriptName`='';
