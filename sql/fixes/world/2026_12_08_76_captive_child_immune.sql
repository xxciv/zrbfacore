-- Missing Friends 10852 (Terokkar, Veil Skith): the Captive Children 22314 in the cages could be attacked
-- and killed (Four, 2026-12-11). Ours had unit_flags 512 (immune to NPCs only) and no civilian flag.
-- TDB 8.3.7: unit_flags 768 (immune to players and NPCs) and flags_extra 2 (civilian). Set as TDB.
-- Opening a Veil Skith Cage still gives the credit (go_veil_skith_cage C++).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256, `flags_extra`=`flags_extra`|2 WHERE `entry`=22314;
SELECT `entry`,`name`,`faction`,`unit_flags`,`flags_extra` FROM `creature_template` WHERE `entry`=22314;
