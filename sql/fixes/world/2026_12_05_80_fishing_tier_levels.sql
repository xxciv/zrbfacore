-- Expansion Fishing skills need the same level as the other professions' expansion skills (Four, 2026-12-05).
-- Run against bfa_world.
--
-- 2026_11_09_02 gated the crafting and gathering expansion skills at Outland 58, Northrend 68, Cataclysm 80,
-- Pandaria 85, Draenor 90 and Legion 98 but left fishing alone. The fishing rows kept HavenCore's levels
-- (Outland and Northrend 58, Cataclysm and Pandaria 78, Draenor 88, Legion 98) on lists 10, 875 and 876,
-- and level 0 on the special fishing trainers' lists (3332, 23896, 136102, 138026, 138460). Prices are kept.
-- Fishing (271617, level 5) is unchanged. Safe to run more than once.

UPDATE `trainer_spell` SET `ReqLevel` = 58 WHERE `SpellId` = 271657; -- Outland Fishing
UPDATE `trainer_spell` SET `ReqLevel` = 68 WHERE `SpellId` = 271659; -- Northrend Fishing
UPDATE `trainer_spell` SET `ReqLevel` = 80 WHERE `SpellId` = 271661; -- Cataclysm Fishing
UPDATE `trainer_spell` SET `ReqLevel` = 85 WHERE `SpellId` = 271663; -- Pandaria Fishing
UPDATE `trainer_spell` SET `ReqLevel` = 90 WHERE `SpellId` = 271665; -- Draenor Fishing
UPDATE `trainer_spell` SET `ReqLevel` = 98 WHERE `SpellId` = 271673; -- Legion Fishing
