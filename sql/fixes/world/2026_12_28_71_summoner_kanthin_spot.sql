-- Summoner Kanthin's Prize (10209, Netherstorm): Summoner Kanthin 19657 (guid 57688) stood ~150 yd south-east of
-- his quest map area, by the Manaforge Duro pipes. TDB and AzerothCore agree on his spot inside the area
-- (3011.39, 2290.22). Moved there, with their 5 min respawn.
UPDATE `creature` SET `position_x`=3011.39, `position_y`=2290.22, `position_z`=160.905, `orientation`=5.90908,
  `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=57688 AND `id`=19657;

SELECT 'summoner_kanthin' AS `check`, COUNT(*) AS `at_tdb_spot` FROM `creature`
 WHERE `guid`=57688 AND `id`=19657 AND ABS(`position_x`-3011.39)<1 AND ABS(`position_y`-2290.22)<1;
