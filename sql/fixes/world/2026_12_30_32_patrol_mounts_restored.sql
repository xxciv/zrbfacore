-- Patrollers that lost their mount when the zone reviews linked them to TDB paths.
-- A spawn's creature_addon row replaces the template addon completely; the path link wrote mount 0, so the
-- template mount was dropped. TDB 8.3.7's own addon for the same path has the mount.
--   Dragonmaw Skybreaker 22274 (guid 77633, Dragonmaw Base Camp, Shadowmoon): flew around with no drake.
--   Dragonmaw Transporter 23188 (guid 125894, Shadowmoon).
--   Shattrath City Peacekeeper 19687 (guids 72479, 72508): walked their routes without the elekk.
-- Safe to run twice; touches only these rows and only while mount is 0.
UPDATE `creature_addon` SET `mount`=20684 WHERE `guid`=77633 AND `mount`=0 AND `guid` IN (SELECT `guid` FROM `creature` WHERE `id`=22274);
UPDATE `creature_addon` SET `mount`=16314 WHERE `guid`=125894 AND `mount`=0 AND `guid` IN (SELECT `guid` FROM `creature` WHERE `id`=23188);
UPDATE `creature_addon` SET `mount`=17063 WHERE `guid` IN (72479,72508) AND `mount`=0 AND `guid` IN (SELECT `guid` FROM `creature` WHERE `id`=19687);
SELECT COUNT(*) AS `patrollers_on_foot` FROM `creature_addon` WHERE `guid` IN (77633,125894,72479,72508) AND `mount`=0;
