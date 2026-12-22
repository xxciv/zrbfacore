-- Sethekk Halls (heroic): Anzu (23035) dropped Spirit Shards (28558) only 23.7% of the time, always 2.
-- Every other Auchindoun boss drops them guaranteed; TDB 8.3.7 has Anzu at 100%, 1-2 like Ikiss.
-- Safe to run twice.
UPDATE `creature_loot_template` SET `Chance` = 100, `MinCount` = 1, `MaxCount` = 2 WHERE `Entry` = 23035 AND `Item` = 28558;

SELECT CONCAT('anzu spirit shards at 100% ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Entry` = 23035 AND `Item` = 28558 AND `Chance` = 100)) AS `check`;
