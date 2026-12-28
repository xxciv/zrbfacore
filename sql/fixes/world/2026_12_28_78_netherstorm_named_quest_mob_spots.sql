-- Netherstorm named quest mobs (single spawn) that the dump moved off the spot TDB and AzerothCore agree on
-- (directive check 23, single-spawn pass after Four's Daellis Dawnstrike report). Moved to the TDB/AC spot,
-- TDB/AC movement, 5 min respawn. Cragskaar and Rhonsus get their TDB patrol paths (already in our waypoint_data).
-- Spellreaver Marathelle: TDB says MovementType 2 with no path, AzerothCore 0 -> standing (AC).
UPDATE `creature` SET `position_x`=2406.91, `position_y`=2604.9,  `position_z`=134.775, `orientation`=5.6486,  `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=58107 AND `id`=19593; -- Spellbinder Maryana (27 yd off)
UPDATE `creature` SET `position_x`=3330.86, `position_y`=2657.39, `position_z`=156.611, `orientation`=1.65806, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=81084 AND `id`=19738; -- Doomclaw (101 yd off)
UPDATE `creature` SET `position_x`=2597.55, `position_y`=2371.1,  `position_z`=109.488, `orientation`=1.73776, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=58038 AND `id`=19926; -- Spellreaver Marathelle (51 yd off)
UPDATE `creature` SET `position_x`=4672.65, `position_y`=2833.64, `position_z`=119.721, `orientation`=2.08893, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=76844 AND `id`=20202; -- Cragskaar (179 yd off)
UPDATE `creature` SET `position_x`=2288.35, `position_y`=2051.09, `position_z`=69.9698, `orientation`=1.8877,  `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=57880 AND `id`=20410; -- Rhonsus (46 yd off)
UPDATE `creature` SET `position_x`=4473.89, `position_y`=3468.09, `position_z`=176.885, `orientation`=2.42184, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=75561 AND `id`=20800; -- Forgemaster Morug (60 yd off)
DELETE FROM `creature_addon` WHERE `guid` IN (76844,57880);
INSERT INTO `creature_addon` (`guid`,`path_id`) VALUES (76844,718060),(57880,723800);

SELECT 'netherstorm_named_spots' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE (`guid`,`id`) IN ((58107,19593),(81084,19738),(58038,19926),(76844,20202),(57880,20410),(75561,20800)) AND `spawntimesecs`=300 AND `spawndist`=0) AS `moved`,
 (SELECT COUNT(*) FROM `creature_addon` WHERE `guid` IN (76844,57880) AND `path_id` IN (718060,723800)) AS `paths`,
 (SELECT COUNT(*) FROM `waypoint_data` WHERE `id` IN (718060,723800)) AS `path_points`;
