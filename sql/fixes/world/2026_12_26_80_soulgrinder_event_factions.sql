-- Herald 2026-12-26: Into the Soulgrinder (11000), after _79 started the ritual (Four: the spirits just crowd
-- the altar). The dump gives The Soulgrinder 23019 and the Sundered Spirits 22912 the trigger flag (128) and
-- the Soulgrinder the friendly faction 35, so the spirits (faction 14) can't attack it and act like hidden
-- helpers. TDB 8.3.7: Soulgrinder faction 290, no trigger flag; spirits no trigger flag; Skulloc Soulgrinder
-- 22910 faction 14 (dump 62), so he can attack the player when the ritual ends.
UPDATE `creature_template` SET `faction`=290, `flags_extra`=`flags_extra`&~128 WHERE `entry`=23019;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`&~128 WHERE `entry`=22912;
UPDATE `creature_template` SET `faction`=14 WHERE `entry`=22910;
SELECT `entry`,`faction`,`flags_extra` FROM `creature_template` WHERE `entry` IN (22910,22912,23019) ORDER BY `entry`;
