-- Shattrath Lower City: the ghostly Dark Iron Golem, and 24 boss images stacked on two spots
--
-- Found (Four, 2026-12-11): running down the ramp to Lower City, a ghostly Dark Iron Golem keeps
-- appearing and chasing the player, who has aura 88811 "CSA Area Trigger Dummy Timer Aura" from the
-- Quagmirran Image. Cause: the dump has a per-spawn SmartAI script on guid 308372 ("OOC - Dummy Aura
-- to nearby player", then "Spawn Dark Iron Golem 77167 on closest player"). That script belongs to some
-- other creature that once had this guid; here the guid is the Quagmirran Image (24419). TDB 8.3.7 has
-- no script on that guid.
--
-- The image itself is one of 24 heroic-dungeon boss images (the old TBC daily heroic display) that the
-- dump spawns unphased and without a game event on two spots in Lower City, all on top of each other.
-- TDB 8.3.7 has two: Vazruden the Herald Image and Sister of Torment Image. Ours keep those two
-- (guids 85120, 85123) and drop the other 22. None is in a pool, game event, formation or script target.
-- Revert: re-import the rows from the dump.

DELETE FROM `smart_scripts` WHERE `entryorguid` = -308372 AND `source_type` = 0;

DELETE FROM `creature` WHERE `guid` IN (304310, 304311, 306471, 306472, 306496, 307681, 307682, 307927,
    307928, 308372, 313996, 314138, 315329, 315333, 315432, 315466, 317198, 317211, 358728, 358733,
    358736, 373469)
  AND `id` IN (24411, 24413, 24414, 24415, 24419, 24420, 24421, 24422, 24423, 24424, 24425, 24426,
    24427, 24428, 24429, 24430, 24431, 24432, 24433, 24434, 24435, 24855);
DELETE FROM `creature_addon` WHERE `guid` IN (304310, 304311, 306471, 306472, 306496, 307681, 307682,
    307927, 307928, 308372, 313996, 314138, 315329, 315333, 315432, 315466, 317198, 317211, 358728,
    358733, 358736, 373469);

SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = -308372) AS `golem_script`,
       (SELECT COUNT(*) FROM `creature` c JOIN `creature_template` t ON t.`entry` = c.`id`
         WHERE c.`map` = 530 AND t.`name` LIKE '% Image' AND c.`position_x` BETWEEN -1810 AND -1780
           AND c.`position_y` BETWEEN 5140 AND 5160) AS `images_left`;
