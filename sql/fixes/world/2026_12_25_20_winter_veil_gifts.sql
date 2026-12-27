-- Feast of Winter Veil: presents under the tree (Dec 25, game_event 52).
-- 1) Vintage gifts that had a turn-in at the tree but no way to pick them up (as in TDB 8.3.7),
--    or neither: Winter Veil Gift (187236) 2008 Crashin' Thrashin' Racer 13203, 2009 Red Rider Air Rifle 13966,
--    2016 Endothermic Blaster 43363, 2017 Toy Weapon Set 47751, 2018 Toy Armor Set 52965,
--    2019 Battleship/Juggernaught 57642; Gently Shaken Gift (180746) 2016 43364, 2017 50420, 2018 53011, 2019 57643.
--    The dump already offers 2007 and 2010-2015 at the same trees.
DELETE FROM `gameobject_queststarter` WHERE (`id`=187236 AND `quest` IN (13203,13966,43363,47751,52965,57642))
   OR (`id`=180746 AND `quest` IN (43364,50420,53011,57643));
INSERT INTO `gameobject_queststarter` (`id`, `quest`) VALUES
(187236,13203),(187236,13966),(187236,43363),(187236,47751),(187236,52965),(187236,57642),
(180746,43364),(180746,50420),(180746,53011),(180746,57643);

DELETE FROM `gameobject_questender` WHERE (`id`=187236 AND `quest` IN (47751,52965,57642))
   OR (`id`=180746 AND `quest` IN (50420,53011,57643));
INSERT INTO `gameobject_questender` (`id`, `quest`) VALUES
(187236,47751),(187236,52965),(187236,57642),
(180746,50420),(180746,53011),(180746,57643);

-- 2) Gift boxes that opened empty (no item_loot_template rows, none in TDB 8.3.7 either).
--    Contents from the "Proud owner" achievements' criteria and the wiki's Gently Shaken Gift list.
--    2011 Gaudy Winter Veil Sweater, 2012 The Pigskin + Foot Ball, 2013 Crashin' Thrashin' Flyer,
--    Gently Shaken 2015 Red Wooden Sled, 2017 Hearthstation (gnome = Alliance, goblin = Horde),
--    2018 Greatfather Winter's Hearthstone, 2019 Wild Holly; Gently Shaken Gifts since 2014 add 5 Candy Canes.
DELETE FROM `item_loot_template` WHERE `Entry` IN (70938,90892,104319,128652,151345,162974,172225);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(70938,70923,0,100,0,1,0,1,1,'Winter Veil Gift 2011 - Gaudy Winter Veil Sweater'),
(90892,90883,0,100,0,1,0,1,1,'Winter Veil Gift 2012 - The Pigskin'),
(90892,90888,0,100,0,1,0,1,1,'Winter Veil Gift 2012 - Foot Ball'),
(104319,104318,0,100,0,1,0,1,1,'Winter Veil Gift 2013 - Crashin'' Thrashin'' Flyer Controller'),
(128652,128776,0,100,0,1,0,1,1,'Gently Shaken Gift 2015 - Red Wooden Sled'),
(128652,128768,0,100,0,1,0,5,5,'Gently Shaken Gift 2015 - Candy Cane'),
(151345,151343,0,100,0,1,0,1,1,'Gently Shaken Gift 2017 - Hearthstation (Alliance)'),
(151345,151344,0,100,0,1,0,1,1,'Gently Shaken Gift 2017 - Hearthstation (Horde)'),
(151345,128768,0,100,0,1,0,5,5,'Gently Shaken Gift 2017 - Candy Cane'),
(162974,162973,0,100,0,1,0,1,1,'Gently Shaken Gift 2018 - Greatfather Winter''s Hearthstone'),
(162974,128768,0,100,0,1,0,5,5,'Gently Shaken Gift 2018 - Candy Cane'),
(172225,172219,0,100,0,1,0,1,1,'Gently Shaken Gift 2019 - Wild Holly'),
(172225,128768,0,100,0,1,0,5,5,'Gently Shaken Gift 2019 - Candy Cane');

-- Hearthstation: each faction gets its own version (condition 6 = team, 469 Alliance / 67 Horde).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=5 AND `SourceGroup`=151345 AND `SourceEntry` IN (151343,151344);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(5,151345,151343,0,0,6,0,469,0,0,0,0,0,'','Gently Shaken Gift 2017: gnome Hearthstation for Alliance'),
(5,151345,151344,0,0,6,0,67,0,0,0,0,0,'','Gently Shaken Gift 2017: goblin Hearthstation for Horde');
