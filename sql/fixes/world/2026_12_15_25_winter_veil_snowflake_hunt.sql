-- World: Let It Snow as a scavenger hunt in Ironforge and Orgrimmar (Four, 2026-12-15) (custom)
-- Needs 2026_12_15_23_winter_veil_solo.sql (templates 9510001-9510012) and tools/bfa/winter-veil-solo.patch.
-- Asked: "scatter them all around the city, like a scavenger game", and the same for the Horde.
-- Ironforge: the ten Snowflake Volunteers (guids 975100001-975100010) move from one row in the Commons to ten
--   spots around the ring and the districts. Orgrimmar: a second set of ten (975100016-975100025) spread over
--   the Valley of Strength, the Drag, the Cleft of Shadow and the Valleys of Spirits, Honor and Wisdom,
--   plus four Practice Racers (975100026-975100029) on the Valley of Strength floor below Greatfather Winter,
--   so Crashin' & Thrashin' works for the Horde too. Spots are the home points of the Cataclysm invasion
--   elementals / critters (open ground). Winter Veil only (game_event 2). Let It Snow is one achievement
--   for both factions, so either city's set completes it.
-- 975100017, 975100019, 975100021 and the racers 975100026-029 use the spots Four checked in game (the first
-- ones were under the floor).
-- Safe to run twice.

UPDATE `creature` SET `areaId`=5341, `position_x`=-4714.91, `position_y`=-1267.64, `position_z`=501.66, `orientation`=2.0 WHERE `guid`=975100001;
UPDATE `creature` SET `areaId`=5344, `position_x`=-4630.71, `position_y`=-979.16,  `position_z`=501.66, `orientation`=3.5 WHERE `guid`=975100002;
UPDATE `creature` SET `areaId`=5343, `position_x`=-4969.25, `position_y`=-1244.61, `position_z`=501.68, `orientation`=0.8 WHERE `guid`=975100003;
UPDATE `creature` SET `areaId`=5719, `position_x`=-4776.41, `position_y`=-883.85,  `position_z`=501.66, `orientation`=4.2 WHERE `guid`=975100004;
UPDATE `creature` SET `areaId`=5719, `position_x`=-5016.84, `position_y`=-1096.53, `position_z`=501.68, `orientation`=0.2 WHERE `guid`=975100005;
UPDATE `creature` SET `areaId`=4679, `position_x`=-4626.31, `position_y`=-1149.09, `position_z`=501.33, `orientation`=3.0 WHERE `guid`=975100006;
UPDATE `creature` SET `areaId`=1537, `position_x`=-4842.01, `position_y`=-1263.78, `position_z`=501.87, `orientation`=1.6 WHERE `guid`=975100007;
UPDATE `creature` SET `areaId`=1537, `position_x`=-4932.69, `position_y`=-855.17,  `position_z`=501.66, `orientation`=5.4 WHERE `guid`=975100008;
UPDATE `creature` SET `areaId`=1537, `position_x`=-5021.35, `position_y`=-926.01,  `position_z`=501.66, `orientation`=0.6 WHERE `guid`=975100009;
UPDATE `creature` SET `areaId`=5344, `position_x`=-4687.82, `position_y`=-909.90,  `position_z`=501.66, `orientation`=3.9 WHERE `guid`=975100010;

DELETE FROM `game_event_creature` WHERE `guid` BETWEEN 975100016 AND 975100029;
DELETE FROM `creature` WHERE `guid` BETWEEN 975100016 AND 975100029;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(975100016,9510001,1,1637,5167,'0',0,0,0,-1,0,1,1771.56,-4535.84,25.15,1.2,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100017,9510002,1,1637,5167,'0',0,0,0,-1,0,1,1905.70,-4513.14,27.51,2.5,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100018,9510003,1,1637,5166,'0',0,0,0,-1,0,0,1840.76,-4402.41,4.22,4.0,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100019,9510004,1,1637,5170,'0',0,0,0,-1,0,1,1560.85,-4438.33,13.58,1.06,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100020,9510005,1,1637,5170,'0',0,0,0,-1,0,1,1680.44,-4276.40,32.19,3.3,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100021,9510006,1,1637,1637,'0',0,0,0,-1,0,1,1400.80,-4373.49,25.45,1.67,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100022,9510007,1,1637,5169,'0',0,0,0,-1,0,1,1623.94,-4142.97,49.45,5.0,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100023,9510008,1,1637,5169,'0',0,0,0,-1,0,1,1716.70,-4035.12,51.25,4.4,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100024,9510009,1,1637,5171,'0',0,0,0,-1,0,0,1925.43,-4296.03,24.86,2.2,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100025,9510010,1,1637,5168,'0',0,0,0,-1,0,0,2006.60,-4807.41,38.06,1.7,60,0,0,0,0,0,0,0,0,0,0,'',0),
(975100026,9510012,1,1637,5170,'0',0,0,0,-1,0,0,1576.16,-4363.64,20.71,0,15,4,0,0,0,1,0,0,0,0,0,'',0),
(975100027,9510012,1,1637,5170,'0',0,0,0,-1,0,0,1590.76,-4347.41,21.12,0,15,4,0,0,0,1,0,0,0,0,0,'',0),
(975100028,9510012,1,1637,5170,'0',0,0,0,-1,0,0,1599.21,-4338.62,21.12,0,15,4,0,0,0,1,0,0,0,0,0,'',0),
(975100029,9510012,1,1637,5170,'0',0,0,0,-1,0,0,1563.94,-4382.90,16.55,0,15,4,0,0,0,1,0,0,0,0,0,'',0);
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
(2,975100016),(2,975100017),(2,975100018),(2,975100019),(2,975100020),(2,975100021),(2,975100022),
(2,975100023),(2,975100024),(2,975100025),(2,975100026),(2,975100027),(2,975100028),(2,975100029);

-- Practice Racers (9510012): the toy racer's model (display 25332, 0.2 scale) didn't show for Four in Orgrimmar
-- although the racers were spawned and alive there. Use the Crashin' Thrashin' Roller car (64945) instead.
UPDATE `creature_template_model` SET `CreatureDisplayID`=64945, `DisplayScale`=1 WHERE `CreatureID`=9510012 AND `Idx`=0;

-- Ironforge Practice Racer 975100015 wandered indoors from its spot; moved to the open spot Four picked.
UPDATE `creature` SET `position_x`=-4893.71, `position_y`=-947.04, `position_z`=501.47, `orientation`=1.19 WHERE `guid`=975100015;
