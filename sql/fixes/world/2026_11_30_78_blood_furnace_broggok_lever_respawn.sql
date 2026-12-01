-- The Blood Furnace (map 542): Broggok's lever comes back after a wipe, 2026-11-30.
--
-- Found (Four, 2026-11-30): "if you die, there's no resetting the event because the lever never comes back".
-- The Cell Door Lever (181982, guid 40065) is a one-use lever: after use it despawns for its respawn time, 600 s.
-- On a wipe the instance script asks the lever to respawn, but it only keeps the lever's first object; once that has
-- despawned the call finds nothing, so the lever stayed gone for the full ten minutes.
-- Changed: respawn time 10 s, so the lever is back shortly after every pull. Pulling it again while the event runs
-- or after Broggok is dead does nothing (the script checks the encounter state).
-- Undo: UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `guid` = 40065;

UPDATE `gameobject` SET `spawntimesecs` = 10 WHERE `guid` = 40065 AND `id` = 181982;

-- Check: expect lever respawn 10
SELECT CONCAT('Lever respawn ', (SELECT `spawntimesecs` FROM `gameobject` WHERE `guid` = 40065)) AS `check`;
