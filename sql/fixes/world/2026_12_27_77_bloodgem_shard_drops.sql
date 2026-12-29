-- Bloodgem Crystals (10204): the Bloodgem Shard 28452 never dropped. Its loot rows are QuestRequired 1, which only
-- drops an item that is an objective or ItemDrop of a quest in the log, and 10204 has neither (it is completed by the
-- shard's own spell). TDB 8.3.7 has the rows at QuestRequired 0. Sunfury Magister stays at 50%.
UPDATE `creature_loot_template` SET `QuestRequired`=0 WHERE `Item`=28452;

SELECT 'bloodgem_shard' AS `check`, (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Item`=28452 AND `QuestRequired`=1) AS `qr1_left`,
  (SELECT `Chance` FROM `creature_loot_template` WHERE `Entry`=18855 AND `Item`=28452) AS `magister_chance`;
