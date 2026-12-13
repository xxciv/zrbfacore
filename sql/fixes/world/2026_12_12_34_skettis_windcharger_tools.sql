-- Blackwind Landing: the three working Skyguard Windchargers swing an axe or a hammer instead of their weapons
--
-- Asked (Four, 2026-12-12): sheathe their weapons and give them axes or hammers to swing. Own tuning: TDB 8.3.7
-- has them doing the wood-chopping work animation (emote 234) with their weapons (item 32371) drawn.
-- New equipment sets for 23257 with the tools TDB 8.3.7 gives other workers on that animation:
--   2 = axe 1905 (Alliance Logger 17247, Alliance Axeman 17244), 3 = hammer 1903 (Draenei Artificer 17228,
--   Fordragon Carpenter 27519). Guids 92141 and 92144 get the axe, 92142 the hammer; their weapons are not
--   shown while they work. Every other Windcharger keeps set 1.
-- Revert: UPDATE `creature` SET `equipment_id` = 0 WHERE `guid` IN (92141, 92142, 92144);
--   DELETE FROM `creature_equip_template` WHERE `CreatureID` = 23257 AND `ID` IN (2, 3);

DELETE FROM `creature_equip_template` WHERE `CreatureID` = 23257 AND `ID` IN (2, 3);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `AppearanceModID1`, `ItemVisual1`, `ItemID2`, `AppearanceModID2`, `ItemVisual2`, `ItemID3`, `AppearanceModID3`, `ItemVisual3`, `VerifiedBuild`) VALUES
(23257, 2, 1905, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23257, 3, 1903, 0, 0, 0, 0, 0, 0, 0, 0, 0);

UPDATE `creature` SET `equipment_id` = 2 WHERE `guid` IN (92141, 92144) AND `id` = 23257;
UPDATE `creature` SET `equipment_id` = 3 WHERE `guid` = 92142 AND `id` = 23257;

SELECT `guid`, `equipment_id` FROM `creature` WHERE `guid` IN (92141, 92142, 92144);
