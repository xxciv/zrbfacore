-- Terokkar Forest, Skettis: remove three stray Skyguard Aces (23377) on a mountainside
--
-- Found (Four, 2026-12-12): three Skyguard Aces stand on the slopes above Skettis (guids 308413-308415, around
-- -3570 3466 at 352-363 height), two of them with a nether ray mount display (21156, 21158) but standing still.
-- TDB 8.3.7 spawns no Skyguard Ace anywhere and no script summons one; the dump's three are static, with no
-- quest, pool, formation, event or script tied to them.
-- Revert: re-import guids 308413, 308414, 308415 and the creature_addon rows of 308414, 308415 from the dump.

DELETE FROM `creature_addon` WHERE `guid` IN (308413, 308414, 308415);
DELETE FROM `creature` WHERE `guid` IN (308413, 308414, 308415) AND `id` = 23377;

SELECT COUNT(*) AS `aces_left` FROM `creature` WHERE `id` = 23377;
