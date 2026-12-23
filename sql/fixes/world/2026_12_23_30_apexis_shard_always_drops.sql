-- Apexis Shard (item 32569) drops without the quest, at TDB 8.3.7 rates.
-- Our rows were quest-only (QuestRequired 1) on 27 of 30 mobs, so shards only dropped
-- while The Crystals (11025) was in the log. TDB has QuestRequired 0 on every row.
-- Chances and counts follow TDB where TDB has the mob; the four mobs TDB lacks
-- (Daggertail Lizard 22255, Simon Unit 23385, Bash'ir's Harbinger 23390, Phase Wyrm 24917)
-- keep our chance. GroupId stays as ours. Safe to run twice.

UPDATE creature_loot_template SET QuestRequired = 0 WHERE Item = 32569;

UPDATE creature_loot_template SET Chance = 15, MinCount = 2, MaxCount = 3 WHERE Entry = 18692 AND Item = 32569; -- Hemathion
UPDATE creature_loot_template SET Chance = 18.7, MinCount = 1, MaxCount = 1 WHERE Entry = 19973 AND Item = 32569; -- Abyssal Flamebringer
UPDATE creature_loot_template SET Chance = 8.3465, MinCount = 1, MaxCount = 1 WHERE Entry = 20557 AND Item = 32569; -- Wrath Hound
UPDATE creature_loot_template SET Chance = 33.1139, MinCount = 1, MaxCount = 1 WHERE Entry = 22175 AND Item = 32569; -- Apexis Flayer
UPDATE creature_loot_template SET Chance = 29.4929, MinCount = 1, MaxCount = 1 WHERE Entry = 22180 AND Item = 32569; -- Shard-Hide Boar
UPDATE creature_loot_template SET Chance = 31.0921, MinCount = 1, MaxCount = 1 WHERE Entry = 22181 AND Item = 32569; -- Aether Ray
UPDATE creature_loot_template SET Chance = 22.768, MinCount = 1, MaxCount = 1 WHERE Entry = 22182 AND Item = 32569; -- Lightning Wasp
UPDATE creature_loot_template SET Chance = 16.6, MinCount = 1, MaxCount = 1 WHERE Entry = 22195 AND Item = 32569; -- Wrath Speaker
UPDATE creature_loot_template SET Chance = 25.2364, MinCount = 1, MaxCount = 1 WHERE Entry = 22204 AND Item = 32569; -- Fear Fiend
UPDATE creature_loot_template SET Chance = 21.9174, MinCount = 1, MaxCount = 1 WHERE Entry = 22241 AND Item = 32569; -- Bash'ir Raider
UPDATE creature_loot_template SET Chance = 21.9872, MinCount = 1, MaxCount = 1 WHERE Entry = 22242 AND Item = 32569; -- Bash'ir Spell-Thief
UPDATE creature_loot_template SET Chance = 24.0095, MinCount = 1, MaxCount = 1 WHERE Entry = 22243 AND Item = 32569; -- Bash'ir Arcanist
UPDATE creature_loot_template SET Chance = 15.2663, MinCount = 1, MaxCount = 1 WHERE Entry = 22244 AND Item = 32569; -- Unbound Ethereal
UPDATE creature_loot_template SET Chance = 26.756, MinCount = 1, MaxCount = 1 WHERE Entry = 22254 AND Item = 32569; -- Wrath Corruptor
UPDATE creature_loot_template SET Chance = 15.2455, MinCount = 1, MaxCount = 1 WHERE Entry = 22291 AND Item = 32569; -- Furnace Guard
UPDATE creature_loot_template SET Chance = 7.2, MinCount = 1, MaxCount = 1 WHERE Entry = 22298 AND Item = 32569; -- Vile Fire-Soul
UPDATE creature_loot_template SET Chance = 98.2, MinCount = 2, MaxCount = 3 WHERE Entry = 22304 AND Item = 32569; -- Mo'arg Extractor
UPDATE creature_loot_template SET Chance = 24.9, MinCount = 2, MaxCount = 3 WHERE Entry = 23061 AND Item = 32569; -- Rivendark
UPDATE creature_loot_template SET Chance = 97.2, MinCount = 2, MaxCount = 3 WHERE Entry = 23153 AND Item = 32569; -- Bash'ir Surveyor
UPDATE creature_loot_template SET Chance = 97.2, MinCount = 2, MaxCount = 3 WHERE Entry = 23154 AND Item = 32569; -- Mana-Debt Slave
UPDATE creature_loot_template SET Chance = 98.7, MinCount = 2, MaxCount = 3 WHERE Entry = 23174 AND Item = 32569; -- Crystalfused Miner
UPDATE creature_loot_template SET Chance = 25, MinCount = 2, MaxCount = 3 WHERE Entry = 23261 AND Item = 32569; -- Furywing
UPDATE creature_loot_template SET Chance = 25.1, MinCount = 2, MaxCount = 3 WHERE Entry = 23281 AND Item = 32569; -- Insidion
UPDATE creature_loot_template SET Chance = 25, MinCount = 2, MaxCount = 3 WHERE Entry = 23282 AND Item = 32569; -- Obsidia
UPDATE creature_loot_template SET Chance = 33.8, MinCount = 1, MaxCount = 1 WHERE Entry = 23386 AND Item = 32569; -- Gan'arg Analyzer

SELECT COUNT(*) AS quest_only_rows, (SELECT COUNT(*) FROM creature_loot_template WHERE Item = 32569) AS shard_rows
FROM creature_loot_template WHERE Item = 32569 AND QuestRequired = 1;
