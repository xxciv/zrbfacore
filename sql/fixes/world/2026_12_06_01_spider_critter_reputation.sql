-- Spider critters give no Ashtongue Deathsworn reputation, 2026-12-08.
--
-- Found (Four, 2026-12-08, Mana-Tombs): "Reputation with Ashtongue Deathsworn increased by 15" for each Spider critter
-- killed. The generic Spider (14881, level 1, 725 spawns on 27 maps) had a kill reward of 15 Ashtongue Deathsworn
-- (1012) reputation, the reward the Black Temple's level 70 mobs give. Pandaria has no reward for it. Removed.
-- Safe to run again.
-- Undo: INSERT INTO `creature_onkill_reward` (`creature_id`,`RewOnKillRepFaction1`,`MaxStanding1`,`RewOnKillRepValue1`) VALUES (14881,1012,7,15);

DELETE FROM `creature_onkill_reward` WHERE `creature_id` = 14881 AND `RewOnKillRepFaction1` = 1012;

-- Check: expect spider kill rewards 0
SELECT CONCAT('Spider kill rewards ', COUNT(*)) AS `check` FROM `creature_onkill_reward` WHERE `creature_id` = 14881;
