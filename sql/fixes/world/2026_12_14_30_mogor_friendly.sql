-- World fixes: Mogor, Hero of the Warmaul, friendly until his fight (Nagrand, Ring of Blood), 2026-12-14
-- Four: Mogor attacked on sight. The dump gave his template (18069) faction 1693 (hostile); TDB 8.3.7 has 35
-- (friendly). His own script turns him hostile for The Ring of Blood: The Final Challenge (9977): action list
-- 1806900 sets faction 14 when the fight starts, and he sets 35 again when he returns home. The dump's gossip menu
-- 18069 (one untranslated French option, never shown: he has no gossip flag) goes too, as TDB (0).
-- Safe to run twice.
UPDATE `creature_template` SET `faction`=35, `gossip_menu_id`=0 WHERE `entry`=18069;
-- check: expect 35 0
SELECT `faction`, `gossip_menu_id` FROM `creature_template` WHERE `entry`=18069;
