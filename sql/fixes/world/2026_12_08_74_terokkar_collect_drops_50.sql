-- Terokkar Forest collect quests (Four's rule, 2026-12-11): every quest item farmed from common mobs drops
-- at 50%; below that the player farms too long and outlevels the zone. An item whose only source is one
-- unique named mob drops at 100%. Rows under 0.5% (strays on unrelated mobs) are left alone. Natural rates
-- above 50% on named mobs (Urdak, Ayit, Okrek, Luanga feathers) and the Bone Sifters are not lowered.
--  Strange Energy 9968: Vicious Teromoth Sample 24279 (80% from _73) -> 50%; Teromoth Sample 25672 stays 50%
--  Timber Worg Tails 10016 (25807): Timber Worg 11%, Alpha 23%, Ironjaw 3.5% -> 50%
--  Vestments of the Wolf Spirit 10018 (25812): Timber Worg 24%, Alpha 14% -> 50%
--  Rather Be Fishin' 10037 (Pristine Shimmerscale Eel 25891): 39% -> 50%
--  A Personal Favor 10112 (27861): Skithian Windripper 20%, Dreadhawk 18% -> 50%
--  Cabal Orders 10880 (31707): Cabal Skirmisher/Spell-weaver/Initiate ~4% -> 50%
--  The Outcast's Plight / More Feathers / Plucking Plumes (25719): 10 arakkoa/bird mobs 37-44% -> 50%
--  World of Shadows / More Shadow Dust (32388): Skettis mobs + talonpriests 37-45% -> 50%
--  Shattrath quests farmed in Terokkar (added 2026-12-11, QuestSortID is Shattrath so the first scan missed them):
--   Strained Supplies 10017 / More Venom Sacs 10019 (Dreadfang Venom Sac 25802): Dreadfang Lurker/Widow 34% -> 50%
--   Voren'thal's Visions 10024 / More Basilisk Eyes 10025 (Dampscale Basilisk Eye 25744): Dampscale Basilisk,
--   Dampscale Devourer, Ironspine Petrifier, Stonegazer 33-37% -> 50%
--   Not changed: Aldor/Scryer rep tokens (Marks of Kil'jaeden/Sargeras, Firewing Signets) and Runecloth.
--  Quest drops that are not objectives (quest ItemDrop items, added 2026-12-11):
--   Missing Friends 10852 (Veil Skith Prison Key 31655): Skithian Dreadhawk 13%, Windripper 14% (TDB 33%) -> 50%
--   Discovering Your Roots 11520 / 11521 (34255): Razorthorn Flayer 31% -> 50%
--   Revenge is Tasty 11377 (cooking daily, 33838): Monstrous Kaliri 28% -> 50%
--  Unique single-source drops -> 100%: Torgos's Head 25852 (Torgos), Hai'shulud 31826,
--  the four Skettis descendants' tokens 32715-32718. (Ironjaw's Pelt and Ishaal's Almanac: 100% in _71.)
UPDATE `creature_loot_template` SET `Chance`=50
 WHERE `Item` IN (25807,25812,25891,27861,31707,25719,32388,25672,25802,25744,31655,34255,33838) AND `Chance`>=0.5 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=18437 AND `Item`=24279;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=18707 AND `Item`=25852;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=22038 AND `Item`=31826;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE (`Entry`,`Item`) IN ((23161,32715),(23163,32716),(23165,32717),(23162,32718));
SELECT `Item`,`Entry`,`Chance` FROM `creature_loot_template`
 WHERE `Item` IN (31655,34255,33838,25802,25744,24279,25672,25807,25812,25891,27861,31707,25719,32388,25852,31826,32715,32716,32717,32718) AND `Chance`>=0.5
 ORDER BY `Item`,`Entry`;
