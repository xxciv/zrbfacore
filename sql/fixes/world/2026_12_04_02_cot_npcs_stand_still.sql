-- zrbfacore: Caverns of Time, named NPCs wandered (Four, 2026-12-04: "and Zaladormu wanders").
-- BFA gives these Caverns of Time spawns random movement (3 yards); AzerothCore has them all standing still:
-- Zaladormu (19934), Nozari (19933 and 20131), Custodian of Time (19950), the seven Wardens of Time (19951) and
-- the Children's Week trigger (22872). The flying Time Watchers keep wandering (they do in AzerothCore too).
UPDATE `creature` SET `MovementType` = 0, `spawndist` = 0
WHERE `guid` IN (274382, 274381, 274378, 274557, 274372, 274373, 274731, 274770, 274808, 274815, 274816, 274362)
  AND `id` IN (19934, 19933, 20131, 19950, 19951, 22872);

SELECT CONCAT('Cavern NPCs wandering ', (SELECT COUNT(*) FROM `creature`
    WHERE `guid` IN (274382, 274381, 274378, 274557, 274372, 274373, 274731, 274770, 274808, 274815, 274816, 274362) AND `MovementType` <> 0)) AS `check`;
