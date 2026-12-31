-- World fixes: Netherstorm, 2026-12-27 (Wayfarer). Checks carried over from Blade's Edge.
-- Runs on top of 2026_12_15_35-37 and Herald's Netherstorm quest SQL (2026_12_15_71 etc.); safe either way and safe to run twice.
-- 1. Warp Chaser 18884 (67 spawns): its script casts Phasing Invisibility 32942 on respawn and nothing removes it, so it
--    fights while invisible (same bug as the Daggertail Lizards in Blade's Edge, 2026_12_23_31). It now drops the aura on
--    aggro; the respawn cast puts it back. New row id 4 sits beside TDB's rows 0-3 (Herald's import).
DELETE FROM `smart_scripts` WHERE `entryorguid`=18884 AND `source_type`=0 AND `id`=4;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18884,0,4,0,4,0,100,0,0,0,0,0,0,'',28,32942,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warp Chaser - On Aggro - Remove Aura Phasing Invisibility');

-- 2. Agent Araxes 20551 (Ethereum camp, 3781, 2171): his script runs action list 2055100 at waypoint 1, but the list was
--    missing, so his talk with the images of Commander Ameer and Agent Ya-six never played. Instead both images stood as
--    static spawns on his projector (92020, 77676). TDB 8.3.7 spawns neither image; the list summons them. List copied from TDB.
DELETE FROM `creature` WHERE `guid`=92020 AND `id`=20553;
DELETE FROM `creature` WHERE `guid`=77676 AND `id`=20564;
DELETE FROM `creature_addon` WHERE `guid` IN (92020,77676);
DELETE FROM `smart_scripts` WHERE `entryorguid`=2055100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2055100,9,0,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.67552,'Agent Araxes - On Script - Set Orientation 1.67552'),
(2055100,9,1,0,0,0,100,0,1000,1000,0,0,0,'',1,0,4000,0,0,0,0,1,0,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 0'),
(2055100,9,2,0,0,0,100,0,0,0,0,0,0,'',9,0,0,0,0,0,0,20,184434,50,0,0,0,0,0,'Agent Araxes - On Script - Activate Gameobject'),
(2055100,9,3,0,0,0,100,0,2000,2000,0,0,0,'',12,20553,3,31000,0,0,0,8,0,0,0,3781.9,2175.33,142.558,4.99164,'Agent Araxes - On Script - Summon Creature \'Image of Commander Ameer\''),
(2055100,9,4,0,0,0,100,0,2000,2000,0,0,0,'',1,0,5000,0,0,0,0,12,1,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 0'),
(2055100,9,5,0,0,0,100,0,5000,5000,0,0,0,'',1,1,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 1'),
(2055100,9,6,0,0,0,100,0,5000,5000,0,0,0,'',1,1,6000,0,0,0,0,12,1,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 1'),
(2055100,9,7,0,0,0,100,0,5000,5000,0,0,0,'',1,2,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 2'),
(2055100,9,8,0,0,0,100,0,6000,6000,0,0,0,'',1,2,6000,0,0,0,0,12,1,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 2'),
(2055100,9,9,0,0,0,100,0,6000,6000,0,0,0,'',1,3,5000,0,0,0,0,12,1,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 3'),
(2055100,9,10,0,0,0,100,0,2000,2000,0,0,0,'',32,0,0,0,0,0,0,20,184434,50,0,0,0,0,0,'Agent Araxes - On Script -  Activate Gameobject'),
(2055100,9,11,0,0,0,100,0,0,0,0,0,0,'',12,20564,3,11000,0,0,0,8,0,0,0,3781.9,2175.33,142.558,4.99164,'Agent Araxes - On Script - Summon Creature \'Image of Agent Ya-six\''),
(2055100,9,12,0,0,0,100,0,2000,2000,0,0,0,'',1,0,5000,0,0,0,0,12,2,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 0'),
(2055100,9,13,0,0,0,100,0,5000,5000,0,0,0,'',1,1,6000,0,0,0,0,12,2,0,0,0,0,0,0,'Agent Araxes - On Script - Say Line 1')
;

-- check: warp_chaser_unhide 1, araxes_list 14, static_images 0
SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=18884 AND `source_type`=0 AND `event_type`=4 AND `action_type`=28) AS warp_chaser_unhide,
       (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2055100 AND `source_type`=9) AS araxes_list,
       (SELECT COUNT(*) FROM `creature` WHERE `id` IN (20553,20564)) AS static_images;
