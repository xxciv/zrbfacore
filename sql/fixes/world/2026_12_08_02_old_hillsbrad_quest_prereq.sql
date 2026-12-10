-- Escape from Durnholde: Old Hillsbrad (10282) no longer needs The Caverns of Time (10277), 2026-12-09.
--
-- Found (Four): Erozion offered no quests inside the instance, only the Incendiary Bombs gossip. The in-dungeon
-- chain is Old Hillsbrad 10282 -> Taretha's Diversion 29598 -> Escape from Durnholde 29599, and here 10282
-- required The Caverns of Time (10277, the Steward of Time tour, itself after To The Master's Lair 10279).
-- A character who never took that tour gets nothing from Erozion. TDB 8.3.7 has no prerequisite on 10282
-- (no quest_template_addon row), so 10282 is offered by Andormu outside and by Erozion inside as is.
--
-- Safe to run again.
-- Undo: UPDATE `quest_template_addon` SET `PrevQuestID` = 10277 WHERE `ID` = 10282;

UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 10282;

-- Check: expect Old Hillsbrad prerequisite 0, Erozion offers 10282,29598
SELECT CONCAT('Old Hillsbrad prerequisite ', (SELECT `PrevQuestID` FROM `quest_template_addon` WHERE `ID` = 10282),
    ', Erozion offers ', (SELECT GROUP_CONCAT(`quest` ORDER BY `quest`) FROM `creature_queststarter` WHERE `id` = 18723)) AS `Check`;
