-- Terokkar Forest, Skettis: remove the Mountain Shardlings (22390)
--
-- Found (Four, 2026-12-12): Mountain Shardlings stand around Skettis (e.g. guid 78391 at -3760.48 3690.17).
-- They were summoned by the Mountain Colossus (21844) as it lost health; both were removed when Skettis
-- became a questing area in 2.1. TDB 8.3.7 spawns neither; the dump has 6 static Shardlings (no Colossus).
-- They are no quest target and drop no quest item; none is in a pool, formation, event or guid script.
-- Revert: re-import guids 78384, 78387, 78389, 78390, 78391, 78397 from the dump.

DELETE FROM `creature_addon` WHERE `guid` IN (78384, 78387, 78389, 78390, 78391, 78397);
DELETE FROM `creature` WHERE `guid` IN (78384, 78387, 78389, 78390, 78391, 78397) AND `id` = 22390;

SELECT COUNT(*) AS `shardlings_left` FROM `creature` WHERE `id` = 22390;
