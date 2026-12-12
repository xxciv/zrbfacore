-- Terokkar Forest, Derelict Caravan: the Massive Treasure Chest for The Dread Relic (10877) beside the beam
--
-- Found (Four, 2026-12-12): the chest stands off to the side, about 33 yards from the green pillar of
-- light (Terokkar Forest - Derelict Caravan - Quest - Chest Opened 185221, guid 103119) it should sit in.
-- TDB 8.3.7 has the chest (its guid 26109) at -3750.31 4711.77 -17.3205, inside the beam; the dump has
-- it (guid 39556) at -3748.43 4745.0 -19.5233. Moved to TDB's spot and facing. Nothing else changes.
-- Revert: UPDATE `gameobject` SET `position_x` = -3748.43, `position_y` = 4745, `position_z` = -19.5233, `orientation` = 1.61537,
--   `rotation2` = 0.722689, `rotation3` = 0.691173 WHERE `guid` = 39556;

UPDATE `gameobject` SET `position_x` = -3750.31, `position_y` = 4711.77, `position_z` = -17.3205,
    `orientation` = -2.54818, `rotation0` = 0, `rotation1` = 0, `rotation2` = -0.956305, `rotation3` = 0.292372
WHERE `guid` = 39556 AND `id` = 185220;

SELECT `position_x`, `position_y`, `position_z` FROM `gameobject` WHERE `guid` = 39556;
