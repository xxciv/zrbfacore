-- World: Winter Veil achievements for one player (Four's call, 2026-12-15: "Solo versions (custom)")
-- Needs tools/bfa/winter-veil-solo.patch and 2026_12_15_22_winter_veil_scripts.sql. All spawns only during
-- Winter Veil (game_event 2). Custom entries 9510001-9510012, guids 975100001-975100015.
--
-- Let It Snow: ten "Snowflake Volunteers" in the Ironforge Commons, north of Greatfather Winter, one per
--   race/class combo of the achievement (subname says which). winter-veil-solo.patch makes each count as a
--   player of that race and class, so a Handful of Snowflakes on each one completes the achievement.
-- A Frosty Shake: a Dancing Snowman (Snowman aura 21848) next to the Wondervolt in Dalaran (Northrend).
--   Use the Winter Veil Disguise Kit there, target the snowman, /dance.
-- Crashin' & Thrashin': four Practice Racers wander around the Commons. Slam into them with your
--   Crashin' Thrashin' Racer; each crash counts (25 needed) and the racer comes back after 15 seconds.
-- With a Little Helper from My Friends needs no spawns: kills of Horde NPCs (non-grey) as a Little Helper
--   count, in the patch.
-- Safe to run twice.

DELETE FROM `creature_template` WHERE `entry` BETWEEN 9510001 AND 9510012;
DELETE FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9510001 AND 9510012;
DELETE FROM `creature_equip_template` WHERE `CreatureID` BETWEEN 9510001 AND 9510012;
DELETE FROM `creature_template_addon` WHERE `entry` BETWEEN 9510001 AND 9510012;
DELETE FROM `game_event_creature` WHERE `guid` BETWEEN 975100001 AND 975100015;
DELETE FROM `creature` WHERE `guid` BETWEEN 975100001 AND 975100015;

-- Templates: copies of Winter Reveler (15760), friendly to everyone, no gossip, no AI.
DROP TEMPORARY TABLE IF EXISTS `zr_tmp_wv`;
CREATE TEMPORARY TABLE `zr_tmp_wv` AS SELECT * FROM `creature_template` WHERE `entry`=15760;
UPDATE `zr_tmp_wv` SET `entry`=9510001, `name`='Snowflake Volunteer', `subname`='Orc Death Knight', `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510002, `name`='Snowflake Volunteer', `subname`='Human Warrior', `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510003, `name`='Snowflake Volunteer', `subname`='Tauren Shaman', `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510004, `name`='Snowflake Volunteer', `subname`='Night Elf Druid', `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510005, `name`='Snowflake Volunteer', `subname`='Undead Rogue', `unit_class`=4;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510006, `name`='Snowflake Volunteer', `subname`='Troll Hunter', `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510007, `name`='Snowflake Volunteer', `subname`='Gnome Mage', `unit_class`=8;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510008, `name`='Snowflake Volunteer', `subname`='Dwarf Paladin', `unit_class`=2;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510009, `name`='Snowflake Volunteer', `subname`='Blood Elf Warlock', `unit_class`=8;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510010, `name`='Snowflake Volunteer', `subname`='Draenei Priest', `unit_class`=2;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510011, `name`='Dancing Snowman', `subname`='Winter Veil', `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
UPDATE `zr_tmp_wv` SET `entry`=9510012, `name`='Practice Racer', `subname`='Crashin'' Thrashin''', `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
DROP TEMPORARY TABLE `zr_tmp_wv`;
UPDATE `creature_template` SET `minlevel`=60, `maxlevel`=60, `faction`=35, `npcflag`=0, `gossip_menu_id`=0, `unit_flags`=0, `flags_extra`=2, `AIName`='', `ScriptName`='', `lootid`=0 WHERE `entry` BETWEEN 9510001 AND 9510012;
UPDATE `creature_template` SET `speed_walk`=1.2, `speed_run`=1.6, `type`=9 WHERE `entry`=9510012; -- racers: mechanical, a bit quicker

INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(9510001,0,25999,1,1,0),
(9510002,0,1504,1,1,0),
(9510003,0,34642,1,1,0),
(9510004,0,2261,1,1,0),
(9510005,0,2659,1,1,0),
(9510006,0,34219,1,1,0),
(9510007,0,3108,1,1,0),
(9510008,0,3087,1,1,0),
(9510009,0,16800,1,1,0),
(9510010,0,17247,1,1,0),
(9510011,0,13730,1,1,0),
(9510012,0,25332,1,1,0);

INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES
(9510001,1,38707,0,0,0,0,0,0,0,0,0),
(9510002,1,12890,0,0,0,0,0,0,0,0,0),
(9510004,1,5600,0,0,0,0,0,0,0,0,0),
(9510005,1,10619,0,0,10616,0,0,0,0,0,0),
(9510006,1,3433,0,0,0,0,0,19993,0,0,0),
(9510007,1,1907,0,0,0,0,0,0,0,0,0),
(9510008,1,5495,0,0,0,0,0,0,0,0,0);

INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(9510011,0,0,0,0,0,0,0,0,0,'21848');

INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(975100001,9510001,0,1537,5719,'0',0,0,0,-1,0,1,-4935.00,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100002,9510002,0,1537,5719,'0',0,0,0,-1,0,1,-4932.50,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100003,9510003,0,1537,5719,'0',0,0,0,-1,0,0,-4930.00,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100004,9510004,0,1537,5719,'0',0,0,0,-1,0,1,-4927.50,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100005,9510005,0,1537,5719,'0',0,0,0,-1,0,1,-4925.00,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100006,9510006,0,1537,5719,'0',0,0,0,-1,0,1,-4922.50,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100007,9510007,0,1537,5719,'0',0,0,0,-1,0,1,-4920.00,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100008,9510008,0,1537,5719,'0',0,0,0,-1,0,1,-4917.50,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100009,9510009,0,1537,5719,'0',0,0,0,-1,0,0,-4915.00,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100010,9510010,0,1537,5719,'0',0,0,0,-1,0,0,-4912.50,-966.50,501.55,4.712,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100011,9510011,571,4395,4739,'0',0,0,0,-1,0,0,5821.80,640.30,647.91,0.5,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100012,9510012,0,1537,5719,'0',0,0,0,-1,0,0,-4928.00,-990.00,501.60,0,15,4,0,0,0,1,0,0,0,0,0,'',0),
(975100013,9510012,0,1537,5719,'0',0,0,0,-1,0,0,-4904.00,-990.00,501.60,0,15,4,0,0,0,1,0,0,0,0,0,'',0),
(975100014,9510012,0,1537,5719,'0',0,0,0,-1,0,0,-4936.00,-980.00,501.60,0,15,4,0,0,0,1,0,0,0,0,0,'',0),
(975100015,9510012,0,1537,5719,'0',0,0,0,-1,0,0,-4897.00,-981.00,501.60,0,15,4,0,0,0,1,0,0,0,0,0,'',0);

INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
(2,975100001),(2,975100002),(2,975100003),(2,975100004),(2,975100005),(2,975100006),(2,975100007),(2,975100008),(2,975100009),(2,975100010),(2,975100011),(2,975100012),(2,975100013),(2,975100014),(2,975100015);
