-- World fixes: the Exodar Worker running into the Portal to Darnassus (2026-11-30)
-- Four: "Random 'Worker' running in place against the Portal to Darnassus" (by Edirah, the mage trainer).
-- Found: that Worker (18800, guid 735400154) is ours: 2026_11_14_32 added it as "TDB's walking Worker", but its spawn and
--   path come from an older TDB (build 25549). Its first waypoint is 3 yards from the Portal to Darnassus (207996), which
--   came later, so it walks into the portal. TDB 8.3.7 and 12.1 have no Worker there and none walking (7 standing).
-- Changed: that Worker, its addon and its path removed.
-- Safe to run twice.

DELETE FROM `creature` WHERE `guid`=735400154 AND `id`=18800;
DELETE FROM `creature_addon` WHERE `guid`=735400154;
DELETE FROM `waypoint_data` WHERE `id`=735400154;

-- Summary: expect 0 and 0
SELECT (SELECT COUNT(*) FROM `creature` WHERE `guid`=735400154) AS `worker`, (SELECT COUNT(*) FROM `waypoint_data` WHERE `id`=735400154) AS `path_points`;
