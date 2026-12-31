-- Picking Up Some Power Converters 10584 (Four 2026-12-18).
-- 1) Power Converter 184906 (goober, Data10 37264 summons the Electromental): Data5 (consumable) was 0,
--    so the core gave it GO_FLAG_NODESPAWN and the same converter could be used forever.
--    Consumable: it despawns once used and comes back after its spawntimesecs (180 s).
UPDATE `gameobject_template` SET `Data5`=1 WHERE `entry`=184906 AND `type`=10;
-- 2) 10 static Encased Electromentals 21731 in a ring around Toshley's Station. 21731 is the kill-credit
--    entry (Electromental 21729 gives it with SAI action 33 on death after the Magneto Collector hit);
--    TDB 8.3.7 has no spawns of it. No quest starter/ender, pool, addon or guid SAI on these guids.
DELETE FROM `creature` WHERE `id`=21731 AND `guid` BETWEEN 372345 AND 372354;
