-- World fixes: Copper Racers just sat there (Winter Veil Stolen Present toys) (2026-12-17)
-- Found (Four, 2026-12-17): using a Trusty Copper Racer (44482) summoned the racer (32233), which never moved.
-- The items (also Zippy 44599 -> 32247, Heavy 44601 -> 32248) say "Make sure you have 20 yards of smooth
-- racing space!" and root the player (101297 [DND] Root for Toy); the racers are SmartAI with no rows here or
-- in TDB 8.3.7, and Trusty carries Toy - Race Car Speed Aura (60225) as spell1. Our reading (own tuning, no
-- sniff): the racer runs 20 yards straight ahead with the speed aura, then vanishes a few seconds later.
-- Safe to run twice.

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (32233,32247,32248) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32233,0,0,1,54,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Trusty Copper Racer - Just Summoned - Set Run'),
(32233,0,1,2,61,0,100,0,0,0,0,0,0,'',11,60225,2,0,0,0,0,1,0,0,0,0,0,0,0,'Trusty Copper Racer - Linked - Cast Toy - Race Car Speed Aura'),
(32233,0,2,3,61,0,100,0,0,0,0,0,0,'',114,0,0,0,0,0,0,1,0,0,0,0,20,0,0,'Trusty Copper Racer - Linked - Race 20 yards ahead'),
(32233,0,3,0,61,0,100,0,0,0,0,0,0,'',41,8000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Trusty Copper Racer - Linked - Despawn after 8 sec'),
(32247,0,0,1,54,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zippy Copper Racer - Just Summoned - Set Run'),
(32247,0,1,2,61,0,100,0,0,0,0,0,0,'',11,60225,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zippy Copper Racer - Linked - Cast Toy - Race Car Speed Aura'),
(32247,0,2,3,61,0,100,0,0,0,0,0,0,'',114,0,0,0,0,0,0,1,0,0,0,0,20,0,0,'Zippy Copper Racer - Linked - Race 20 yards ahead'),
(32247,0,3,0,61,0,100,0,0,0,0,0,0,'',41,8000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zippy Copper Racer - Linked - Despawn after 8 sec'),
(32248,0,0,1,54,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Heavy Copper Racer - Just Summoned - Set Run'),
(32248,0,1,2,61,0,100,0,0,0,0,0,0,'',11,60225,2,0,0,0,0,1,0,0,0,0,0,0,0,'Heavy Copper Racer - Linked - Cast Toy - Race Car Speed Aura'),
(32248,0,2,3,61,0,100,0,0,0,0,0,0,'',114,0,0,0,0,0,0,1,0,0,0,0,20,0,0,'Heavy Copper Racer - Linked - Race 20 yards ahead'),
(32248,0,3,0,61,0,100,0,0,0,0,0,0,'',41,8000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Heavy Copper Racer - Linked - Despawn after 8 sec');
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (32233,32247,32248);
