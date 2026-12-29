-- Dalaran (Northrend) follow-up from Four's walk.
-- 1. Argent Peacekeepers 35587: the dump has two mounted flyers hanging still
--    40 yards above Krasus' Landing (77232, 136675). TDB 8.3.7 has none there; its two
--    hover over the city centre (78186, 78187). 78187 was added by the zone review
--    (735407024), so 77232 moves to 78186's spot and drifts like TDB, and 136675 goes.
UPDATE `creature` SET `position_x`=5790.81,`position_y`=538.849,`position_z`=691.181,`orientation`=0.885988,
  `spawndist`=5,`MovementType`=1 WHERE `guid`=77232 AND `id`=35587;
DELETE FROM `creature_addon` WHERE `guid`=136675;
DELETE FROM `creature` WHERE `guid`=136675 AND `id`=35587;

-- 2. Pentarus' Portal to Sholazar Basin 190488: Archmage Pentarus opens it in the air
--    for 19 seconds when he sends a player on the Flight to Sholazar (action list
--    2816000, same in TDB and AzerothCore). TDB has no fixed spawn; the dump kept one
--    hanging over Krasus' Landing all the time.
DELETE FROM `gameobject_addon` WHERE `guid`=6659;
DELETE FROM `gameobject` WHERE `guid`=6659 AND `id`=190488;

SELECT
  (SELECT COUNT(*) FROM `creature` WHERE `id`=35587 AND `map`=571) AS peacekeepers,
  (SELECT COUNT(*) FROM `gameobject` WHERE `id`=190488) AS static_sholazar_portals;
