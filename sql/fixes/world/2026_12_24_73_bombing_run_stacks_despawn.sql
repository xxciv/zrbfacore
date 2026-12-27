-- Bombing Run 11010 / 11102: a bombed Fel Cannonball Stack 185861 should vanish until its red mark comes back
-- (Four, 2026-12-24: stacks never disappeared). The stack's SmartAI (same as TDB 8.3.7) answers the target
-- bunny's Set Data with action 70 "respawn", which does nothing to a stack that is already up, and the goober was
-- not consumable (Data5 0), so the core flagged it never to despawn.
-- Now: consumable (Data5 1), Set Data -> loot state 3 (just deactivated) = despawn, back after 30 seconds
-- (spawntimesecs 30, as the SAI comment and the bunny's 29 s re-mark intend; was 180/300).
UPDATE `gameobject_template` SET `Data5`=1 WHERE `entry`=185861;
UPDATE `gameobject` SET `spawntimesecs`=30 WHERE `id`=185861;
DELETE FROM `smart_scripts` WHERE `entryorguid`=185861 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(185861,1,0,0,38,0,100,0,0,1,0,0,0,'',99,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Cannonball Stack - On Data Set 0 1 - Despawn (loot state just deactivated), back in 30 s');
SELECT `entry`, `Data5` FROM `gameobject_template` WHERE `entry`=185861;
