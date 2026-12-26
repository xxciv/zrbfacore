-- World fixes: You're a Mean One... no longer offered after A Smokywood Pastures' Thank You! (2026-12-19)
-- Found (Four, 2026-12-19): the daily You're a Mean One... (7043; Horde 6983) was gone the day after Four turned
-- in A Smokywood Pastures' Thank You! (7045 / 6984). quest_template.RewardNextQuest 7043 -> 7045 (also in TDB
-- 8.3.7) makes 7045 the "next quest in chain", and the core hides a quest whose next chain quest is done
-- (Player::SatisfyQuestNextChain), so the daily was locked out for good. Cleared; the Thank You! stays
-- available after a turn-in the same day (2026_12_17_20), it just is no longer pushed in the reward window.
-- Safe to run twice.

UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID` IN (7043,6983);
