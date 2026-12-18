-- Lump 18351 (Not On My Watch! 9918, Nagrand), Herald 2026-12-13.
-- Found (Four): Lump fights, gives up and talks while still lying in his sleeping pose.
-- The dump gave his template a permanent sleep pose (bytes1 stand state 3) plus the aura
-- Self Visual - Sleep Until Cancelled (16093). TDB 8.3.7 has no addon row for him: his sleep
-- comes only from Sleeping Sleep (42648), cast on reset, broken by the fight and removed by his
-- give-up script. The addon row is removed so he stands up when attacked and stays awake after.
DELETE FROM `creature_template_addon` WHERE `entry`=18351;
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `creature` WHERE `id`=18351);
