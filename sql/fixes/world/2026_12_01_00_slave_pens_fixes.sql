-- zrbfacore: The Slave Pens (map 547) first pass (Delver survey, 2026-12-01).
--
-- 1. The Heart of the Matter (29565) needs Rokmar's 72118 and Quagmirran's 72119. Both items sit only on the
--    unused loot tables 417991 / 417942 ("(1)" copies); the bosses loot 17991 / 17942. Pandaria has them there.
-- 2. Three mining spots each hold Adamantite, Khorium and Rich Adamantite stacked (BFA has no pools for them).
--    Pandaria's pools 2312-2314 (one node per spot, 80/10/10). The Ragveil and Flame Cap at the far bank of
--    the Rokmar pool share one spot as well: pool 2315, one of the two.
-- 3. Skar'this the Summoner (40446), the hostile Ahune summoner by the Ice Stone, stands all year; every other
--    Ahune piece is on Midsummer (game event 1). Linked to event 1 as well.
-- 4. Duplicate spell rows (same spell timer twice) on six trash entries; the copies are removed, the originals
--    stay. Backup in zr_backup_sp_smart_scripts.
--      Coilfang Champion 17957 id 3 (second Cleave), Coilfang Defender 17958 id 2 (second Spell Reflection),
--      Coilfang Slavehandler 17959 id 5, 6 (second Head Crack, second Slap! stun),
--      Coilfang Soothsayer 17960 id 7, 8 (second Decayed Intellect, second Domination mind control),
--      Coilfang Enchantress 17961 id 7, 8 (heroic Lightning Cloud in normal too, second Entangling Roots),
--      Wastewalker Slave 17963 id 6, 7 (second Elemental Armor, heroic Frost Nova in normal too).

-- 1. Quest items on the loot tables the bosses use.
DELETE FROM `creature_loot_template` WHERE (`Entry` = 17991 AND `Item` = 72118) OR (`Entry` = 17942 AND `Item` = 72119);
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(17991, 72118, 0, 100, 1, 1, 0, 1, 1, 'Rokmar the Crackler - The Heart of the Matter (zrbfacore)'),
(17942, 72119, 0, 100, 1, 1, 0, 1, 1, 'Quagmirran - The Heart of the Matter (zrbfacore)');

-- 2. Gathering node pools.
DELETE FROM `pool_gameobject` WHERE `guid` IN (20937, 26372, 26373, 75157, 75158, 75159, 76234, 76235, 76236, 198725, 207715);
DELETE FROM `pool_template` WHERE `entry` IN (2312, 2313, 2314, 2315);
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(2312, 1, 'The Slave Pens - mining spot (Pandaria)'),
(2313, 1, 'The Slave Pens - mining spot (Pandaria)'),
(2314, 1, 'The Slave Pens - mining spot (Pandaria)'),
(2315, 1, 'The Slave Pens - Ragveil / Flame Cap spot (zrbfacore)');
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(20937, 2312, 80, 'Adamantite Deposit'), (75157, 2312, 10, 'Khorium Vein'), (76234, 2312, 10, 'Rich Adamantite Deposit'),
(26372, 2313, 80, 'Adamantite Deposit'), (75158, 2313, 10, 'Khorium Vein'), (76235, 2313, 10, 'Rich Adamantite Deposit'),
(26373, 2314, 80, 'Adamantite Deposit'), (75159, 2314, 10, 'Khorium Vein'), (76236, 2314, 10, 'Rich Adamantite Deposit'),
(198725, 2315, 0, 'Ragveil'), (207715, 2315, 0, 'Flame Cap');

-- 3. Skar'this the Summoner on Midsummer only.
DELETE FROM `game_event_creature` WHERE `guid` = 369417;
INSERT INTO `game_event_creature` (`eventEntry`, `guid`) VALUES (1, 369417);

-- 4. Duplicate spell rows.
CREATE TABLE IF NOT EXISTS `zr_backup_sp_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_sp_smart_scripts` SELECT * FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17957, 17958, 17959, 17960, 17961, 17963);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `link` = 0 AND `action_type` = 11 AND (
     (`entryorguid` = 17957 AND `id` = 3 AND `action_param1` = 15284)
  OR (`entryorguid` = 17958 AND `id` = 2 AND `action_param1` = 31554)
  OR (`entryorguid` = 17959 AND `id` = 5 AND `action_param1` = 16172)
  OR (`entryorguid` = 17959 AND `id` = 6 AND `action_param1` = 6754)
  OR (`entryorguid` = 17960 AND `id` = 7 AND `action_param1` = 31555)
  OR (`entryorguid` = 17960 AND `id` = 8 AND `action_param1` = 30923)
  OR (`entryorguid` = 17961 AND `id` = 7 AND `action_param1` = 37665)
  OR (`entryorguid` = 17961 AND `id` = 8 AND `action_param1` = 32173)
  OR (`entryorguid` = 17963 AND `id` = 6 AND `action_param1` = 34880)
  OR (`entryorguid` = 17963 AND `id` = 7 AND `action_param1` = 15531));

SELECT CONCAT('Heart items ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE (`Entry` = 17991 AND `Item` = 72118) OR (`Entry` = 17942 AND `Item` = 72119)),
  ', pooled nodes ', (SELECT COUNT(*) FROM `pool_gameobject` WHERE `pool_entry` BETWEEN 2312 AND 2315),
  ', Skar''this on Midsummer ', (SELECT COUNT(*) FROM `game_event_creature` WHERE `guid` = 369417 AND `eventEntry` = 1),
  ', duplicate rows left ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `action_type` = 11 AND (
     (`entryorguid` = 17957 AND `id` = 3) OR (`entryorguid` = 17958 AND `id` = 2) OR (`entryorguid` = 17959 AND `id` IN (5, 6))
  OR (`entryorguid` = 17960 AND `id` IN (7, 8)) OR (`entryorguid` = 17961 AND `id` IN (7, 8)) OR (`entryorguid` = 17963 AND `id` IN (6, 7))))) AS `check`;
