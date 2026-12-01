-- zrbfacore: Blood Furnace, Heart of Rage (Alliance 29539, Horde 29536) completes at area trigger 4200.
-- Found (Four, 2026-11-30): standing at the spot gives no credit. BFA's areatrigger_involvedrelation has no row
-- for 4200; Pandaria has 4200 -> 29539 only. Its primary key is the trigger alone, so one trigger could carry
-- only one quest; the core already keeps a set of quests per trigger, so the key becomes (id, quest) and both
-- factions' quests are tied to 4200. SpecialFlags 2 (exploration) is what the core would set itself at load.

ALTER TABLE `areatrigger_involvedrelation` DROP PRIMARY KEY, ADD PRIMARY KEY (`id`, `quest`);

DELETE FROM `areatrigger_involvedrelation` WHERE `id` = 4200;
INSERT INTO `areatrigger_involvedrelation` (`id`, `quest`) VALUES
(4200, 29539),
(4200, 29536);

UPDATE `quest_template_addon` SET `SpecialFlags` = `SpecialFlags` | 2 WHERE `ID` IN (29536, 29539);

SELECT CONCAT('Heart of Rage trigger rows ', (SELECT COUNT(*) FROM `areatrigger_involvedrelation` WHERE `id` = 4200),
  ', exploration flags ', (SELECT COUNT(*) FROM `quest_template_addon` WHERE `ID` IN (29536, 29539) AND `SpecialFlags` & 2)) AS `check`;
