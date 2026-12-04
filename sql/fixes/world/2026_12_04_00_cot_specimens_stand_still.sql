-- zrbfacore: Caverns of Time (Tanaris), the captured "Specimen" creatures slid around with no animation (Four,
-- 2026-12-04: "two crocolisk looking NPC that have zero animations - they just slide around", then "Looks like its
-- the same for all the NPCs around here. Same near The Culling of Stratholme").
-- Cause: every Specimen (jaguars, crocolisks, tarantulas, wisps, Tarren Mill peasants, Lordaeron watchmen,
-- sentries and footmen, Stratholme citizens, residents and children, the cat, the Imprisoned Infinite
-- Dragonspawn) carries Time Stop (34712: frozen in time, animations stopped), but BFA gives them random movement
-- (MovementType 1, 3 yards), so the frozen models drift across the floor. AzerothCore has them standing still.
-- Here: every creature whose spawn or template addon carries Time Stop stands still (71 spawns, all on map 1);
-- the aura stays.
UPDATE `creature` c
LEFT JOIN `creature_addon` a ON a.`guid` = c.`guid`
LEFT JOIN `creature_template_addon` ta ON ta.`entry` = c.`id`
SET c.`MovementType` = 0, c.`spawndist` = 0
WHERE CONCAT(' ', COALESCE(a.`auras`, ta.`auras`, ''), ' ') LIKE '% 34712 %';

SELECT CONCAT('Time-stopped creatures wandering ', (SELECT COUNT(*) FROM `creature` c
    LEFT JOIN `creature_addon` a ON a.`guid` = c.`guid` LEFT JOIN `creature_template_addon` ta ON ta.`entry` = c.`id`
    WHERE CONCAT(' ', COALESCE(a.`auras`, ta.`auras`, ''), ' ') LIKE '% 34712 %' AND (c.`MovementType` <> 0 OR c.`spawndist` <> 0)),
  ', standing ', (SELECT COUNT(*) FROM `creature` c
    LEFT JOIN `creature_addon` a ON a.`guid` = c.`guid` LEFT JOIN `creature_template_addon` ta ON ta.`entry` = c.`id`
    WHERE CONCAT(' ', COALESCE(a.`auras`, ta.`auras`, ''), ' ') LIKE '% 34712 %' AND c.`MovementType` = 0)) AS `check`;
