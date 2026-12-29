-- Shadowmoon Valley: 13 static "Shadowmoon Valley Wildlife" 21978 spawns removed (Legion Hold felboar field).
-- 21978 is the kill-credit entry for A Grunt's Work... 10702 / Put On Yer Kneepads... 10703 ("kill 20").
-- Felboar 21878, Scorchshell Pincer 21864, Vilewing Chimaera 21879 and Shadow Serpent 23020 give it via KillCredit1.
-- TDB 8.3.7 and AzerothCore spawn none; the dump had them as a separate felboar-looking mob.
-- Safe to run twice.
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `creature` WHERE `id`=21978);
DELETE FROM `creature` WHERE `id`=21978 AND `guid` BETWEEN 77986 AND 77998;
SELECT COUNT(*) AS `wildlife_spawns` FROM `creature` WHERE `id`=21978;
SELECT COUNT(*) AS `credit_givers` FROM `creature_template` WHERE `entry` IN (21864,21878,21879,23020) AND `KillCredit1`=21978;
