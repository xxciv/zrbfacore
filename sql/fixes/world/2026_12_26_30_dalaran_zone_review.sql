-- World fixes: Dalaran zone review (zone 4395, map 571), 2026-12-26
-- Reference: TDB 8.3.7. Same rules as the earlier zone reviews: critters and wild battle pets are never touched;
-- spawns linked to events, pools, phases or scripts are kept. Quest rule (Four, 2026-11-20): quest givers are never
-- removed, and a quest target or quest-loot mob never drops below the TDB count; quest mobs only lose spawns down to
-- 3x the quest count (or the TDB count, if higher), stacked copies first.
-- Mining nodes are in 2026_12_26_31; template fixes in 2026_12_26_32. Herald handles quest data (drop rates, chains, gossip).
-- Safe to run twice.
-- 2. extra creatures (each TDB spawn keeps its nearest match; unmatched extras of a quest mob only go down to 3x the quest count or the TDB count, whichever is higher; friendly NPCs only lose copies standing on top of another): 3 (Dalaran Citizen 2, Vern 1)
DELETE FROM `creature` WHERE `guid` IN (
109001,109002,112406);
DELETE FROM `creature_addon` WHERE `guid` IN (
109001,109002,112406);
-- 3. static copies of NPCs that TDB 8.3.7 never spawns (spawns that neither TDB 8.3.7 nor AzerothCore has: Alliance/Horde-faction adventurers and Gold/Green duelists that attacked players of the other faction (Danric the Bold, Drool, Tabitha, Juwanamana and others), Dalaran Visitors hovering mid-air over Krasus' Landing, the heroic-daily boss images all stacked in the Violet Hold square (the image bunny summons one), Children's Week orphans, Brann Bronzebeard, laundry 'Wants' bunnies, firework guys, toys and pets (Crashin' Thrashin' Robot, Fetch Ball, Puzzle Box, Hootie, Mekgineer's Chopper), and Cataclysm elemental-invasion NPCs and elementals wrongly tied to Midsummer, Brewfest, Love is in the Air and Wintergrasp events; plus 5 of the 6 Minigob Manabonk copies): 90 (Dalaran Visitor 10, Minigob Manabonk 5, Green Paladin 5, Danric the Bold 4, Wolvar Orphan 3, Surging Elemental 2, Raging Fire Elemental 2, Pat's Firework Guy - BLUE 2, Pat's Firework Cluster Guy (BLUE) 2, Steamwheedle Shyster 2, Juwanamana 1, World Trigger (Not Floating) 1, Arelas Brightstar 1, Garl Grimgrizzle 1, Felcaster Virim 1, Linzi Redgrin 1, The Amazing Zanzo 1, Hunaka Greenhoof 1, Narestel Palestar 1, Drog Skullbreaker 1, Halga Steelbarrow 1, Dak'hal the Black 1, Donavan Bale 1, Seiren 1, Ley-Guardian Eregos Image 1, Battered Brewer 1, Battered Brewmaster 1, Gold Shaman 1, Kat Sunflower 1, Furious Water Elemental 1, Drool 1, Wants Shirts 1, Wants Pants 1, Wants Unmentionables 1, Patchwerk Image 1, Gold Priest 1, Green Priest 1, Archmage Rheaume 1, Malygos Image 1, Razorscale Image 1, Noth the Plaguebringer Image 1, Sartharion Image 1, Flame Leviathan Image 1, XT-002 Deconstructor Image 1, Sunreaver Agent 1, Brann Bronzebeard 1, Lord Jaraxxus Image 1, Lord Marrowgar Image 1, Mekgineer's Chopper 1, Instructor Razuvious Image 1, Oracle Orphan 1, Ignis the Furnace Master Image 1, Wants Water 1, Pat's Firework Cluster Guy (ELUNE) 1, Pet Toy - Fetch Ball 1, Anub'Rekhan Image 1, Soul Mirror Effect (DND) 1, Earthen Ring Scout 1, Earthen Ring Pathfinder 1, Crashin' Thrashin' Robot 1, Puzzle Box of Yogg-Saron 1, Tabitha 1, Hootie 1).
DELETE FROM `creature` WHERE `guid` IN (
48865,48869,54462,54527,54528,54531,54532,75734,87279,87284,87286,87288,88634,88636,88638,88639,88640,88641,88642,88643,88644,88645,88648,98344,104461,104997,108935,108988,110100,114089,114090,114091,115913,115974,115975,115976,115995,128279,128284,128286,
138003,141261,141262,141937,141938,292922,292929,292930,292972,292973,292974,304334,304342,306462,307832,308092,308416,308441,308477,310949,311377,311490,315778,315779,315780,315781,316933,316934,352262,352265,352267,352309,352316,352317,355088,355202,355203,355204,355205,356521,
357467,357510,357511,369139,370525,370526,371061,371091,372905,300004444);
DELETE FROM `creature_addon` WHERE `guid` IN (
48865,48869,54462,54527,54528,54531,54532,75734,87279,87284,87286,87288,88634,88636,88638,88639,88640,88641,88642,88643,88644,88645,88648,98344,104461,104997,108935,108988,110100,114089,114090,114091,115913,115974,115975,115976,115995,128279,128284,128286,
138003,141261,141262,141937,141938,292922,292929,292930,292972,292973,292974,304334,304342,306462,307832,308092,308416,308441,308477,310949,311377,311490,315778,315779,315780,315781,316933,316934,352262,352265,352267,352309,352316,352317,355088,355202,355203,355204,355205,356521,
357467,357510,357511,369139,370525,370526,371061,371091,372905,300004444);
-- 4. TDB spawns we were missing (entries we spawn fewer of than TDB; spots with none of ours nearby): 26 (Human Commoner 4, Blood Elf Commoner 4, Lunar Festival Emissary 3, Cosmetic Clockwork Robot (Blue) 3, Pat's Snowcloud Guy 2, Cosmetic Clockwork Robot (Red) 2, Horde Warbringer 1, Invisible Stalker (Floating) 1, Sunreaver Guardian Mage 1, Warmage Silva 1, Mendez Nightshadow 1, Isle of Conquest Envoy 1, Argent Peacekeeper 1, Nargle Lashcord 1)
DELETE FROM `creature` WHERE `guid` BETWEEN 735407000 AND 735407025;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 735407000 AND 735407025;
DELETE FROM `game_event_creature` WHERE `guid` BETWEEN 735407000 AND 735407025;
DELETE FROM `creature_formations` WHERE `memberGUID` BETWEEN 735407000 AND 735407025 OR `leaderGUID` BETWEEN 735407000 AND 735407025;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735407000,15350,571,4395,4395,'0',0,0,0,-1,0,1,5952.73,569.548,660.57,4.57276,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407001,15730,571,4395,4739,'0',0,0,0,-1,0,0,5824.78,642.554,652.614,2.51327,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407002,15730,571,4395,4739,'0',0,0,0,-1,0,0,5824.46,643.644,653.052,1.5708,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407003,15892,571,4395,4739,'0',0,0,0,-1,0,0,5825.6,642.92,647.877,3.10669,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407004,15892,571,4395,4601,'0',0,0,0,-1,0,0,5820.26,646.17,647.852,5.23599,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407005,15892,571,4395,4739,'0',0,0,0,-1,0,0,5819.78,639.332,647.913,1.02974,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407006,18927,571,4395,4613,'0',0,0,0,-1,0,0,5740.71,686.122,643.896,3.82227,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407007,18927,571,4395,4613,'0',0,0,0,-1,0,0,5739.36,684.622,644.191,0.872665,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407008,18927,571,4395,4568,'0',0,0,0,-1,0,0,5664.37,668.047,652.051,4.90438,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407009,18927,571,4395,4568,'0',0,0,0,-1,0,0,5664.31,666.273,652.064,1.39626,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407010,19169,571,4395,4616,'0',0,0,0,-1,0,0,5899.1,530.898,641.056,1.67552,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407011,19169,571,4395,4616,'0',0,0,0,-1,0,0,5899.04,532.766,640.979,4.90438,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407012,19169,571,4395,4613,'0',0,0,0,-1,0,0,5942.95,629.234,650.668,1.5708,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407013,19169,571,4395,4613,'0',0,0,0,-1,0,0,5943.17,630.894,650.666,4.90438,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407014,23033,571,4395,4395,'0',0,0,0,-1,0,0,5911.71,461.986,640.792,3.4383,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407015,29255,571,4395,4395,'0',0,0,0,-1,0,0,5990.72,549.154,660.573,3.36848,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407016,29784,571,4395,4395,'0',0,0,0,-1,0,0,5818.87,683.306,647.382,1.98968,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407017,29784,571,4395,4395,'0',0,0,0,-1,0,0,5818.88,683.316,649.715,2.49582,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407018,29784,571,4395,4395,'0',0,0,0,-1,0,0,5818.08,682.313,649.715,2.54818,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407019,29785,571,4395,4395,'0',0,0,0,-1,0,0,5818.48,682.809,649.715,2.47837,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407020,29785,571,4395,4395,'0',0,0,0,-1,0,0,5818.07,682.313,647.382,2.86234,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407021,32725,571,4395,4560,'0',0,0,0,-1,0,1,5819.6,775.184,661.362,3.42337,300,5,0,1,0,2,0,0,0,0,0,'',0),
(735407022,32747,571,4395,4613,'0',0,0,0,-1,0,0,5760.57,654.782,618.598,3.9105,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407023,34951,571,4395,4601,'0',0,0,0,-1,0,0,5915.16,564.112,639.693,2.18166,120,0,0,1,0,0,0,0,0,0,0,'',0),
(735407024,35587,571,4395,4560,'0',0,0,0,-1,0,1,5789.31,545.59,688.708,0.85701,180,5,0,1,0,1,0,0,0,0,0,'',0),
(735407025,54653,571,4395,4570,'0',0,0,0,-1,0,0,5753.74,585.414,615.052,0,120,0,0,1,0,0,0,0,0,0,0,'',0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(735407021,1159570,0,0,0,0,0,0,0,0,''),
(735407025,0,0,0,256,0,0,0,0,0,'18950');
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES (2,735407001),(2,735407002),(7,735407003),(7,735407004),(7,735407005),(1,735407006),(2,735407006),(7,735407006),(9,735407006),(12,735407006),(24,735407006),(26,735407006),(50,735407006),(51,735407006),(1,735407007),(2,735407007),(7,735407007),(9,735407007),(12,735407007),(24,735407007),(26,735407007),(50,735407007),(51,735407007),(1,735407009),(2,735407009),(7,735407009),(9,735407009),(12,735407009),(24,735407009),(26,735407009),(50,735407009),(51,735407009),(1,735407008),(2,735407008),(7,735407008),(9,735407008),(12,735407008),(24,735407008),(26,735407008),(50,735407008),(51,735407008),(1,735407012),(2,735407012),(7,735407012),(9,735407012),(12,735407012),(24,735407012),(26,735407012),(50,735407012),(51,735407012),(1,735407013),(2,735407013),(7,735407013),(9,735407013),(12,735407013),(24,735407013),(26,735407013),(50,735407013),(51,735407013),(1,735407011),(2,735407011),(7,735407011),(9,735407011),(12,735407011),(24,735407011),(26,735407011),(50,735407011),(51,735407011),(1,735407010),(2,735407010),(7,735407010),(9,735407010),(12,735407010),(24,735407010),(26,735407010),(50,735407010),(51,735407010),(54,735407023);
-- 5. TDB patrol paths for 13 spawns that stood still or wandered (Apollo 1, Vinsun 1, Bartram Haller 1, Apprentice Nelphi 1, Dark Ranger Vorel 1, Hahna Moonscrest 1, Summoner Nolric 1, Afsaneh Asrar 1, Vern 1, Dalaran Citizen 1, Archmage John Nicholas 1, Geffon the Unruly 1, Mendez Nightshadow 1); the paths have the same points as TDB, only the link was missing. Each starts at the TDB spot.
UPDATE `creature` SET `position_x`=5774,`position_y`=745.96,`position_z`=641.418,`spawndist`=0,`MovementType`=2 WHERE `guid`=87277;
UPDATE `creature` SET `position_x`=5931.62,`position_y`=562.128,`position_z`=639.687,`spawndist`=0,`MovementType`=2 WHERE `guid`=292915;
UPDATE `creature` SET `position_x`=5718.13,`position_y`=600.287,`position_z`=648.582,`spawndist`=0,`MovementType`=2 WHERE `guid`=98249;
UPDATE `creature` SET `position_x`=5689.76,`position_y`=671.083,`position_z`=646.08,`spawndist`=0,`MovementType`=2 WHERE `guid`=83272;
UPDATE `creature` SET `position_x`=5915.75,`position_y`=626.745,`position_z`=645.996,`spawndist`=0,`MovementType`=2 WHERE `guid`=78178;
UPDATE `creature` SET `position_x`=5931.92,`position_y`=576.922,`position_z`=639.693,`spawndist`=0,`MovementType`=2 WHERE `guid`=292918;
UPDATE `creature` SET `position_x`=5708.96,`position_y`=731.13,`position_z`=641.87,`spawndist`=0,`MovementType`=2 WHERE `guid`=292909;
UPDATE `creature` SET `position_x`=5837.25,`position_y`=634.072,`position_z`=656.735,`spawndist`=0,`MovementType`=2 WHERE `guid`=109028;
UPDATE `creature` SET `position_x`=5856.26,`position_y`=589.199,`position_z`=608.38,`spawndist`=0,`MovementType`=2 WHERE `guid`=112410;
UPDATE `creature` SET `position_x`=5733.49,`position_y`=779.375,`position_z`=641.692,`spawndist`=0,`MovementType`=2 WHERE `guid`=112405;
UPDATE `creature` SET `position_x`=5857.7,`position_y`=843.58,`position_z`=843.771,`spawndist`=0,`MovementType`=2 WHERE `guid`=108989;
UPDATE `creature` SET `position_x`=5929.33,`position_y`=570.919,`position_z`=609.758,`spawndist`=0,`MovementType`=2 WHERE `guid`=108980;
UPDATE `creature` SET `position_x`=5822.81,`position_y`=744.402,`position_z`=623.063,`spawndist`=0,`MovementType`=2 WHERE `guid`=112352;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (87277,1026850,1) ON DUPLICATE KEY UPDATE `path_id`=1026850;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (292915,3713300,1) ON DUPLICATE KEY UPDATE `path_id`=3713300;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (98249,1013560,1) ON DUPLICATE KEY UPDATE `path_id`=1013560;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (83272,1012360,1) ON DUPLICATE KEY UPDATE `path_id`=1012360;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (78178,1336490,1) ON DUPLICATE KEY UPDATE `path_id`=1336490;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (292918,3713270,1) ON DUPLICATE KEY UPDATE `path_id`=3713270;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (292909,3713370,1) ON DUPLICATE KEY UPDATE `path_id`=3713370;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (109028,1105110,1) ON DUPLICATE KEY UPDATE `path_id`=1105110;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (112410,1128620,1) ON DUPLICATE KEY UPDATE `path_id`=1128620;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (112405,1143300,1) ON DUPLICATE KEY UPDATE `path_id`=1143300;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (108989,2035250,1) ON DUPLICATE KEY UPDATE `path_id`=2035250;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (108980,1180640,1) ON DUPLICATE KEY UPDATE `path_id`=1180640;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (112352,1181760,1) ON DUPLICATE KEY UPDATE `path_id`=1181760;
-- 6. wander set to TDB on 15 spawns (matched spawn by spawn, or the setting TDB uses for nearly every spawn of that entry here)
UPDATE `creature` SET `spawndist`=0,`MovementType`=0 WHERE `guid` IN (
87276,87281,87282);
UPDATE `creature` SET `spawndist`=5,`MovementType`=1 WHERE `guid` IN (
108944,108945,112208,112261,112277,112278,112280,112281,112485,112486,112493,136675);
-- 7. 3 spawns floating or sunk on the TDB spot (most sat 1 yard too high): height set to TDB (Hagatha Moorehead 1, Northrend Daily Dungeon Image Bunny 1, [DND] Cosmetic Book 1)
UPDATE `creature` SET `position_x`=5760.49,`position_y`=740.967,`position_z`=642.511 WHERE `guid`=98350;
UPDATE `creature` SET `position_x`=5704.95,`position_y`=584.538,`position_z`=653.622 WHERE `guid`=108946;
UPDATE `creature` SET `position_x`=5863.02,`position_y`=706.473,`position_z`=651.657 WHERE `guid`=112208;
-- 8. stand state, emote and mount set to TDB on 13 spawns (Susana Averoy 1, Spirit Healer 1, Paymaster Alstein 1, Imindril Spearsong 1, Orland Schaeffer 1, Awilo Lon'gomba 1, Summoner Nolric 1, Scout Nisstina 1, Frozo the Renowned 1, Armored Brown Bear 1, Armored Snowy Gryphon 1, Wounded Dalaran Protector 1, Wounded Dalaran Watcher 1)
UPDATE `creature_addon` SET `mount`=0,`bytes1`=8,`emote`=0,`auras`='' WHERE `guid`=95101;
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (89877,0,65536,1,0,'9036 10848') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=65536,`emote`=0,`auras`='9036 10848';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (95141,0,8,1,0,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=8,`emote`=0,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (95138,0,0,1,0,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=0,`emote`=0,`auras`='';
UPDATE `creature_addon` SET `mount`=0,`bytes1`=0,`emote`=69,`auras`='' WHERE `guid`=95136;
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (95997,0,0,1,28,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=0,`emote`=28,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (292909,28917,0,1,0,'') ON DUPLICATE KEY UPDATE `mount`=28917,`bytes1`=0,`emote`=0,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (98225,0,1,1,0,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=1,`emote`=0,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (137997,31837,0,1,0,'') ON DUPLICATE KEY UPDATE `mount`=31837,`bytes1`=0,`emote`=0,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (115910,0,65536,1,0,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=65536,`emote`=0,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (115912,0,65536,1,0,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=65536,`emote`=0,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (98253,0,7,1,0,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=7,`emote`=0,`auras`='';
INSERT INTO `creature_addon` (`guid`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (98252,0,7,1,0,'') ON DUPLICATE KEY UPDATE `mount`=0,`bytes1`=7,`emote`=0,`auras`='';
-- 10. formations whose leader guid is an unrelated creature in another zone or dungeon (dump guid reuse): 1 follower (Sebastian Bower 127648); dropped (TDB has no leader for it)
DELETE FROM `creature_formations` WHERE `memberGUID` IN (127648);
-- check
SELECT COUNT(*) AS `zone_creatures` FROM `creature` WHERE `map`=571 AND `zoneId`=4395;
