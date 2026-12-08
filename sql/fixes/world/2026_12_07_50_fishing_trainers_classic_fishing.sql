-- Fishing trainers taught the old pre-BfA Fishing (1/75) and listed old Journeyman to Grand Master ranks
-- (Four, 2026-12-07, at Arnold Leland in Stormwind). Run against bfa_world.
--
-- Cause: upstream's 2026_09_04_00_world_trainer_mapping_sync.sql set gossip_menu_id 0 on 15 fishing trainers.
-- With menu 0 the "Train me!" click is menu 0 option 3 (option 0 without the gossip flag), which has no
-- creature_trainer row, so the core falls back to the legacy npc_trainer list: 131476 (or 7620) plus the
-- pre-BfA ranks 7731..158743. 131476 gives the old single-bar Fishing at 1/75, not Classic Fishing 1-300.
-- (2026_10_10_01 swapped 7620 for 131476 on 20 of them; that made the skill appear but it was the old one.)
--
-- Fix:
--   * click-path rows so these trainers use trainer list 10 like the others: Fishing (271617, Classic Fishing
--     1-300, level 5) plus Outland..Legion Fishing at the 2026_12_05_80 levels. Marcia Chase (Dalaran, menu
--     7361 option 0) and Nat Pagle (menu 14310 option 1) had the same mismatch.
--   * the legacy npc_trainer lists (only used if a click path still misses) now hold 271617 only.
-- Characters that learned 131476 just buy Fishing again. Safe to run twice. Restart worldserver after.
--
-- Revert:
-- DELETE FROM `creature_trainer` WHERE `TrainerId` = 10 AND ((`MenuId` = 0 AND `OptionIndex` = 3 AND `CreatureId` IN
--   (1651, 1680, 1683, 2834, 3028, 3179, 4156, 4573, 5493, 5690, 5938, 5941, 7946, 12032, 16780))
--   OR (`CreatureId` = 28742 AND `MenuId` = 7361) OR (`CreatureId` = 63721 AND `MenuId` = 14310));
-- (npc_trainer: re-run 2026_10_10_01 on a fresh dump; the old rows only ever taught the 1/75 skill.)

INSERT IGNORE INTO `creature_trainer` (`CreatureId`, `TrainerId`, `MenuId`, `OptionIndex`) VALUES
(1651, 10, 0, 3), (1680, 10, 0, 3), (1683, 10, 0, 3), (2834, 10, 0, 3), (3028, 10, 0, 3),
(3179, 10, 0, 3), (4156, 10, 0, 3), (4573, 10, 0, 3), (5493, 10, 0, 3), (5690, 10, 0, 3),
(5938, 10, 0, 3), (5941, 10, 0, 3), (7946, 10, 0, 3), (12032, 10, 0, 3), (16780, 10, 0, 3),
(1651, 10, 0, 0), (1680, 10, 0, 0), (1683, 10, 0, 0), (2834, 10, 0, 0), (3028, 10, 0, 0),
(3179, 10, 0, 0), (4156, 10, 0, 0), (4573, 10, 0, 0), (5493, 10, 0, 0), (5690, 10, 0, 0),
(5938, 10, 0, 0), (5941, 10, 0, 0), (7946, 10, 0, 0), (12032, 10, 0, 0), (16780, 10, 0, 0),
(28742, 10, 7361, 0), (63721, 10, 14310, 1);

-- Legacy lists: one Fishing row (271617) per trainer, no old ranks
UPDATE IGNORE `npc_trainer` SET `SpellID` = 271617, `MoneyCost` = 10, `ReqSkillLine` = 0, `ReqSkillRank` = 0, `ReqLevel` = 5
WHERE `SpellID` IN (131476, 7620);
DELETE FROM `npc_trainer` WHERE `SpellID` IN (131476, 7620, 7731, 7732, 18248, 33095, 51294, 88868, 110410, 158743);

-- Check: expect 32, then 0, then the number of fishing trainers on legacy lists (38 on a stock DB)
SELECT COUNT(*) AS `click_paths` FROM `creature_trainer` WHERE `TrainerId` = 10 AND ((`MenuId` = 0 AND `OptionIndex` IN (0, 3)
  AND `CreatureId` IN (1651, 1680, 1683, 2834, 3028, 3179, 4156, 4573, 5493, 5690, 5938, 5941, 7946, 12032, 16780))
  OR (`CreatureId` = 28742 AND `MenuId` = 7361) OR (`CreatureId` = 63721 AND `MenuId` = 14310));
SELECT COUNT(*) AS `old_fishing_rows` FROM `npc_trainer` WHERE `SpellID` IN (131476, 7620, 7731, 7732, 18248, 33095, 51294, 88868, 110410, 158743);
SELECT COUNT(*) AS `legacy_fishing` FROM `npc_trainer` WHERE `SpellID` = 271617;
