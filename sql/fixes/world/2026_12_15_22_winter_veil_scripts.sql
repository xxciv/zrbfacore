-- World fixes: Winter Veil toys and rewards that did nothing (2026-12-15)
-- Needs tools/bfa/winter-veil-solo.patch for the Wondervolt script name.
-- 1. Crashin' Thrashin' Racer: the slam script (npc_racer_slam_bunny, makes itself invisible and crashes the
--    racers in its path) sat on the racer itself (27664), so the toy's racer turned invisible at once and the
--    slam bunny (27674, Racer Slam Bunny, summoned by Racer Rocket Slam 49297) had no script. Moved to 27674.
-- 2. PX-238 Winter Wondervolt (trap 180797, spell 26275) had no script: nobody became a Little Helper.
-- 3. Winter Veil Disguise Kit (17712, A Frosty Shake): retail mails it a day after A Smokywood Pastures'
--    Thank You!. Mail templates 108/117 hold the kit, but no quest sent them. Alliance 7045 -> 117,
--    Horde 6984 -> 108, 24 hours later.
-- Safe to run twice.

UPDATE `creature_template` SET `ScriptName`='' WHERE `entry`=27664 AND `ScriptName`='npc_racer_slam_bunny';
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_racer_slam_bunny' WHERE `entry`=27674;

DELETE FROM `spell_script_names` WHERE `spell_id`=26275;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (26275,'spell_winter_veil_px_238_winter_wondervolt');

UPDATE `quest_template_addon` SET `RewardMailTemplateID`=117, `RewardMailDelay`=86400 WHERE `ID`=7045;
UPDATE `quest_template_addon` SET `RewardMailTemplateID`=108, `RewardMailDelay`=86400 WHERE `ID`=6984;
