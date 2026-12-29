-- Violet Hold Guards 30659 outside the Violet Hold in Dalaran (Northrend) lay dead:
-- the dump's template addon carries Permanent Feign Death 29266, which TDB 8.3.7 doesn't.
-- Four 2026-12-26: they should all stand guard or patrol.
-- The 5 guards in Legion's Violet Hold (map 1544) keep their own per-spawn aura.
UPDATE `creature_template_addon` SET `auras`='' WHERE `entry`=30659;

-- Two guards sat down (stand state 1) while holding a weapon stance; TDB has them standing.
-- 98345 stood in TDB's stance-guard spot (114314) but walked TDB's patrol, and 98348 stood
-- still at the far end of that patrol. Now 98345 holds the stance spot and 98348 walks the patrol.
UPDATE `creature` SET `position_x`=5689.03,`position_y`=508.278,`position_z`=652.763,`orientation`=5.35816,
  `spawndist`=0,`MovementType`=0 WHERE `guid`=98345 AND `id`=30659;
UPDATE `creature_addon` SET `path_id`=0,`bytes1`=0,`emote`=333 WHERE `guid`=98345;
UPDATE `creature_addon` SET `bytes1`=0 WHERE `guid`=98346;
UPDATE `creature` SET `position_x`=5686,`position_y`=508.123,`position_z`=652.678,`orientation`=2,
  `spawndist`=0,`MovementType`=2 WHERE `guid`=98348 AND `id`=30659;
DELETE FROM `creature_addon` WHERE `guid`=98348;
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES (98348,735000319,0,1,0,'');

SELECT
  (SELECT COUNT(*) FROM `creature` c LEFT JOIN `creature_addon` a ON a.`guid`=c.`guid`
     JOIN `creature_template_addon` t ON t.`entry`=c.`id`
     WHERE c.`id`=30659 AND c.`map`=571 AND (COALESCE(a.`auras`,t.`auras`) LIKE '%29266%' OR COALESCE(a.`bytes1`,t.`bytes1`)<>0)) AS dalaran_guards_down,
  (SELECT COUNT(*) FROM `creature` WHERE `id`=30659 AND `map`=571 AND `MovementType`=2) AS dalaran_guard_patrols;
