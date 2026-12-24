-- Bombing Run 11010 / 11102 (Sha'tari Skyguard, Forge Camp: Wrath and Forge Camp: Terror): the Skyguard Bombs
-- (Throw Bomb 40160) only credit a Bombing Run Target Bunny 23118 that sits on a Fel Cannonball Stack 185861 and
-- carries the red mark (40196). In TDB 8.3.7 every bunny is on its stack. Our dump moved the stacks (and their
-- explosion bunnies 23119) but left the target bunnies at TDB's spots about 3 yards underground, so only 3 of our
-- 22 stacks had a bunny on them; the rest were 2-74 yards away and bombing a stack did nothing (Four, 2026-12-24).
-- Fix: one target bunny on each of our 22 stacks (same spot as the stack and its explosion bunny), nearest bunny
-- moved; the 15 left over are removed (22 targets stay, TDB has 17; the quest needs 15, stacks return in 30 s).
UPDATE `creature` SET `position_x`=1637.44, `position_y`=7238.61, `position_z`=368.92 WHERE `guid`=35941 AND `id`=23118; -- stack 3721, was 5.9 yd off
UPDATE `creature` SET `position_x`=1700.51, `position_y`=7342.41, `position_z`=369.97 WHERE `guid`=35989 AND `id`=23118; -- stack 3720, was 2.7 yd off
UPDATE `creature` SET `position_x`=1655.05, `position_y`=7213.13, `position_z`=369.019 WHERE `guid`=35994 AND `id`=23118; -- stack 3723, was 8.6 yd off
UPDATE `creature` SET `position_x`=1524.29, `position_y`=7310.46, `position_z`=367.526 WHERE `guid`=36006 AND `id`=23118; -- stack 3733, was 13.0 yd off
UPDATE `creature` SET `position_x`=3017.99, `position_y`=6887.44, `position_z`=371.044 WHERE `guid`=36010 AND `id`=23118; -- stack 10449, was 11.6 yd off
UPDATE `creature` SET `position_x`=2953.3, `position_y`=6815.57, `position_z`=366.337 WHERE `guid`=36032 AND `id`=23118; -- stack 10525, was 5.4 yd off
UPDATE `creature` SET `position_x`=1600.35, `position_y`=7213.37, `position_z`=369.069 WHERE `guid`=36090 AND `id`=23118; -- stack 3743, was 38.6 yd off
UPDATE `creature` SET `position_x`=1450.85, `position_y`=7302.2, `position_z`=373.374 WHERE `guid`=36149 AND `id`=23118; -- stack 3736, was 6.2 yd off
UPDATE `creature` SET `position_x`=1412.71, `position_y`=7359.56, `position_z`=370.056 WHERE `guid`=36214 AND `id`=23118; -- stack 3740, was 74.4 yd off
UPDATE `creature` SET `position_x`=1338.13, `position_y`=7370.69, `position_z`=367.352 WHERE `guid`=36240 AND `id`=23118; -- stack 3741, was 70.7 yd off
UPDATE `creature` SET `position_x`=2982.85, `position_y`=7069.09, `position_z`=369.394 WHERE `guid`=36264 AND `id`=23118; -- stack 10315, was 22.2 yd off
UPDATE `creature` SET `position_x`=2929.44, `position_y`=7100.34, `position_z`=369.268 WHERE `guid`=36289 AND `id`=23118; -- stack 10180, was 5.9 yd off
UPDATE `creature` SET `position_x`=2786.61, `position_y`=7036.28, `position_z`=370.686 WHERE `guid`=36322 AND `id`=23118; -- stack 69982, was 0.0 yd off
UPDATE `creature` SET `position_x`=3032.07, `position_y`=6827.62, `position_z`=373.079 WHERE `guid`=36417 AND `id`=23118; -- stack 10475, was 8.0 yd off
UPDATE `creature` SET `position_x`=2961.47, `position_y`=6889.23, `position_z`=370.624 WHERE `guid`=36498 AND `id`=23118; -- stack 10548, was 8.9 yd off
UPDATE `creature` SET `position_x`=2929.15, `position_y`=7021.47, `position_z`=367.505 WHERE `guid`=36619 AND `id`=23118; -- stack 10176, was 8.1 yd off
UPDATE `creature` SET `position_x`=1456.56, `position_y`=7203.89, `position_z`=369.286 WHERE `guid`=36628 AND `id`=23118; -- stack 3725, was 9.3 yd off
UPDATE `creature` SET `position_x`=1340.41, `position_y`=7152.84, `position_z`=370.863 WHERE `guid`=36637 AND `id`=23118; -- stack 3742, was 23.1 yd off
UPDATE `creature` SET `position_x`=1502.52, `position_y`=7223.93, `position_z`=370.314 WHERE `guid`=36723 AND `id`=23118; -- stack 3724, was 15.5 yd off
UPDATE `creature` SET `position_x`=2831.69, `position_y`=7012.72, `position_z`=368.46 WHERE `guid`=36739 AND `id`=23118; -- stack 10162, was 9.9 yd off
UPDATE `creature` SET `position_x`=2764.71, `position_y`=7024.45, `position_z`=370.203 WHERE `guid`=36762 AND `id`=23118; -- stack 69981, was 0.0 yd off
UPDATE `creature` SET `position_x`=2824.71, `position_y`=7044.79, `position_z`=369.877 WHERE `guid`=36819 AND `id`=23118; -- stack 69984, was 0.0 yd off
DELETE FROM `creature` WHERE `id`=23118 AND `guid` IN (35973,35998,36007,36178,36210,36241,36242,36435,36441,36540,36621,36632,36635,36766,36836);
SELECT COUNT(*) AS bombing_targets FROM `creature` WHERE `id`=23118;
