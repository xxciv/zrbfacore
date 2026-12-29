-- Auchindoun: Spirit Shards drop again, as the currency they became (1704).
-- The old Spirit Shard item (28558) is gone from the 8.3.7 game data, so the server skipped all
-- 24 boss loot rows that still pointed at it ("item does not exist - skipped") and no boss ever
-- dropped a shard. Retail now drops the currency from every Auchindoun boss, no towers needed.
-- Counts (Four's tuning, heroic gives more): normal 1 in Mana-Tombs and Auchenai Crypts, 2 in
-- Sethekk Halls and Shadow Labyrinth; heroic double that. Yor (heroic Mana-Tombs) 2, Anzu
-- (heroic Sethekk Halls) 4. A negative item id is a currency in the loot tables.
-- Needs loot-currency.patch (currency shown in the loot window, reference rows honour their
-- difficulty condition). Safe to run twice.

-- the dead item rows (24, including the unused "(1)" heroic templates)
DELETE FROM `creature_loot_template` WHERE `Item` = 28558;

-- one reference per shard count
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1704001, 1704002, 1704004);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1704001, -1704, 0, 100, 0, 1, 0, 1, 1, 'Spirit Shard x1'),
(1704002, -1704, 0, 100, 0, 1, 0, 2, 2, 'Spirit Shard x2'),
(1704004, -1704, 0, 100, 0, 1, 0, 4, 4, 'Spirit Shard x4');

DELETE FROM `creature_loot_template` WHERE `Item` IN (1704001, 1704002, 1704004);
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
-- Mana-Tombs: normal 1, heroic 2
(18341, 1704001, 1704001, 100, 0, 1, 0, 1, 1, 'Pandemonius - Spirit Shards normal'),
(18341, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Pandemonius - Spirit Shards heroic'),
(18343, 1704001, 1704001, 100, 0, 1, 0, 1, 1, 'Tavarok - Spirit Shards normal'),
(18343, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Tavarok - Spirit Shards heroic'),
(18344, 1704001, 1704001, 100, 0, 1, 0, 1, 1, 'Nexus-Prince Shaffar - Spirit Shards normal'),
(18344, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Nexus-Prince Shaffar - Spirit Shards heroic'),
(22930, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Yor (heroic only) - Spirit Shards'),
-- Auchenai Crypts: normal 1, heroic 2
(18371, 1704001, 1704001, 100, 0, 1, 0, 1, 1, 'Shirrak the Dead Watcher - Spirit Shards normal'),
(18371, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Shirrak the Dead Watcher - Spirit Shards heroic'),
(18373, 1704001, 1704001, 100, 0, 1, 0, 1, 1, 'Exarch Maladaar - Spirit Shards normal'),
(18373, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Exarch Maladaar - Spirit Shards heroic'),
-- Sethekk Halls: normal 2, heroic 4
(18472, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Darkweaver Syth - Spirit Shards normal'),
(18472, 1704004, 1704004, 100, 0, 1, 0, 1, 1, 'Darkweaver Syth - Spirit Shards heroic'),
(18473, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Talon King Ikiss - Spirit Shards normal'),
(18473, 1704004, 1704004, 100, 0, 1, 0, 1, 1, 'Talon King Ikiss - Spirit Shards heroic'),
(23035, 1704004, 1704004, 100, 0, 1, 0, 1, 1, 'Anzu (heroic only) - Spirit Shards'),
-- Shadow Labyrinth: normal 2, heroic 4
(18731, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Ambassador Hellmaw - Spirit Shards normal'),
(18731, 1704004, 1704004, 100, 0, 1, 0, 1, 1, 'Ambassador Hellmaw - Spirit Shards heroic'),
(18667, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Blackheart the Inciter - Spirit Shards normal'),
(18667, 1704004, 1704004, 100, 0, 1, 0, 1, 1, 'Blackheart the Inciter - Spirit Shards heroic'),
(18732, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Grandmaster Vorpil - Spirit Shards normal'),
(18732, 1704004, 1704004, 100, 0, 1, 0, 1, 1, 'Grandmaster Vorpil - Spirit Shards heroic'),
(18708, 1704002, 1704002, 100, 0, 1, 0, 1, 1, 'Murmur - Spirit Shards normal'),
(18708, 1704004, 1704004, 100, 0, 1, 0, 1, 1, 'Murmur - Spirit Shards heroic');

-- normal row: not in heroic (difficulty 2); heroic row: only in heroic
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 1 AND `SourceEntry` IN (1704001, 1704002, 1704004);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(1, 18341, 1704001, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Pandemonius - Spirit Shards normal: not heroic'),
(1, 18341, 1704002, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Pandemonius - Spirit Shards heroic'),
(1, 18343, 1704001, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Tavarok - Spirit Shards normal: not heroic'),
(1, 18343, 1704002, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Tavarok - Spirit Shards heroic'),
(1, 18344, 1704001, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Nexus-Prince Shaffar - Spirit Shards normal: not heroic'),
(1, 18344, 1704002, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Nexus-Prince Shaffar - Spirit Shards heroic'),
(1, 18371, 1704001, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Shirrak - Spirit Shards normal: not heroic'),
(1, 18371, 1704002, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Shirrak - Spirit Shards heroic'),
(1, 18373, 1704001, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Exarch Maladaar - Spirit Shards normal: not heroic'),
(1, 18373, 1704002, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Exarch Maladaar - Spirit Shards heroic'),
(1, 18472, 1704002, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Darkweaver Syth - Spirit Shards normal: not heroic'),
(1, 18472, 1704004, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Darkweaver Syth - Spirit Shards heroic'),
(1, 18473, 1704002, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Talon King Ikiss - Spirit Shards normal: not heroic'),
(1, 18473, 1704004, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Talon King Ikiss - Spirit Shards heroic'),
(1, 18731, 1704002, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Ambassador Hellmaw - Spirit Shards normal: not heroic'),
(1, 18731, 1704004, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Ambassador Hellmaw - Spirit Shards heroic'),
(1, 18667, 1704002, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Blackheart the Inciter - Spirit Shards normal: not heroic'),
(1, 18667, 1704004, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Blackheart the Inciter - Spirit Shards heroic'),
(1, 18732, 1704002, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Grandmaster Vorpil - Spirit Shards normal: not heroic'),
(1, 18732, 1704004, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Grandmaster Vorpil - Spirit Shards heroic'),
(1, 18708, 1704002, 0, 0, 49, 0, 2, 0, 0, 1, 0, 0, '', 'Murmur - Spirit Shards normal: not heroic'),
(1, 18708, 1704004, 0, 0, 49, 0, 2, 0, 0, 0, 0, 0, '', 'Murmur - Spirit Shards heroic');

SELECT CONCAT('spirit shard bosses ', (SELECT COUNT(DISTINCT `Entry`) FROM `creature_loot_template` WHERE `Item` IN (1704001, 1704002, 1704004)),
              ', rows ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Item` IN (1704001, 1704002, 1704004)),
              ', conditions ', (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId` = 1 AND `SourceEntry` IN (1704001, 1704002, 1704004)),
              ', old item rows ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Item` = 28558)) AS `check`;
