-- World fixes: A Smokywood Pastures' Thank You! never offered (Winter Veil) (2026-12-17)
-- Found (Four, 2026-12-17): after turning in You're a Mean One... (7043, Alliance) twice, Wulmort Jinglepocket
-- still only offered You're a Mean One..., never A Smokywood Pastures' Thank You! (7045), so the Winter Veil
-- Disguise Kit mail (needed for A Frosty Shake) never came. 7045 has PrevQuestID 7043 (as TDB 8.3.7), but
-- 7043 is a daily, and the core never records dailies as rewarded (Quest::CanIncreaseRewardedQuestCounters),
-- so the prerequisite can never be met. Same for the Horde pair 6983 -> 6984.
-- Fix: the prerequisite becomes "You're a Mean One... turned in today" (CONDITION_DAILY_QUEST_DONE 43 on
-- quest availability). Right after a turn-in the follow-up is offered as before (7043 NextQuestID 7045).
-- Second cause (Four, 2026-12-17, still not offered after the first version): our dump also has NextQuestID 7045 /
-- 6984 on 7043 / 6983 (TDB 8.3.7: 0); the core turns that into the same "7043 rewarded" requirement on 7045.
-- Cleared; the chain offer after turn-in still comes from quest_template.RewardNextQuest.
-- Safe to run twice.

UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID` IN (7045,6984);
UPDATE `quest_template_addon` SET `NextQuestID`=0 WHERE `ID` IN (7043,6983);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceEntry` IN (7045,6984) AND `ConditionTypeOrReference`=43;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,7045,0,0,43,0,7043,0,0,0,0,0,'','A Smokywood Pastures'' Thank You! (Alliance) - You''re a Mean One... turned in today'),
(19,0,6984,0,0,43,0,6983,0,0,0,0,0,'','A Smokywood Pastures'' Thank You! (Horde) - You''re a Mean One... turned in today');
