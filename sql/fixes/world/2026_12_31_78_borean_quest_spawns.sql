-- Herald 2026-12-31: Borean Tundra quest pass, part 3 (quest objects and spawns, checked on top of
-- Wayfarer's Borean world pass, PR #194). Safe to run twice; runs the same with or without #194.

-- Crystallized Mana (Bait and Switch 11951): our 19 dump nodes, most 50-260 yd outside the quest area, -> TDB's 36 (= AC).
DELETE FROM `gameobject` WHERE `id`=188140 AND `guid` IN (31842,31843,31844,31845,31846,31847,31848,31849,44602,44603,44604,44605,44606,44607,44608,44609,44610,44611,44612);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 735409257 AND 735409292;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`isActive`,`ScriptName`,`VerifiedBuild`) VALUES
(735409257,188140,571,3537,0,'0',0,0,0,-1,3904.8,6840.68,150.464,-2.61799,0,0,-0.965925,0.258821,300,100,1,0,'',0),
(735409258,188140,571,3537,0,'0',0,0,0,-1,3955.12,7087.36,161.103,2.96704,0,0,0.996194,0.0871655,300,100,1,0,'',0),
(735409259,188140,571,3537,0,'0',0,0,0,-1,4029.42,6986.72,163.066,-0.069812,0,0,-0.0348989,0.999391,300,100,1,0,'',0),
(735409260,188140,571,3537,0,'0',0,0,0,-1,3969.44,7150.94,167.182,-1.79769,0,0,-0.782608,0.622514,300,100,1,0,'',0),
(735409261,188140,571,3537,0,'0',0,0,0,-1,3940.26,7116.11,167.592,1.01229,0,0,0.484809,0.87462,300,100,1,0,'',0),
(735409262,188140,571,3537,0,'0',0,0,0,-1,3969.67,7186.6,169.375,-3.12412,0,0,-0.999962,0.00873622,300,100,1,0,'',0),
(735409263,188140,571,3537,0,'0',0,0,0,-1,4158.94,7007,163.966,-0.610864,0,0,-0.300705,0.953717,300,100,1,0,'',0),
(735409264,188140,571,3537,0,'0',0,0,0,-1,4051.22,6959.95,163.764,-2.80997,0,0,-0.986285,0.165053,300,100,1,0,'',0),
(735409265,188140,571,3537,0,'0',0,0,0,-1,4134.59,6958.46,164.099,-1.39626,0,0,-0.642786,0.766046,300,100,1,0,'',0),
(735409266,188140,571,3537,0,'0',0,0,0,-1,4105.96,7036.19,163.387,3.01941,0,0,0.998134,0.0610534,300,100,1,0,'',0),
(735409267,188140,571,3537,0,'0',0,0,0,-1,4091.08,6960.14,163.262,1.78023,0,0,0.777144,0.629323,300,100,1,0,'',0),
(735409268,188140,571,3537,0,'0',0,0,0,-1,4035.65,6943.68,164.395,1.51844,0,0,0.688356,0.725373,300,100,1,0,'',0),
(735409269,188140,571,3537,0,'0',0,0,0,-1,4019.55,6895.24,167.717,1.16937,0,0,0.551937,0.833886,300,100,1,0,'',0),
(735409270,188140,571,3537,0,'0',0,0,0,-1,4061.49,7012.4,165.17,1.32645,0,0,0.615661,0.788011,300,100,1,0,'',0),
(735409271,188140,571,3537,0,'0',0,0,0,-1,4050.21,6850.03,166.414,-1.64061,0,0,-0.731354,0.681998,300,100,1,0,'',0),
(735409272,188140,571,3537,0,'0',0,0,0,-1,3983.08,6858.61,155.935,-1.01229,0,0,-0.484809,0.87462,300,100,1,0,'',0),
(735409273,188140,571,3537,0,'0',0,0,0,-1,4023.24,6787.96,166.058,1.83259,0,0,0.793352,0.608764,300,100,1,0,'',0),
(735409274,188140,571,3537,0,'0',0,0,0,-1,4007.14,6855.68,163.987,-1.81514,0,0,-0.78801,0.615662,300,100,1,0,'',0),
(735409275,188140,571,3537,0,'0',0,0,0,-1,3953.37,6887.9,165.726,2.75761,0,0,0.981626,0.190814,300,100,1,0,'',0),
(735409276,188140,571,3537,0,'0',0,0,0,-1,4047.25,6805.08,169.009,1.15192,0,0,0.54464,0.83867,300,100,1,0,'',0),
(735409277,188140,571,3537,0,'0',0,0,0,-1,3952.1,6856.75,154.379,-2.47837,0,0,-0.945519,0.325567,300,100,1,0,'',0),
(735409278,188140,571,3537,0,'0',0,0,0,-1,3854.43,6648.31,151.582,-1.32645,0,0,-0.615661,0.788011,300,100,1,0,'',0),
(735409279,188140,571,3537,0,'0',0,0,0,-1,4069.97,6792.42,170.503,-1.27409,0,0,-0.594823,0.803857,300,100,1,0,'',0),
(735409280,188140,571,3537,0,'0',0,0,0,-1,3873.87,6697.41,150.756,3.05433,0,0,0.999048,0.0436174,300,100,1,0,'',0),
(735409281,188140,571,3537,0,'0',0,0,0,-1,3919.93,6853.24,156.741,1.43117,0,0,0.656059,0.75471,300,100,1,0,'',0),
(735409282,188140,571,3537,0,'0',0,0,0,-1,3843.67,6756.07,147.669,1.67551,0,0,0.743143,0.669133,300,100,1,0,'',0),
(735409283,188140,571,3537,0,'0',0,0,0,-1,3804.08,6715.11,150.681,0.698132,0,0,0.34202,0.939693,300,100,1,0,'',0),
(735409284,188140,571,3537,0,'0',0,0,0,-1,4016.49,6818.89,166.733,3.01941,0,0,0.998134,0.0610534,300,100,1,0,'',0),
(735409285,188140,571,3537,0,'0',0,0,0,-1,3676.29,6941.89,159.802,2.58308,0,0,0.961261,0.275641,300,100,1,0,'',0),
(735409286,188140,571,3537,0,'0',0,0,0,-1,3750.36,6909.54,163.118,-1.09956,0,0,-0.5225,0.852639,300,100,1,0,'',0),
(735409287,188140,571,3537,0,'0',0,0,0,-1,4050.48,6763.71,168.206,-2.82743,0,0,-0.987688,0.156436,300,100,1,0,'',0),
(735409288,188140,571,3537,0,'0',0,0,0,-1,3650.61,6903.97,161.405,-0.593412,0,0,-0.292372,0.956305,300,100,1,0,'',0),
(735409289,188140,571,3537,0,'0',0,0,0,-1,3610.09,6946,172.088,1.48353,0,0,0.67559,0.737277,300,100,1,0,'',0),
(735409290,188140,571,3537,0,'0',0,0,0,-1,3686.3,6901.34,155.615,1.93731,0,0,0.824125,0.566409,300,100,1,0,'',0),
(735409291,188140,571,3537,0,'0',0,0,0,-1,3781.73,7123.95,164.772,2.19912,0,0,0.891008,0.453988,300,100,1,0,'',0),
(735409292,188140,571,3537,0,'0',0,0,0,-1,3786.69,6875.65,159.6,2.23402,0,0,0.898794,0.438372,300,100,1,0,'',0);

