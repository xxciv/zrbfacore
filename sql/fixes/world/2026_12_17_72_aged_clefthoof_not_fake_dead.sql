-- Vision of the Dead 10252, follow-up to 2026_12_17_71 (Four, 2026-12-17): the Oshu'gun Aged Clefthoof
-- stood up and walked but still showed "Dead" with 0 health. The dump template also has unit_flags3
-- 0x2000 UNIT_FLAG3_FAKE_DEAD ("show as dead"); TDB 8.3.7 has 0. Off on the template, kept per spawn on
-- the 9 northern windroc corpses (creature.unit_flags3 overrides the template when non-zero).
UPDATE `creature_template` SET `unit_flags3`=0 WHERE `entry`=17133;
UPDATE `creature` SET `unit_flags3`=8192 WHERE `id`=17133 AND `map`=530 AND `position_x` > -1300;
UPDATE `creature` SET `unit_flags3`=0 WHERE `id`=17133 AND `map`=530 AND `position_x` <= -1300;
