-- Shadowmoon Valley: standing NPCs sunk into the floor.
-- TDB 8.3.7 has these 0.4-1 yd lower than the raw dump and AzerothCore; the zone review took TDB's height.
-- Earthmender Sophurus uses Four's .npc move spot; the rest take AzerothCore's height.
-- Safe to run twice (plain UPDATE by guid + entry).
UPDATE `creature` SET `position_z`=111.937767 WHERE `guid`=74093 AND `id`=21937; -- Earthmender Sophurus (Four's in-game spot)
UPDATE `creature` SET `position_z`=61.9615 WHERE `guid`=73012 AND `id`=19355; -- Shadowmoon Peon
UPDATE `creature` SET `position_z`=120.909 WHERE `guid`=84151 AND `id`=22084; -- Shadowmoon Chosen
UPDATE `creature` SET `position_z`=79.9009 WHERE `guid`=735405495 AND `id`=22016; -- Eclipsion Soldier
UPDATE `creature` SET `position_z`=149.04 WHERE `guid`=735405499 AND `id`=22016; -- Eclipsion Soldier
UPDATE `creature` SET `position_z`=104.419 WHERE `guid`=735405584 AND `id`=22082; -- Shadowmoon Slayer
UPDATE `creature` SET `position_z`=55.0818 WHERE `guid`=735405691 AND `id`=22252; -- Dragonmaw Peon
UPDATE `creature` SET `position_z`=73.0686 WHERE `guid`=735405692 AND `id`=22252; -- Dragonmaw Peon
UPDATE `creature` SET `position_z`=54.2841 WHERE `guid`=735405700 AND `id`=22252; -- Dragonmaw Peon
UPDATE `creature` SET `position_z`=58.6942 WHERE `guid`=735405701 AND `id`=22252; -- Dragonmaw Peon
UPDATE `creature` SET `position_z`=70.0891 WHERE `guid`=735405715 AND `id`=22252; -- Dragonmaw Peon
SELECT COUNT(*) AS `raised` FROM `creature` c JOIN (
  SELECT 74093 AS g, 111.937767 AS z
  UNION ALL SELECT 73012 AS g, 61.9615 AS z
  UNION ALL SELECT 84151 AS g, 120.909 AS z
  UNION ALL SELECT 735405495 AS g, 79.9009 AS z
  UNION ALL SELECT 735405499 AS g, 149.04 AS z
  UNION ALL SELECT 735405584 AS g, 104.419 AS z
  UNION ALL SELECT 735405691 AS g, 55.0818 AS z
  UNION ALL SELECT 735405692 AS g, 73.0686 AS z
  UNION ALL SELECT 735405700 AS g, 54.2841 AS z
  UNION ALL SELECT 735405701 AS g, 58.6942 AS z
  UNION ALL SELECT 735405715 AS g, 70.0891 AS z
) t ON c.`guid`=t.g AND ABS(c.`position_z`-t.z)<0.01;
