-- Invasion Point: Cataclysm (10766 Alliance / 10767 Horde): the Legion Hold teleporter never sent anyone.
-- Areatrigger 4560 runs the C++ at_legion_teleporter, which makes the player CAST Use Legion Teleporter
-- (37387 Alliance / 37389 Horde) as a normal spell. In 8.3.7 the Alliance spell has a 3 s cast and needs the
-- teleporter focus object within 3 yd, and the trigger only fires once on entering the pad, while you are still
-- walking: "Can't do that while moving", or "Requires Legion Hold Teleporter" when entering from the edge.
-- Now a SmartAI areatrigger script does the same checks (alive, quest Gaining Access rewarded, faction) and casts
-- the spell triggered: no cast time, no focus check, works while moving. Destinations unchanged (TDB = AC).
-- Safe to run twice.

DELETE FROM `areatrigger_scripts` WHERE `entry`=4560;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES (4560,'SmartTrigger');

DELETE FROM `smart_scripts` WHERE `entryorguid`=4560 AND `source_type`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4560,2,0,0,46,0,100,0,4560,0,0,0,85,37387,2,0,0,0,0,7,0,0,0,0,0,0,0,'Areatrigger Legion Hold Teleporter - On trigger - Invoker casts Use Legion Teleporter (Alliance, triggered)'),
(4560,2,1,0,46,0,100,0,4560,0,0,0,85,37389,2,0,0,0,0,7,0,0,0,0,0,0,0,'Areatrigger Legion Hold Teleporter - On trigger - Invoker casts Use Legion Teleporter (Horde, triggered)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=4560 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,4560,2,0,8,0,10589,0,0,0,0,0,'','Legion Hold Teleporter - Alliance: Gaining Access rewarded'),
(22,1,4560,2,0,6,0,469,0,0,0,0,0,'','Legion Hold Teleporter - Alliance only'),
(22,1,4560,2,0,36,0,0,0,0,0,0,0,'','Legion Hold Teleporter - alive'),
(22,2,4560,2,0,8,0,10604,0,0,0,0,0,'','Legion Hold Teleporter - Horde: Gaining Access rewarded'),
(22,2,4560,2,0,6,0,67,0,0,0,0,0,'','Legion Hold Teleporter - Horde only'),
(22,2,4560,2,0,36,0,0,0,0,0,0,0,'','Legion Hold Teleporter - alive');

SELECT 'legion_hold_teleporter' AS `check`,
 (SELECT `ScriptName` FROM `areatrigger_scripts` WHERE `entry`=4560) AS `script_SmartTrigger`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=4560 AND `source_type`=2) AS `rows_2`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=4560) AS `conditions_6`;
