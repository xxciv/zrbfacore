-- Stopping the Spread 9874 (Nagrand), Herald 2026-12-13.
-- Found (Four): some Sunspring Villager corpses were already burning before being torched
-- (e.g. guid 69811). The dump holds 10 static Fire (Small) 182211 objects sitting exactly on
-- villager corpse spots: sniffed copies of the fire a player's Liquid Fire leaves behind.
-- TDB 8.3.7 has none there. Not tied to any quest, script, pool or event: removed.
DELETE FROM `gameobject` WHERE `id`=182211 AND `guid` BETWEEN 183186 AND 183195;
DELETE FROM `gameobject_addon` WHERE `guid` BETWEEN 183186 AND 183195;
