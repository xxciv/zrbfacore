-- zrbfacore: Caverns of Time, Black Morass (map 269) could never be entered.
-- Found (Delver, Dungeon Finder check for Four at level 64): access_requirement asks for quest 10285 "Return to
-- Andormu" (the old Old Hillsbrad attunement) on both difficulties, but that quest does not exist in the 8.3.7
-- data (only The Caverns of Time 10277 and Old Hillsbrad 10282 remain), so nobody can ever complete it. The
-- Dungeon Finder would show Opening of the Dark Portal locked and the portal would refuse entry. Requirement
-- cleared; the level minimum (65) stays.
UPDATE `access_requirement` SET `quest_done_A` = 0, `quest_done_H` = 0, `quest_failed_text` = NULL
WHERE `mapId` = 269 AND `quest_done_A` = 10285;

SELECT CONCAT('Black Morass quest locks ', (SELECT COUNT(*) FROM `access_requirement` WHERE `mapId` = 269 AND (`quest_done_A` <> 0 OR `quest_done_H` <> 0))) AS `check`;
