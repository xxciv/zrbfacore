-- World fixes: Shadowmoon Valley, 2026-12-27 (Wayfarer)
-- 1. Four static Wrathstalkers 21249 stacked on one spot on the road (guids 314892-314895). TDB 8.3.7 and
--    AzerothCore spawn none, and nothing in either database summons them. Not a quest target (their
--    Mark of Sargeras drop comes from many other demons here).
-- 2. Kor'kron Wyvern Rider 21153: we had 8 (6 hovering on wander 5 above Shadowmoon Village, 2 wandering on
--    the ground). TDB 8.3.7 and AzerothCore agree on ONE rider flying the 26-point loop 742190 around the village
--    (the path was already in our waypoint_data, unused). Keep 72998, put it on TDB's spot and path.
-- Safe to run twice.
DELETE FROM `creature` WHERE `guid` IN (314892,314893,314894,314895) AND `id`=21249;
DELETE FROM `creature_addon` WHERE `guid` IN (314892,314893,314894,314895);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (-314892,-314893,-314894,-314895);

DELETE FROM `creature` WHERE `guid` IN (72917,72940,72947,72962,72969,72990,73007) AND `id`=21153;
DELETE FROM `creature_addon` WHERE `guid` IN (72917,72940,72947,72962,72969,72990,73007);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (-72917,-72940,-72947,-72962,-72969,-72990,-73007);
UPDATE `creature` SET `position_x`=-3014.28,`position_y`=2567.43,`position_z`=141.622,`orientation`=5,`spawndist`=0,`MovementType`=2 WHERE `guid`=72998 AND `id`=21153;
DELETE FROM `creature_addon` WHERE `guid`=72998;
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(72998,742190,17721,0,0,0,0,0,0,3,NULL);

-- check: wrathstalkers 0, wyvern_riders 1, rider_path 742190, path_points 26
SELECT (SELECT COUNT(*) FROM `creature` WHERE `id`=21249) AS wrathstalkers,
       (SELECT COUNT(*) FROM `creature` WHERE `id`=21153) AS wyvern_riders,
       (SELECT `path_id` FROM `creature_addon` WHERE `guid`=72998) AS rider_path,
       (SELECT COUNT(*) FROM `waypoint_data` WHERE `id`=742190) AS path_points;
