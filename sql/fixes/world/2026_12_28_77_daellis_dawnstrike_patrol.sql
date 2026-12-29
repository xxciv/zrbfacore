-- Down With Daellis (10223, Netherstorm): Master Daellis Dawnstrike 19705 (guid 57679) stood still ~50 yd south-east
-- of his quest map marker (2971, 2406). TDB and AzerothCore agree: he starts at 2988.31, 2357.27 and patrols path
-- 702980 north to the marker and back (already in our waypoint_data). Moved, path set, 5 min respawn; his dump
-- ready-bow emote state dropped (TDB 0) so he doesn't walk in it.
UPDATE `creature` SET `position_x`=2988.31, `position_y`=2357.27, `position_z`=155.24, `orientation`=5.6643,
  `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=57679 AND `id`=19705;
DELETE FROM `creature_addon` WHERE `guid`=57679;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes2`) VALUES (57679,702980,4098);

SELECT 'daellis' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `guid`=57679 AND `MovementType`=2 AND ABS(`position_x`-2988.31)<1) AS `at_tdb_start`,
 (SELECT `path_id` FROM `creature_addon` WHERE `guid`=57679) AS `path`,
 (SELECT COUNT(*) FROM `waypoint_data` WHERE `id`=702980) AS `path_points`;
