-- The Blood Furnace (map 542): Nascent Fel Orcs stun less, 2026-11-30.
--
-- Found (Four, 2026-11-30): "those stuns are brutal ... I was under a quarter health per pack because they just
-- constantly spam the stuns". Every Nascent Fel Orc (17398, The Maker's and Broggok's cells, a few in the halls) had Concussion
-- Blow (22427, a stun) on a random target every 12-16 s and Stomp (31900, a stun around itself) every 13-20 s, so
-- a wave of four stunned you every few seconds. AzerothCore has the same two spells with longer gaps; Pandaria
-- had Charge and Rage instead (no stuns).
-- Changed: Stomp removed; Concussion Blow stays, on the orc's current target, first after 8-14 s and then every
-- 20-30 s. A wave of four now stuns about every 6 s on average instead of every 2.
-- Backup zr_backup_bf_nascent_smart_scripts.
-- Undo: DELETE FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0; INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_bf_nascent_smart_scripts`;

CREATE TABLE IF NOT EXISTS `zr_backup_bf_nascent_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_bf_nascent_smart_scripts` SELECT * FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0;

DELETE FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0 AND `id` = 1 AND `action_param1` = 31900;
UPDATE `smart_scripts` SET `event_param1` = 8000, `event_param2` = 14000, `event_param3` = 20000, `event_param4` = 30000, `target_type` = 2,
    `comment` = 'Nascent Fel Orc - In Combat - Cast Concussion Blow on current target (zrbfacore: slower, solo)'
    WHERE `entryorguid` = 17398 AND `source_type` = 0 AND `id` = 0 AND `action_param1` = 22427;

-- Check: expect Stomp rows 0, Concussion Blow every 20000-30000
SELECT CONCAT('Stomp rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0 AND `action_param1` = 31900),
    ', Concussion Blow every ', (SELECT CONCAT(`event_param3`, '-', `event_param4`) FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0 AND `action_param1` = 22427)) AS `check`;
