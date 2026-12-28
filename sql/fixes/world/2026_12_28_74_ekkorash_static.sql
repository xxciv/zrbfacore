-- The Archmage's Staff (10173, Netherstorm): our dump had a permanent Ekkorash the Inquisitor 19493 (guid 314112) at
-- the Arklon Ruins brazier. TDB and AzerothCore have no spawn: Conjuring Powder 29207 (quest start item) casts
-- Summon Ekkorash 34992 at the Arklon Brazier 184143 (present), and event 13008 summons him for 6 min. Same kind
-- of leftover as the Image of Commander Sarannis (2026_12_28_73). Static removed; his loot (Archmage's Staff
-- pieces 28292, 100%) stays on the template.
DELETE FROM `creature_addon` WHERE `guid`=314112;
DELETE FROM `creature` WHERE `guid`=314112 AND `id`=19493;

SELECT 'ekkorash' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=19493) AS `static_ekkorash`,
 (SELECT COUNT(*) FROM `event_scripts` WHERE `id`=13008 AND `command`=10 AND `datalong`=19493) AS `summon_rows`,
 (SELECT COUNT(*) FROM `gameobject` WHERE `id`=184143) AS `braziers`;
