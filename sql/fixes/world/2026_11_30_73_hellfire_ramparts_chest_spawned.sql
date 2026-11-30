-- Hellfire Ramparts (map 543): the Reinforced Fel Iron Chest is there from the start, 2026-11-30.
--
-- Found (Four, 2026-11-30): Vazruden and Nazan dead, no chest. Both chests (40114 normal, 26314 heroic) had
-- spawntimesecs -43200: a negative respawn time means "spawned despawned", waiting for a script to respawn it.
-- The instance script never respawns it; it only makes the chest selectable once Vazruden and Nazan are dead
-- (the chest template is not selectable until then). AzerothCore spawns it normally (86400). Same here.
-- Undo: UPDATE `gameobject` SET `spawntimesecs` = -43200 WHERE `guid` IN (40114,26314);

UPDATE `gameobject` SET `spawntimesecs` = 86400 WHERE `guid` IN (40114,26314) AND `id` IN (185168,185169);

-- Check: expect chests spawned 2
SELECT CONCAT('Chests spawned ', (SELECT COUNT(*) FROM `gameobject` WHERE `guid` IN (40114,26314) AND `spawntimesecs` > 0)) AS `check`;
