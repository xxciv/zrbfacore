-- Shadowmoon Valley: the 13 "Shadowmoon Valley Wildlife" 21978 spawns by Legion Hold become Felboars 21878.
-- 21978 is only the kill-credit entry for A Grunt's Work... 10702 / Put On Yer Kneepads... 10703 ("kill 20");
-- Felboar, Scorchshell Pincer, Vilewing Chimaera and Shadow Serpent give it via KillCredit1.
-- TDB 8.3.7 has a Felboar on each of these 13 spots (wander 5); AzerothCore spawns no 21978.
-- Safe to run twice.
UPDATE `creature` SET `id`=21878,`MovementType`=1,`spawndist`=5 WHERE `id`=21978 AND `guid` BETWEEN 77986 AND 77998;
SELECT COUNT(*) AS `wildlife_spawns` FROM `creature` WHERE `id`=21978;
SELECT COUNT(*) AS `converted_felboars` FROM `creature` WHERE `id`=21878 AND `guid` BETWEEN 77986 AND 77998;
