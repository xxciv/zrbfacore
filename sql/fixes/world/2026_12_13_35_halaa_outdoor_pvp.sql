-- World fixes: Halaa runs on its outdoor PvP script again (Nagrand, zone 3518), 2026-12-13
-- The dump held both towns at once: the Alliance and the Horde quartermasters, researchers, merchants and 28 guards
-- from both sides, every wyvern roost, bomb wagon and destroyed-roost object stacked on the same four spots, and a
-- second Halaa capture point. TDB 8.3.7 has none of these: OutdoorPvPNA spawns one side's town when that side takes
-- the center (SpawnNPCsForTeam / SpawnGOsForTeam) and creates its own capture point.
-- After this, Halaa starts empty and neutral; capture it with /pvp on and the controlling side's town appears.
-- Run after 2026_12_13_34. Safe to run twice.
-- 1. static town NPCs and guards of both sides (Driaan, a lone Apprentice Jewelcrafter TDB never spawns, included): 39
DELETE FROM `creature` WHERE `guid` IN (127002,317225,317226,317227,317228,317229,317230,317231,317232,317233,317234,317235,317236,317237,317238,317239,307936,307937,307938,307939,307940,307941,307942,307943,307944,307945,307946,307947,307948,317240,308454,317241,308455,317244,317243,317242,308453,308451,308452);
DELETE FROM `creature_addon` WHERE `guid` IN (127002,317225,317226,317227,317228,317229,317230,317231,317232,317233,317234,317235,317236,317237,317238,317239,307936,307937,307938,307939,307940,307941,307942,307943,307944,307945,307946,307947,307948,317240,308454,317241,308455,317244,317243,317242,308453,308451,308452);
-- 2. static roosts, bomb wagons, destroyed roosts and the extra capture point: 25
DELETE FROM `gameobject` WHERE `guid` IN (66781,66862,66863,66864,66865,44026,44027,44029,44030,44031,49061,49062,49063,49064,49068,49069,103092,103094,103096,103101,103131,7321,7322,7323,7325);
DELETE FROM `gameobject_addon` WHERE `guid` IN (66781,66862,66863,66864,66865,44026,44027,44029,44030,44031,49061,49062,49063,49064,49068,49069,103092,103094,103096,103101,103131,7321,7322,7323,7325);
-- 3. two burning Fire Bombs (182167) frozen in the town since the sniff (Four, 2026-12-13: the fire stayed after the
--    capture). They are the traps a bombing run's Fire Bomb leaves for a moment; TDB has no static ones.
DELETE FROM `gameobject` WHERE `guid` IN (49057,49058) AND `id`=182167;
DELETE FROM `gameobject_addon` WHERE `guid` IN (49057,49058);
-- check
SELECT COUNT(*) AS `halaa_fire_bombs` FROM `gameobject` WHERE `id`=182167;
SELECT COUNT(*) AS `halaa_statics` FROM `creature` WHERE `map`=530 AND `id` IN (16744,18192,18256,18816,18817,18821,18822,21474,21483,21484,21485,21487,21488);