-- Coldarra Geological Monitors (Reading the Meters 11900): ours 15-74 yd off; TDB (= AC) spots, two of each of the last three as in TDB.
UPDATE `gameobject` SET `position_x`=3803.97,`position_y`=6938.72,`position_z`=107.795,`orientation`=0.034906,`rotation0`=0,`rotation1`=0,`rotation2`=0.0174521,`rotation3`=0.999848 WHERE `guid`=44587;
UPDATE `gameobject` SET `position_x`=3550.88,`position_y`=6942.12,`position_z`=174.011,`orientation`=0.698132,`rotation0`=0,`rotation1`=0,`rotation2`=0.34202,`rotation3`=0.939693 WHERE `guid`=44586;
DELETE FROM `gameobject` WHERE `guid`=735409293;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`isActive`,`ScriptName`,`VerifiedBuild`) VALUES
(735409293,188101,571,3537,0,'0',0,0,0,-1,3556.06,6909.94,174.043,0.017452,0,0,0.00872589,0.999962,300,100,1,0,'',0);
UPDATE `gameobject` SET `position_x`=4107.4,`position_y`=6742.06,`position_z`=172.122,`orientation`=2.84488,`rotation0`=0,`rotation1`=0,`rotation2`=0.989015,`rotation3`=0.147813 WHERE `guid`=44588;
DELETE FROM `gameobject` WHERE `guid`=735409294;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`isActive`,`ScriptName`,`VerifiedBuild`) VALUES
(735409294,188102,571,3537,0,'0',0,0,0,-1,4122.35,6769.54,172,0.767944,0,0,0.374606,0.927184,300,100,1,0,'',0);
UPDATE `gameobject` SET `position_x`=3997.89,`position_y`=7266.8,`position_z`=178.765,`orientation`=-0.017452,`rotation0`=0,`rotation1`=0,`rotation2`=-0.00872589,`rotation3`=0.999962 WHERE `guid`=44589;
DELETE FROM `gameobject` WHERE `guid`=735409295;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`isActive`,`ScriptName`,`VerifiedBuild`) VALUES
(735409295,188103,571,3537,0,'0',0,0,0,-1,3967.21,7282.14,178.788,0.471238,0,0,0.233445,0.97237,300,100,1,0,'',0);

-- Wine Crate (In Wine, Truth 11603): 31 yd off, to TDB's (= AC) spot.
UPDATE `gameobject` SET `position_x`=2373.8,`position_y`=5002.74,`position_z`=-37.3344,`orientation`=-2.56563,`rotation0`=0,`rotation1`=0,`rotation2`=-0.958819,`rotation3`=0.284017 WHERE `guid`=44546;

-- Warsong Banner (Plan B 11658): a second banner 140 yd from TDB's only one, outside the quest area.
DELETE FROM `gameobject` WHERE `guid`=44374 AND `id`=187577;

-- Shake-n-Quake 5000 (Deploy the Shake-n-Quake! 11723): the control unit's event summons it and gives the
-- credit (event 17084). A dump copy (TDB and AC have none) stood at the sinkhole with a made-up "talk to
-- me for credit" row. Copy removed; the summoned one gets AzerothCore's script (walks to the hole,
-- shakes, leaves after 30 s). TDB has no script for it.
DELETE FROM `creature` WHERE `guid`=117306 AND `id`=25794;
DELETE FROM `creature_addon` WHERE `guid`=117306;
DELETE FROM `smart_scripts` WHERE `entryorguid`=25794 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25794,0,0,1,54,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shake-n-Quake 5000 - On Just Summoned - Set Run Off'),
(25794,0,1,0,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,3496.31,4539.46,-12.9751,4.49483,'Shake-n-Quake 5000 - On Just Summoned - Move To Position'),
(25794,0,2,0,1,0,100,1,30000,30000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shake-n-Quake 5000 - Out of Combat - Despawn Instant (No Repeat)'),
(25794,0,3,0,34,0,100,0,8,1,0,0,0,'',17,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shake-n-Quake 5000 - On Reached Point 1 - Set Emote State 35');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25794 AND `ScriptName`='';
