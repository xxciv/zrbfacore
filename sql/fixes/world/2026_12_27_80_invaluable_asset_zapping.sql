-- Invaluable Asset Zapping (10203): the Ultra Deconsolodation Zapper (spell 36460) fails with "You have no target".
-- Its effect 2 is a dummy on a nearby CREATURE (target 38), but its target conditions (from TDB) name the four
-- objects (type 8 = gameobject), so no unit ever qualifies and the whole cast fails. AzerothCore targets the
-- Goblin Equipment Trigger 21262 instead; one sits on each object's TDB spot (our dump has all five, same as TDB).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=4 AND `SourceEntry`=36460;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,4,36460,0,0,51,0,5,21262,0,0,0,0,'','Ultra Deconsolodation Zapper - effect 2 targets Goblin Equipment Trigger (AzerothCore)');

-- AzerothCore's trigger script: teleport flash when zapped (cosmetic). Template is already SmartAI with no rows.
DELETE FROM `smart_scripts` WHERE `entryorguid`=21262 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21262,0,0,0,8,0,100,512,36460,0,0,0,0,'',11,41232,2,0,0,0,0,1,0,0,0,0,0,0,0,'Goblin Equipment Trigger - On Spellhit Zapper - Cast Teleport Visual Only');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21262;

-- The four objects back on their TDB spots, on top of their triggers (dump had them 6-29 yd away).
-- Dig-A-Matic and Claw repeat _74, so this file works whether or not _74 ran.
UPDATE `gameobject` SET `position_x`=2715.88, `position_y`=3192.04, `position_z`=147.597, `orientation`=4.18879,
  `rotation0`=0, `rotation1`=0, `rotation2`=-0.866024, `rotation3`=0.500002 WHERE `guid`=39513 AND `id`=183805;
UPDATE `gameobject` SET `position_x`=2787.98, `position_y`=3172.17, `position_z`=146.042, `orientation`=4.86947,
  `rotation0`=0, `rotation1`=0, `rotation2`=-0.649449, `rotation3`=0.760405 WHERE `guid`=39511 AND `id`=183806;
UPDATE `gameobject` SET `position_x`=2746.59, `position_y`=3239.64, `position_z`=147.597, `orientation`=4.34587,
  `rotation0`=0, `rotation1`=0, `rotation2`=-0.824125, `rotation3`=0.566409 WHERE `guid`=39512 AND `id`=183807;
UPDATE `gameobject` SET `position_x`=2774.06, `position_y`=3114.28, `position_z`=154.42, `orientation`=1.16937,
  `rotation0`=0, `rotation1`=0, `rotation2`=0.551937, `rotation3`=0.833886 WHERE `guid`=39514 AND `id`=183808;

SELECT 'asset_zapping' AS `check`,
  (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=36460 AND `SourceGroup`=4 AND `ConditionValue2`=21262) AS `trigger_condition`,
  (SELECT COUNT(*) FROM `gameobject` g JOIN `creature` c ON c.`id`=21262 AND ABS(c.`position_x`-g.`position_x`)<2 AND ABS(c.`position_y`-g.`position_y`)<2
     WHERE g.`id` IN (183805,183806,183807,183808)) AS `objects_on_triggers`;
