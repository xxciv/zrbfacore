-- Apexis Shards (32569) drop with or without quest 11025 The Crystals (Four, 2026-12-22: shards stopped
-- dropping once the quest was done). The dump had QuestRequired 1 on 27 of 30 rows; TDB 8.3.7 has 0 on all.
-- The shards are also spent at the Fel/Bash'ir Crystalforges, Apexis Relics and Monuments, so they must keep
-- dropping. Common-mob rows under 50% go to 50% (zone quest rule); rows already higher stay. Daggertail Lizard
-- 22255 (1.5%) and Bash'ir's Harbinger 23390 (2.4%) are dump-only rows TDB doesn't have; left as they are.
UPDATE `creature_loot_template` SET `QuestRequired`=0 WHERE `Item`=32569;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=32569 AND `Chance`<50 AND `Entry` NOT IN (22255,23390);
