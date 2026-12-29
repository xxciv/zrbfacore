-- A Special Thank You (11091, Blade's Edge, Ogri'la): offered at Friendly, per warcraft.wiki.gg ("a bonus quest
-- for becoming friendly with Ogri'la") and AzerothCore (RequiredMinRepValue 3000 = start of Friendly). Ours had
-- TDB's 6000 (halfway through Friendly). Our dump-only prerequisite 11009 also goes (TDB and AzerothCore have none).
UPDATE `quest_template_addon` SET `RequiredMinRepFaction`=1038, `RequiredMinRepValue`=3000, `PrevQuestID`=0 WHERE `ID`=11091;

SELECT 'special_thank_you' AS `check`, `RequiredMinRepValue` AS `min_rep`, `PrevQuestID` AS `prev_quest` FROM `quest_template_addon` WHERE `ID`=11091;
