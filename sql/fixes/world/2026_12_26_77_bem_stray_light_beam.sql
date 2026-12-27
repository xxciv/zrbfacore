-- Herald 2026-12-26: stray Aura Trap Yellow Tall (185579) in Blade's Edge, guid 69667 (2426.89, 5374.94).
-- Dump-only: TDB 8.3.7 has no spawn of 185579 at all (TDB 12.1 only on Quel'Danas), and no quest,
-- script or event uses it. It stands among ore nodes as a lone beam of light (Four, 2026-12-26).
DELETE FROM `gameobject` WHERE `guid`=69667 AND `id`=185579;
DELETE FROM `game_event_gameobject` WHERE `guid`=69667;
SELECT 'stray_beam_left' AS `check`, COUNT(*) AS n FROM `gameobject` WHERE `guid`=69667;
