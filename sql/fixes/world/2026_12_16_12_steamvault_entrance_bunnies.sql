-- The Steamvault (map 545): floating crescents at the entrance, 2026-12-16.
--
-- Found (Four, 2026-12-16, screenshots): purple-white crescents floating by the quest givers at the entrance.
-- Seven Generic Bunnies (54638) stand there (Pandaria has them; TDB 8.3.7 and AzerothCore have none). The entry is
-- shared by 271 spawns on 14 maps and its script belongs to Legion/BFA scenes (Chain Beam, Fel Lava Pillar
-- Cosmetic and a random action list), so these seven play someone else's visuals. Parked; the entry's script is
-- left for its other maps.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_sv_bunnies`;
--       REPLACE INTO `creature_addon` SELECT * FROM `zr_parked_sv_bunny_addons`;

CREATE TABLE IF NOT EXISTS `zr_parked_sv_bunnies` LIKE `creature`;
CREATE TABLE IF NOT EXISTS `zr_parked_sv_bunny_addons` LIKE `creature_addon`;
INSERT IGNORE INTO `zr_parked_sv_bunnies` SELECT * FROM `creature` WHERE `map` = 545 AND `id` = 54638;
INSERT IGNORE INTO `zr_parked_sv_bunny_addons` SELECT * FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_sv_bunnies`);
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_sv_bunnies`);
DELETE FROM `creature` WHERE `map` = 545 AND `id` = 54638;

SELECT CONCAT('entrance bunnies ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 545 AND `id` = 54638),
    ', parked ', (SELECT COUNT(*) FROM `zr_parked_sv_bunnies`)) AS `check`;
