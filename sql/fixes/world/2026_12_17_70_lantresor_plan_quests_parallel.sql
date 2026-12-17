-- Lantresor of the Blade 18261 (Nagrand): Ruthless Cunning 9927 + Armaments for Deception 9928 (Four, 2026-12-17).
-- Retail: both are offered together once either faction's Diplomatic Measures (Alliance 10108 / Horde 10107)
-- is turned in at Lantresor ("Return to me when you have completed this task and the other that this plan
-- requires"), and Returning the Favor 9931 / Body of Evidence 9932 follow only after BOTH are done.
-- Ours had 9928 locked behind 9927 (one after the other). TDB 8.3.7 is worse: 9927 needs Alliance 10108 and
-- 9928 needs Horde 10107 in a "do both" group, so neither faction could ever reach 9931/9932.
-- Each quest gets one Diplomatic Measures through PrevQuestID and the other through that quest's NextQuestID
-- (both feed the same "any one of these" prerequisite list), so either faction gets both quests at once.
UPDATE `quest_template_addon` SET `PrevQuestID`=10107, `ExclusiveGroup`=-9927 WHERE `ID`=9927;
UPDATE `quest_template_addon` SET `PrevQuestID`=10108, `ExclusiveGroup`=-9927 WHERE `ID`=9928;
UPDATE `quest_template_addon` SET `NextQuestID`=9927 WHERE `ID`=10108;
UPDATE `quest_template_addon` SET `NextQuestID`=9928 WHERE `ID`=10107;
-- 9931/9932 need 9927; the -9927 group makes that "9927 AND 9928" (as TDB).
UPDATE `quest_template_addon` SET `PrevQuestID`=9927 WHERE `ID` IN (9931,9932);
