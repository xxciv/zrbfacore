-- The Steamvault (map 545): Main Chambers Door, 2026-12-16.
--
-- Found (Four, 2026-12-16): Warlord Kalithresh could be reached without the access panels. The Main Chambers Door
-- (183049) was missing (Pandaria too); TDB 8.3.7 spawns it in front of his chamber. It was left out in the first
-- pass because the panels kept their use as a SPECIAL boss state, which is not saved: after a server restart mid
-- run the door could never open. steamvault-main-chambers-door.patch keeps the panel use apart from the boss
-- state, so after a restart the panels can simply be used again.
-- Needs steamvault-main-chambers-door.patch (without it the door still opens, but a restart between the panels
-- and the door can lock it).
--
-- Safe to run again.
-- Undo: DELETE FROM `gameobject` WHERE `guid` = 376500;

DELETE FROM `gameobject` WHERE `guid` = 376500;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `isActive`, `ScriptName`, `VerifiedBuild`) VALUES
(376500, 183049, 545, 0, 0, '1,2', 0, 0, 0, -1, -95.5584, -437.625, 4.94624, 3.14159, 0, 0, 1, 0.00000126759, 180, 100, 1, 0, '', 0); -- Main Chambers Door (TDB 32708)

SELECT CONCAT('main chambers doors ', (SELECT COUNT(*) FROM `gameobject` WHERE `map` = 545 AND `id` = 183049),
    ', panels ', (SELECT COUNT(*) FROM `gameobject` WHERE `map` = 545 AND `id` IN (184125, 184126))) AS `check`;
