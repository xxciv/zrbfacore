-- Feast of Winter Veil: the 2017-2019 Winter Veil Gifts hold an Alliance and a Horde version of their toy, rolled
-- independently at sniffed shares (29/71, 53/47, 51/49), so a box could open empty (Four, 2026-12-25) or with both.
-- Now each faction always gets its own version. Faction split from Toy.db2 order (Alliance entry first; the
-- Battleship is the Alliance ship, the wooden sword set the Alliance weapons).
--   151350 Toy Weapon Set: 151349 Alliance (sword), 151348 Horde (axe)
--   162644 Toy Armor Set: 162643 Alliance, 162642 Horde
--   172224 Crashin' Thrashin': 172223 Battleship Alliance, 172222 Juggernaught Horde
DELETE FROM `item_loot_template` WHERE `Entry` IN (151350,162644,172224);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(151350,151349,0,100,0,1,0,1,1,'Winter Veil Gift 2017 - Toy Weapon Set (Alliance)'),
(151350,151348,0,100,0,1,0,1,1,'Winter Veil Gift 2017 - Toy Weapon Set (Horde)'),
(162644,162643,0,100,0,1,0,1,1,'Winter Veil Gift 2018 - Toy Armor Set (Alliance)'),
(162644,162642,0,100,0,1,0,1,1,'Winter Veil Gift 2018 - Toy Armor Set (Horde)'),
(172224,172223,0,100,0,1,0,1,1,'Winter Veil Gift 2019 - Crashin'' Thrashin'' Battleship (Alliance)'),
(172224,172222,0,100,0,1,0,1,1,'Winter Veil Gift 2019 - Crashin'' Thrashin'' Juggernaught (Horde)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=5 AND `SourceGroup` IN (151350,162644,172224);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(5,151350,151349,0,0,6,0,469,0,0,0,0,0,'','Winter Veil Gift 2017: Alliance Toy Weapon Set'),
(5,151350,151348,0,0,6,0,67,0,0,0,0,0,'','Winter Veil Gift 2017: Horde Toy Weapon Set'),
(5,162644,162643,0,0,6,0,469,0,0,0,0,0,'','Winter Veil Gift 2018: Alliance Toy Armor Set'),
(5,162644,162642,0,0,6,0,67,0,0,0,0,0,'','Winter Veil Gift 2018: Horde Toy Armor Set'),
(5,172224,172223,0,0,6,0,469,0,0,0,0,0,'','Winter Veil Gift 2019: Alliance Battleship'),
(5,172224,172222,0,0,6,0,67,0,0,0,0,0,'','Winter Veil Gift 2019: Horde Juggernaught');
