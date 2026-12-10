-- Escape from Durnholde: Thrall's escort event ported from AzerothCore, 2026-12-10.
-- Goes with tools/bfa/old-hillsbrad-event.patch (replaces old-hillsbrad-escort.patch).
--
-- Found (Four's filmed run, 2026-12-09): the old Thrall script used its own waypoint list and only half of
-- Blizzard's lines; the barn, church, horse and Taretha scenes were silent and the Infinite waves before Epoch
-- Hunter were missing. AzerothCore's rewrite has all of them. Changed here, for the new script:
--
-- 1. Thrall's (17876) and Taretha's (18887) escort paths are AzerothCore's (104 and 10 points): checkpoints at
--    the armory, the ambushes, Skarloc, Tarren Mill and the inn, and Taretha walking out after Epoch dies.
-- 2. Lines Blizzard has and the old script never used: Thrall (groups 16-23: armorer, armor, church, horse,
--    Taretha), Taretha (2-3), the Durnholde Armorer, the Tarren Mill Lookout (barn, horse, church, inn) and
--    Erozion at the inn (0-2). Epoch Hunter's lines are regrouped so his three intro lines are spoken in order
--    (0-2) instead of one at random; aggro, slay, breath and death move to 3-6.
-- 3. Infinite Defiler 18171 and Durnholde Mage 18934 ran two overlapping scripts (old and new rows mixed,
--    doubled bolts and phases). The new event summons both, so Pandaria's scripts replace them (backup
--    zr_backup_ohb_event_smart_scripts).
--
-- Safe to run again.
-- Undo: DELETE FROM `script_waypoint` WHERE `entry` IN (17876, 18887);
--       INSERT INTO `script_waypoint` SELECT * FROM `zr_backup_ohb_script_waypoint`;
--       DELETE FROM `creature_text` WHERE `CreatureID` IN (17876, 18887, 18764, 18094, 18723, 18096);
--       INSERT INTO `creature_text` SELECT * FROM `zr_backup_ohb_creature_text`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18171, 18934);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_ohb_event_smart_scripts`;

-- 1. Escort paths
CREATE TABLE IF NOT EXISTS `zr_backup_ohb_script_waypoint` LIKE `script_waypoint`;
INSERT IGNORE INTO `zr_backup_ohb_script_waypoint` SELECT * FROM `script_waypoint`
    WHERE `entry` IN (17876, 18887) AND (SELECT COUNT(*) FROM `zr_backup_ohb_script_waypoint`) = 0;
DELETE FROM `script_waypoint` WHERE `entry` IN (17876, 18887);
INSERT INTO `script_waypoint` (`entry`, `pointid`, `location_x`, `location_y`, `location_z`, `waittime`, `point_comment`) VALUES
(17876,0,2230.91,118.765,82.6947,0,'Speak event start'),
(17876,1,2230.33,114.98,82.6946,0,''),
(17876,2,2233.36,111.057,82.6996,0,''),
(17876,3,2231.17,108.486,83.0624,0,''),
(17876,4,2220.22,114.605,89.8264,0,''),
(17876,5,2215.23,115.99,89.8549,0,''),
(17876,6,2210,106.849,89.8549,0,''),
(17876,7,2205.66,105.234,89.8549,0,''),
(17876,8,2188.92,114.265,89.8549,3500,'Stop and call armorer'),
(17876,9,2184.07,112.039,89.8548,6000,'Kill armorer'),
(17876,10,2181.62,120.385,89.8549,13000,'Get Armor and Weapons'),
(17876,11,2189.44,113.922,89.8549,0,''),
(17876,12,2195.63,110.584,89.8549,0,''),
(17876,13,2201.09,115.115,89.8549,0,'Summon First Ambush'),
(17876,14,2204.34,121.036,89.8355,0,''),
(17876,15,2208.66,129.127,88.356,0,'First Ambush'),
(17876,16,2193.09,137.94,88.6164,0,'Summon Second Ambush'),
(17876,17,2173.39,149.064,88.3227,0,''),
(17876,18,2164.25,137.965,85.4595,0,'Summon Third Ambush'),
(17876,19,2149.31,125.645,77.4858,0,'Second Ambush'),
(17876,20,2142.78,127.173,75.9954,0,''),
(17876,21,2139.28,133.952,74.0386,0,''),
(17876,22,2139.54,155.235,67.5269,0,'Summon Fourth Ambush'),
(17876,23,2145.38,167.551,65.2974,0,'Third Ambush'),
(17876,24,2134.28,175.304,68.3446,0,''),
(17876,25,2118.08,187.387,69.2141,0,''),
(17876,26,2105.88,195.461,65.5854,0,'Fourth Ambush'),
(17876,27,2096.77,196.939,65.6117,0,''),
(17876,28,2083.9,209.395,65.2736,0,'Summon Captain Skarloc'),
(17876,29,2062.9,229.93,64.454,0,'Waiting for Captain Skarloc'),
(17876,30,2047.03,250.852,62.78,10000,'Enter Mount'),
(17876,31,2039.2,266.46,63.4182,0,''),
(17876,32,2011.77,278.478,65.7388,0,''),
(17876,33,2005.08,289.676,66.5179,0,''),
(17876,34,2033.11,337.45,66.4948,0,''),
(17876,35,2070.3,416.208,66.4893,0,''),
(17876,36,2086.76,469.768,66.3182,0,''),
(17876,37,2101.7,497.955,62.1881,0,''),
(17876,38,2133.39,530.933,55.77,0,''),
(17876,39,2157.91,559.635,48.9157,0,''),
(17876,40,2167.34,586.191,42.8394,0,''),
(17876,41,2174.17,637.643,34.3002,0,''),
(17876,42,2179.31,656.053,35.123,0,''),
(17876,43,2183.65,670.941,34.4318,0,''),
(17876,44,2201.5,668.616,36.5236,0,''),
(17876,45,2221.56,652.747,37.0153,0,''),
(17876,46,2238.97,640.125,37.6214,0,''),
(17876,47,2251.17,620.574,40.5473,0,''),
(17876,48,2261.98,595.303,41.8117,0,''),
(17876,49,2278.67,560.172,39.309,0,''),
(17876,50,2336.72,528.327,41.3369,0,''),
(17876,51,2381.04,519.612,38.1312,0,''),
(17876,52,2412.2,515.425,39.6068,0,''),
(17876,53,2452.39,516.174,43.3387,0,''),
(17876,54,2467.38,539.389,47.8992,0,''),
(17876,55,2470.7,554.333,47.0668,0,''),
(17876,56,2478.07,575.321,55.8549,0,''),
(17876,57,2480,585.408,57.0921,0,''),
(17876,58,2482.67,608.817,56.0643,0,''),
(17876,59,2485.62,626.061,58.4132,2000,'Dismount'),
(17876,60,2486.91,626.356,58.4761,0,'Scare Horse'),
(17876,61,2488.58,660.94,57.7913,0,''),
(17876,62,2502.56,686.059,56.0252,0,''),
(17876,63,2502.08,694.36,55.9083,0,''),
(17876,64,2491.46,694.321,56.1163,0,''),
(17876,65,2491.1,703.3,56.163,0,''),
(17876,66,2485.64,702.992,56.1917,0,''),
(17876,67,2479.1,695.291,56.1901,20000,'Look around'),
(17876,68,2479.6,697.747,55.791,0,''),
(17876,69,2480.1,697.747,55.791,0,''),
(17876,70,2480.6,697.747,55.791,0,''),
(17876,71,2481.27,697.747,56.191,0,''),
(17876,72,2486.31,703.131,56.1861,0,''),
(17876,73,2490.76,703.511,56.1662,0,''),
(17876,74,2491.3,694.792,56.1195,0,''),
(17876,75,2518.69,693.876,55.5383,0,''),
(17876,76,2531.33,681.914,55.5383,0,''),
(17876,77,2568.25,682.654,55.5778,0,''),
(17876,78,2589.61,689.981,55.5421,0,''),
(17876,79,2634.74,679.833,55.0613,0,''),
(17876,80,2630.41,661.464,54.6761,0,''),
(17876,81,2629,656.982,56.4651,0,''),
(17876,82,2620.84,633.007,56.43,3000,'Stop in church'),
(17876,83,2622.99,639.178,56.43,0,''),
(17876,84,2628.73,656.693,56.461,0,''),
(17876,85,2630.34,661.135,54.6738,0,''),
(17876,86,2635.38,672.243,54.8508,0,''),
(17876,87,2644.13,668.158,55.7797,0,''),
(17876,88,2646.82,666.74,57.3898,0,''),
(17876,89,2658.22,665.432,57.5725,0,''),
(17876,90,2661.88,674.849,57.5725,0,''),
(17876,91,2656.23,677.208,57.5725,0,'Summon inn'),
(17876,92,2652.28,670.27,62.3353,0,''),
(17876,93,2650.79,664.29,62.3302,0,''),
(17876,94,2660.47,659.223,62.33,0,'Meet Taretha'),
(17876,95,2654.28,662.722,62.33,0,''),
(17876,96,2652.37,670.561,62.33,0,''),
(17876,97,2656.05,676.761,57.5727,0,''),
(17876,98,2658.49,677.166,57.5727,0,''),
(17876,99,2659.28,667.117,57.5727,0,''),
(17876,100,2649.71,665.387,57.5727,0,''),
(17876,101,2634.79,672.964,54.8577,0,'Outside Inn'),
(17876,102,2631.72,665.629,54.6923,0,'Run off'),
(17876,103,2647.4,640.53,56.1634,0,'Set invisible'),
(18887,0,2650.06,665.473,62.3305,0,'Taretha'),
(18887,1,2652.44,670.761,62.337,0,'Taretha'),
(18887,2,2655.96,676.913,57.5725,0,'Taretha'),
(18887,3,2659.4,677.317,57.5725,0,'Taretha'),
(18887,4,2651.75,664.482,57.5725,0,'Taretha'),
(18887,5,2647.49,666.595,57.4824,0,'Taretha'),
(18887,6,2644.37,668.167,55.8182,0,'Taretha'),
(18887,7,2640.96,669.89,55.1567,58000,'Taretha'),
(18887,8,2640.58,703.14,56.05,0,'Taretha'),
(18887,9,2615.44,732.52,55.515,0,'Taretha');

-- 2. Lines
CREATE TABLE IF NOT EXISTS `zr_backup_ohb_creature_text` LIKE `creature_text`;
INSERT IGNORE INTO `zr_backup_ohb_creature_text` SELECT * FROM `creature_text`
    WHERE `CreatureID` IN (17876, 18887, 18764, 18094, 18723, 18096) AND (SELECT COUNT(*) FROM `zr_backup_ohb_creature_text`) = 0;
DELETE FROM `creature_text` WHERE (`CreatureID` = 17876 AND `GroupID` BETWEEN 16 AND 23)
    OR (`CreatureID` = 18887 AND `GroupID` BETWEEN 2 AND 3)
    OR `CreatureID` IN (18764, 18094, 18723, 18096);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(17876,16,0,'That\'s enough out of him.',12,0,100,0,0,0,15892,0,'thrall hillsbrad SAY_KILL_ARMORER'),
(17876,17,0,'Let\'s go.',12,0,100,0,0,0,12393,0,'thrall hillsbrad SAY_GO_ARMORED'),
(17876,18,0,'She\'s not here.',12,0,100,0,0,0,15975,0,'thrall hillsbrad SAY_ENTER_CHURCH'),
(17876,19,0,'I\'m glad you\'re safe, Taretha. None of this would have been possible without your friends. They made all of this happen.',12,0,100,1,0,0,16083,0,'thrall hillsbrad SAY_GREET_TARETHA'),
(17876,20,0,'Then who are these people?',12,0,100,0,0,0,16084,0,'thrall hillsbrad SAY_CHAT_TARETHA1'),
(17876,21,0,'Thrall startles the horse with a fierce yell!',16,0,100,0,0,0,16499,0,'Thrall Horse Emote'),
(17876,22,0,'Thrall tries to calm the horse down.',16,0,100,0,0,0,15970,0,'Thrall Horse Emote 2'),
(17876,23,0,'Taretha isn\'t here. Let\'s head into town.',12,0,100,0,0,0,15974,0,'Thrall Say Lead'),
(18094,0,0,'I thought I saw something go into the barn.',12,0,100,0,0,0,15958,0,'Tarren Mill Lookout'),
(18094,1,0,'Something riled that horse. Let\'s go!',12,0,100,0,0,0,15969,0,'Tarren Mill Lookout'),
(18094,2,0,'Thrall\'s trapped himself in the chapel. He can\'t escape now.',12,0,100,0,0,0,15976,0,'Tarren Mill Lookout'),
(18094,3,0,'He\'s here, stop him!',12,0,100,0,0,0,15986,0,'Tarren Mill Lookout'),
(18723,0,0,'I believe I can explain everything to you two if you give me a moment of your time.',12,0,100,1,0,0,16086,0,'Erozion'),
(18723,1,0,'That spell should wipe their memories of us and what just happened. All they should remember now is what reality would be like without the attempted temporal interference. Well done. Thrall will journey on to find his destiny, and Taretha...',12,0,100,1,0,0,16087,0,'Erozion'),
(18723,2,0,'Her fate is regrettably unavoidable.',12,0,100,1,0,0,16088,0,'Erozion'),
(18764,0,0,'What\'s the meaning of this? GUARDS!',12,0,100,5,0,0,15891,0,'Durnholde Armorer'),
(18887,2,0,'Thrall, I\'ve never met these people before in my life.',12,0,100,1,0,0,16085,0,'taretha SAY_TARETHA_TALK1'),
(18887,3,0,'They call you a monster. But they\'re the monsters, not you. Farewell, Thrall.',12,0,100,3,0,0,16090,0,'taretha SAY_TARETHA_TALK2'),
(18096,0,0,'Thrall! Come outside and face your fate!',14,0,100,0,0,10418,16016,0,'epoch hunter SAY_ENTER1'),
(18096,1,0,'Taretha\'s life hangs in the balance. Surely you care for her. Surely you wish to save her... ',14,0,100,0,0,10419,16019,0,'epoch hunter SAY_ENTER2'),
(18096,2,0,'Ah, there you are. I had hoped to accomplish this with a bit of subtlety, but I suppose direct confrontation was inevitable. Your future, Thrall, must not come to pass and so... you and your troublesome friends must die!',14,0,100,0,0,10420,16021,0,'epoch hunter SAY_ENTER3'),
(18096,3,0,'Enough, I will erase your very existence!',14,0,100,0,0,10421,16023,0,'epoch hunter SAY_AGGRO'),
(18096,3,1,'You cannot fight fate!',14,0,100,0,0,10422,16693,0,'epoch hunter SAY_AGGRO'),
(18096,4,0,'You are... irrelevant.',14,0,100,0,0,10425,16694,0,'epoch hunter SAY_SLAY'),
(18096,4,1,'Thrall will remain a slave. Taretha will die. You have failed.',14,0,100,0,0,10426,16695,0,'epoch hunter SAY_SLAY'),
(18096,5,0,'Not so fast!',14,0,100,0,0,10423,16691,0,'epoch hunter SAY_BREATH'),
(18096,5,1,'Struggle as much as you like...',14,0,100,0,0,10424,16692,0,'epoch hunter SAY_BREATH'),
(18096,6,0,'No! The master will... not be... pleased.',14,0,100,0,0,10427,16696,0,'epoch hunter SAY_DEATH');

-- 3. Doubled scripts
CREATE TABLE IF NOT EXISTS `zr_backup_ohb_event_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_ohb_event_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (18171, 18934) AND (SELECT COUNT(*) FROM `zr_backup_ohb_event_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18171, 18934);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18171,0,0,0,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - Out of Combat - Disable Combat Movement'),
(18171,0,1,2,4,0,100,3,0,0,0,0,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Defiler - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18171,0,2,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18171,0,3,0,9,1,100,2,0,40,3400,4800,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Defiler - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18171,0,4,5,4,0,100,5,0,0,0,0,0,'',11,38386,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Defiler - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18171,0,5,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18171,0,6,0,9,1,100,4,0,40,3400,4800,0,'',11,38386,0,0,0,0,0,2,0,0,0,0,0,0,0,'Infinite Defiler - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18171,0,7,9,3,1,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18171,0,8,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18171,0,9,0,9,1,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18171,0,10,0,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18171,0,11,0,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18171,0,12,0,3,0,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Infinite Defiler - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18171,0,13,0,0,0,100,6,9000,14000,16000,19000,0,'',11,21068,33,0,0,0,0,5,0,0,0,0,0,0,0,'Infinite Defiler - In Combat - Cast \'Corruption\' (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,0,0,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Out of Combat - Disable Combat Movement'),
(18934,0,1,0,1,0,100,0,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Out of Combat - Cast \'Frost Armor\''),
(18934,0,2,3,4,0,100,3,0,0,0,0,0,'',11,12466,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Mage - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(18934,0,3,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18934,0,4,0,9,1,100,2,0,40,3400,4800,0,'',11,12466,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Mage - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(18934,0,5,6,4,0,100,5,0,0,0,0,0,'',11,17290,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Mage - On Aggro - Cast \'Fireball\' (No Repeat) (Heroic Dungeon)'),
(18934,0,6,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18934,0,7,0,9,1,100,4,0,40,3400,4800,0,'',11,17290,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Mage - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Heroic Dungeon)'),
(18934,0,8,9,3,1,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,9,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,10,0,9,1,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,11,0,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,12,0,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,13,0,3,2,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,14,0,0,0,100,6,7000,11000,13000,16000,0,'',11,13341,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Mage - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,15,0,0,0,100,6,7000,11000,13000,16000,0,'',11,16144,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Mage - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,16,0,0,0,100,6,14000,19000,16000,19000,0,'',11,15244,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,17,0,0,0,100,6,14000,19000,16000,19000,0,'',11,38384,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,18,0,0,0,100,6,8000,13000,14000,18000,0,'',11,13323,1,0,0,0,0,6,0,0,0,0,0,0,0,'Durnholde Mage - In Combat - Cast \'Polymorph\' (Phase 1) (No Repeat) (Dungeon)'),
(18934,0,19,20,2,0,100,7,0,15,0,0,0,'',22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Between 0-15% Health - Set Event Phase 3 (No Repeat) (Dungeon)'),
(18934,0,20,21,61,0,100,0,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Between 0-15% Health - Enable Combat Movement (No Repeat) (Dungeon)'),
(18934,0,21,0,61,0,100,0,0,0,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Mage - Between 0-15% Health - Flee For Assist (No Repeat) (Dungeon)');

-- Check: expect paths 104 10, Thrall lines 24 groups, Epoch groups 7, script rows 14 22
SELECT CONCAT('Paths ', (SELECT COUNT(*) FROM `script_waypoint` WHERE `entry` = 17876),
    ' ', (SELECT COUNT(*) FROM `script_waypoint` WHERE `entry` = 18887),
    ', Thrall lines ', (SELECT COUNT(DISTINCT `GroupID`) FROM `creature_text` WHERE `CreatureID` = 17876), ' groups',
    ', Epoch groups ', (SELECT COUNT(DISTINCT `GroupID`) FROM `creature_text` WHERE `CreatureID` = 18096),
    ', script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18171),
    ' ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18934)) AS `Check`;
