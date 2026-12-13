-- Clues in the Thicket 9971 (Four, 2026-12-12): Earthbinder Tavgren never offered it after Strange Energy.
-- Ours put Strange Energy 9968 and Clues in the Thicket 9971 in one exclusive group (9971), so finishing
-- either one hid the other for good. TDB 8.3.7 has no group on either, and By Any Means Necessary 9978
-- follows Strange Energy only (ours also let Clues stand in for it). Set as TDB.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=0 WHERE `ID` IN (9968,9971) AND `ExclusiveGroup`=9971;
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID`=9971 AND `NextQuestID`=9978;
