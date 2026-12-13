-- Terokk's Downfall 11073 (Four, 2026-12-12): Sky Commander Adaris offered it to a player who had never
-- met Hazzik, so there was no Time-Lost Offering 32720 to take to the Ancient Skull Pile. The Offering
-- is the reward of Hazzik's Adversarial Blood 11885 (and of the repeatable Tokens of the Descendants 11074).
-- TDB 8.3.7 has PrevQuestID 11885 on Terokk's Downfall; ours had 0. Set as TDB.
UPDATE `quest_template_addon` SET `PrevQuestID`=11885 WHERE `ID`=11073 AND `PrevQuestID`=0;
