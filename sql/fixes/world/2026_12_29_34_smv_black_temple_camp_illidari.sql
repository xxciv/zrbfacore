-- Shadowmoon Valley: 30 static Illidari attackers removed from the Sha'tar camp below the Black Temple
-- (14 Illidari Ravagers 22857, 12 Shadowhoof Assassins 22858, 4 Illidari Succubi 22860, guids 306407-306438).
-- TDB 8.3.7 and AzerothCore spawn none of them there; they had no script and stood in a heap among
-- Anchorite Caalen, Fyra Dawnstar and the Vindicators. Xi'ri's army (A Distraction for Akama) summons its own.
-- Safe to run twice.
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 306407 AND 306438 AND `guid` IN (SELECT `guid` FROM `creature` WHERE `id` IN (22857,22858,22860));
DELETE FROM `creature` WHERE `guid` BETWEEN 306407 AND 306438 AND `id` IN (22857,22858,22860);
SELECT COUNT(*) AS `camp_illidari` FROM `creature` WHERE `id` IN (22857,22858,22860) AND SQRT(POW(`position_x`+3567,2)+POW(`position_y`-567,2))<70;
