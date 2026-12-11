-- Terokkar Forest collect quests: every "collect X from mobs" drop at least 50% (Four's rule, 2026-12-11:
-- below 50% the player farms too long and outlevels the zone). Rows under 0.5% (strays on unrelated mobs)
-- are left alone. Where TDB 8.3.7 is higher than 50%, TDB's rate is used.
--  Timber Worg Tails 10016 (25807): Timber Worg 11%, Alpha 23%, Ironjaw 3.5% -> 50%
--  Vestments of the Wolf Spirit 10018 (25812): Timber Worg 24%, Alpha 14% -> 80% (TDB)
--  Rather Be Fishin' 10037 (Pristine Shimmerscale Eel 25891): 39% -> 80% (TDB)
--  A Personal Favor 10112 (27861): Skithian Windripper 20%, Dreadhawk 18% -> 50%
--  Cabal Orders 10880 (31707): Cabal Skirmisher/Spell-weaver/Initiate ~4% (TDB 25%) -> 50%
--  The Outcast's Plight / More Feathers / Plucking Plumes (25719): 13 arakkoa/bird mobs 37-44% -> 50%
--  World of Shadows / More Shadow Dust (32388): Skettis mobs + talonpriests 37-45% -> 50%
UPDATE `creature_loot_template` SET `Chance`=50
 WHERE `Item` IN (25807,27861,31707,25719,32388) AND `Chance`>=0.5 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=80
 WHERE `Item` IN (25812,25891) AND `Chance`>=0.5 AND `Chance`<80;
SELECT `Item`,`Entry`,`Chance` FROM `creature_loot_template`
 WHERE `Item` IN (25807,25812,25891,27861,31707,25719,32388) AND `Chance`>=0.5 ORDER BY `Item`,`Entry`;
