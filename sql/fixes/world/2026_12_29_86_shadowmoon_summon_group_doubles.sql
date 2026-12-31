-- Shadowmoon Valley: summon groups listed twice (Wayfarer's find, A Distraction for Akama).
-- Our creature_summon_groups has every TDB row twice for these summoners, so each summon-group action brought
-- double the creatures: Xi'ri's Sha'tar army and the Illidari it fights (A Distraction for Akama 10985), Akama's
-- group (21700), the Shadowmoon Valley Invisible Trigger (Tiny) 21310 group, and Earthmender Torlok (21024).
-- Each group is replaced by TDB 8.3.7's rows (same rows, once). Safe to run twice.

DELETE FROM `creature_summon_groups` WHERE `summonerId`=18528 AND `summonerType`=0 AND `groupId`=0;
INSERT INTO `creature_summon_groups` (`summonerId`,`summonerType`,`groupId`,`entry`,`position_x`,`position_y`,`position_z`,`orientation`,`summonType`,`summonTime`) VALUES
(18528,0,0,22990,-3557.78,624.186,6.24485,4.68726,3,300000),
(18528,0,0,22989,-3564,623.326,6.13419,4.68726,3,300000),
(18528,0,0,21701,-3568.96,627.467,5.47733,4.74222,3,300000),
(18528,0,0,21701,-3565.45,627.804,5.45898,4.80113,3,300000),
(18528,0,0,21701,-3561.73,628.003,5.53649,4.76578,3,300000),
(18528,0,0,21701,-3557.64,628.222,5.68113,4.76578,3,300000),
(18528,0,0,21701,-3554.04,628.414,5.85377,4.76578,3,300000),
(18528,0,0,21701,-3557.37,632.976,5.01683,4.83071,3,300000),
(18528,0,0,21701,-3561.43,632.493,4.88913,4.83071,3,300000),
(18528,0,0,21701,-3565.57,632.001,4.86239,4.83071,3,300000),
(18528,0,0,23152,-3564.02,406.373,29.6408,1.57728,3,300000),
(18528,0,0,22857,-3570.99,408.893,29.7158,1.52919,3,300000),
(18528,0,0,22857,-3556.72,409.167,29.4955,1.59988,3,300000),
(18528,0,0,22988,-3571.13,418.262,28.8463,1.55668,3,300000),
(18528,0,0,22988,-3581.75,417.808,30.3573,1.56061,3,300000),
(18528,0,0,22988,-3576.34,424.404,28.7817,1.48206,3,300000),
(18528,0,0,22988,-3568.49,427.238,28.0311,1.60987,3,300000),
(18528,0,0,22988,-3559.94,428.419,27.6976,1.64129,3,300000),
(18528,0,0,22988,-3564.92,432.02,27.4858,1.63343,3,300000);
DELETE FROM `creature_summon_groups` WHERE `summonerId`=21700 AND `summonerType`=0 AND `groupId`=0;
INSERT INTO `creature_summon_groups` (`summonerId`,`summonerType`,`groupId`,`entry`,`position_x`,`position_y`,`position_z`,`orientation`,`summonType`,`summonTime`) VALUES
(21700,0,0,21768,-3726.07,1040.51,56.0398,4.85202,1,60000),
(21700,0,0,21776,-3730.32,1041.37,56.04,4.72222,1,60000),
(21700,0,0,21776,-3722.4,1041.25,56.0398,4.72222,1,60000);
DELETE FROM `creature_summon_groups` WHERE `summonerId`=21310 AND `summonerType`=0 AND `groupId`=0;
INSERT INTO `creature_summon_groups` (`summonerId`,`summonerType`,`groupId`,`entry`,`position_x`,`position_y`,`position_z`,`orientation`,`summonType`,`summonTime`) VALUES
(21310,0,0,21685,-3600.32,1898.6,47.3654,4.92183,1,600000),
(21310,0,0,21686,-3603.86,1900.85,47.3654,4.93109,1,600000),
(21310,0,0,21687,-3597.99,1902.12,47.3654,4.84868,1,600000);
DELETE FROM `creature_summon_groups` WHERE `summonerId`=21024 AND `summonerType`=0 AND `groupId`=0;
INSERT INTO `creature_summon_groups` (`summonerId`,`summonerType`,`groupId`,`entry`,`position_x`,`position_y`,`position_z`,`orientation`,`summonType`,`summonTime`) VALUES
(21024,0,0,21129,-3604.79,1913.46,47.8023,4.95674,1,110000),
(21024,0,0,21130,-3596.97,1913.55,47.7881,4.57276,1,110000),
(21024,0,0,21131,-3612.32,1910.8,47.6241,5.55015,1,110000),
(21024,0,0,21132,-3590.55,1911.16,47.3816,4.04916,1,110000),
(21024,0,0,21071,-3590.55,1911.16,47.3816,4.04916,1,110000);
DELETE FROM `creature_summon_groups` WHERE `summonerId`=21024 AND `summonerType`=0 AND `groupId`=1;
INSERT INTO `creature_summon_groups` (`summonerId`,`summonerType`,`groupId`,`entry`,`position_x`,`position_y`,`position_z`,`orientation`,`summonType`,`summonTime`) VALUES
(21024,0,1,21738,-3587.23,1892.89,47.3237,2.19912,1,37000),
(21024,0,1,21739,-3598.68,1888.02,47.3237,1.69297,1,37000),
(21024,0,1,21740,-3605.31,1884.48,47.3237,1.309,1,37000),
(21024,0,1,21741,-3591.87,1886.82,47.3237,1.85005,1,37000);

SELECT 'smv_summon_groups' AS `check`,
 (SELECT COUNT(*) FROM `creature_summon_groups` WHERE `summonerId`=18528 AND `summonerType`=0) AS `xiri_19`,
 (SELECT COUNT(*) FROM `creature_summon_groups` WHERE `summonerId` IN (18528,21700,21310,21024) AND `summonerType`=0) AS `all_34`;
