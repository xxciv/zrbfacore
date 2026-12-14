-- Northrend starts at 68 instead of 58 (Four, 2026-12-13: "push the content closer to the original leveling window, 70-80").
-- In 8.3 Northrend shares Outland's 58-80 window. This moves Northrend's quests and mobs 10 levels up, so each zone
-- starts where it did in Wrath:
--   Borean Tundra, Howling Fjord 58 -> 68; Dragonblight 61 -> 71; Grizzly Hills 63 -> 73; Zul'Drak 64 -> 74;
--   Sholazar Basin 66 -> 76; Storm Peaks, Icecrown, Crystalsong, Wintergrasp, Hrothgar's Landing 67 -> 77.
-- Dungeons: tools/bfa/northrend-level-shift.patch (DungeonFinder.NorthrendLevelShift). The world map's zone label
-- still says 58-80 (client data).
-- Safe to run twice: values already moved are outside the ranges matched below.
-- Revert: quests MinLevel - 10 where QuestSortID in the zones and MinLevel 68-77; mobs LevelScalingMin back to 58.

-- 1) quests in the Northrend zones that scale to the player (QuestLevel -1): minimum level + 10
UPDATE `quest_template` SET `MinLevel` = `MinLevel` + 10
WHERE `QuestSortID` IN (3537, 495, 65, 394, 66, 3711, 67, 210, 2817, 4197, 4742, 4395)
  AND `QuestLevel` = -1 AND `MinLevel` BETWEEN 58 AND 67;
SELECT ROW_COUNT() AS `northrend quests moved`;

-- 2) mobs spawned only in Northrend (map 571) that scale from 58-67 up to 80+: they start at their zone's level
--    (the lowest zone they are spawned in); Dalaran and the rest of the continent 68
UPDATE `creature_template_scaling` s
JOIN (SELECT `id`, MIN(CASE `zoneId`
        WHEN 3537 THEN 68 WHEN 495 THEN 68 WHEN 65 THEN 71 WHEN 394 THEN 73 WHEN 66 THEN 74 WHEN 3711 THEN 76
        WHEN 67 THEN 77 WHEN 210 THEN 77 WHEN 2817 THEN 77 WHEN 4197 THEN 77 WHEN 4742 THEN 77 ELSE 68 END) AS `lvl`
      FROM `creature` WHERE `map` = 571 GROUP BY `id`) z ON z.`id` = s.`Entry`
LEFT JOIN (SELECT DISTINCT `id` FROM `creature` WHERE `map` <> 571) o ON o.`id` = s.`Entry`
SET s.`LevelScalingMin` = z.`lvl`
WHERE o.`id` IS NULL AND s.`DifficultyID` = 0 AND s.`LevelScalingMin` BETWEEN 58 AND 67 AND s.`LevelScalingMax` >= 80;
SELECT ROW_COUNT() AS `northrend mobs moved`;
