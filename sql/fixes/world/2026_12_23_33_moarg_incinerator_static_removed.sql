-- Blade's Edge: the dump's lone static Mo'arg Incinerator (23354, guid 318185, 2979 7125 by the Wrath Hound camp)
-- removed. Neither TDB 8.3.7 nor AzerothCore spawns it (both script it as a summon that turns hostile to all on
-- spawn); no quest uses it. Static, it charged on aggro and Sundering Cleaved for ~4k at once (Four, 2026-12-23).
-- Safe to run twice.

DELETE FROM creature_addon WHERE guid = 318185;
DELETE FROM creature WHERE guid = 318185 AND id = 23354;

SELECT COUNT(*) AS moarg_incinerator_spawns FROM creature WHERE id = 23354;
