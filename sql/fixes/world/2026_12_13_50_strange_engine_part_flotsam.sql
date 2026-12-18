-- Strange Engine Part (34469) could not be fished (Four, 2026-12-13). Run against bfa_world.
--
-- The item starts quest 11531 "Strange Engine Part" (turn in to K. Lee Smallfry, Telredor). On retail it is
-- fished from Steam Pump Flotsam (182952) in Zangarmarsh (Wowhead: 894 of 920,879 Zangarmarsh catches, 0.1%).
-- No TDB (7.3.5 to 12.1) has it in any loot table, and upstream's 2026_08_20_00 gives the flotsam only the
-- Heavy Supply Crate.
--
-- Fix: the flotsam also gives the Engine Part, 5% per cast (our own rate: Wowhead's 0.1% counts every
-- Zangarmarsh catch, and flotsam casts are only a small share of those). QuestRequired 0 because a
-- quest-starting item with QuestRequired 1 never drops. Conditions: Alliance only (the item converts to a Solid
-- Gold Coin for Horde; the turn-in is in Telredor), quest 11531 not taken or done. Shown only with
-- loot-conditions.patch. Safe to run twice. Restart worldserver after.
--
-- Revert:
-- DELETE FROM `gameobject_loot_template` WHERE `Entry` = 182952 AND `Item` = 34469;
-- DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 4 AND `SourceGroup` = 182952 AND `SourceEntry` = 34469;

DELETE FROM `gameobject_loot_template` WHERE `Entry` = 182952 AND `Item` = 34469;
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(182952, 34469, 0, 5, 0, 1, 0, 1, 1, 'Strange Engine Part - Steam Pump Flotsam');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 4 AND `SourceGroup` = 182952 AND `SourceEntry` = 34469;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(4, 182952, 34469, 0, 0, 6, 0, 469, 0, 0, 0, 0, 0, '', 'Strange Engine Part - Alliance only'),
(4, 182952, 34469, 0, 0, 14, 0, 11531, 0, 0, 0, 0, 0, '', 'Strange Engine Part - quest 11531 not taken or done');

-- Check: expect 1 and 2
SELECT COUNT(*) AS `loot` FROM `gameobject_loot_template` WHERE `Entry` = 182952 AND `Item` = 34469;
SELECT COUNT(*) AS `conditions` FROM `conditions` WHERE `SourceTypeOrReferenceId` = 4 AND `SourceGroup` = 182952 AND `SourceEntry` = 34469;
