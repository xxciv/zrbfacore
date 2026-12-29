-- Shadowmoon Valley: wrong place, right count (Wayfarer directive W9).
-- For these entries we have the same number of spawns as TDB 8.3.7 (and AzerothCore, which matches TDB),
-- but part of ours sat in dump clusters away from TDB's spots (e.g. 10 Enraged Earth Spirits piled up west of
-- Wildhammer Stronghold where TDB has 2). Each unmatched spawn moves to an unmatched TDB spot with TDB's
-- movement, addon and patrol path. Counts unchanged. Crazed Murkblood Miners left to Herald's _29_76; Wildhammer Guards stay in the Stronghold (TDB puts 3 at Invasion Point: Cataclysm).
-- Safe to run twice (absolute values by guid + entry; addon DELETE then INSERT).

-- Wrathwalker 19740: 6 moved
-- Coilskar Cobra 19784: 3 moved
-- Illidari Shocktrooper 19802: 25 moved
-- Enraged Earth Spirit 21050: 24 moved
-- Enraged Air Spirit 21060: 5 moved
-- Enraged Fire Spirit 21061: 15 moved
-- Demon Hunter Initiate 21180: 7 moved
-- Illidari Shadowstalker 21337: 4 moved
-- Felfire Diemetradon 21408: 25 moved
-- Skethyl Owl 21450: 11 moved
-- Greater Felfire Diemetradon 21462: 16 moved
-- Rocknail Flayer 21477: 4 moved
-- Rocknail Ripper 21478: 9 moved
-- Mature Netherwing Drake 21648: 7 moved
-- Illidari Satyr 21656: 3 moved
-- Illidari Overseer 21808: 5 moved
-- Cataclysm Overseer 21961: 5 moved
-- Eclipsion Cavalier 22018: 5 moved
-- Dragonmaw Ascendant 22253: 5 moved
-- Nethermine Flayer 23169: 11 moved
-- Overmine Flayer 23264: 14 moved
-- Nethermine Burster 23285: 4 moved

UPDATE `creature` SET `position_x`=-3182.46,`position_y`=3080.7,`position_z`=133.986,`orientation`=5.55015,`MovementType`=0,`spawndist`=0 WHERE `guid`=71338 AND `id`=19740; -- Wrathwalker, TDB 70633, 75 yd
UPDATE `creature` SET `position_x`=-3319.99,`position_y`=2986.9,`position_z`=172.488,`orientation`=6.21337,`MovementType`=0,`spawndist`=0 WHERE `guid`=72620 AND `id`=19740; -- Wrathwalker, TDB 70654, 338 yd
UPDATE `creature` SET `position_x`=-3083.36,`position_y`=2948.5,`position_z`=90.7153,`orientation`=6.26573,`MovementType`=0,`spawndist`=0 WHERE `guid`=72931 AND `id`=19740; -- Wrathwalker, TDB 70623, 59 yd
UPDATE `creature` SET `position_x`=-3286.87,`position_y`=2855.22,`position_z`=125.839,`orientation`=0.15708,`MovementType`=0,`spawndist`=0 WHERE `guid`=72935 AND `id`=19740; -- Wrathwalker, TDB 70649, 85 yd
UPDATE `creature` SET `position_x`=-3046.35,`position_y`=2986.17,`position_z`=91.983,`orientation`=6.14356,`MovementType`=0,`spawndist`=0 WHERE `guid`=72948 AND `id`=19740; -- Wrathwalker, TDB 70622, 116 yd
UPDATE `creature` SET `position_x`=-3154.07,`position_y`=2818.38,`position_z`=86.9627,`orientation`=0.261799,`MovementType`=0,`spawndist`=0 WHERE `guid`=72952 AND `id`=19740; -- Wrathwalker, TDB 70630, 70 yd
UPDATE `creature` SET `position_x`=-2782.89,`position_y`=1390.15,`position_z`=38.6297,`orientation`=0.725185,`MovementType`=1,`spawndist`=5 WHERE `guid`=63302 AND `id`=19784; -- Coilskar Cobra, TDB 70801, 66 yd
UPDATE `creature` SET `position_x`=-2791.7,`position_y`=1396.92,`position_z`=39.2828,`orientation`=1.85807,`MovementType`=1,`spawndist`=5 WHERE `guid`=63903 AND `id`=19784; -- Coilskar Cobra, TDB 70802, 84 yd
UPDATE `creature` SET `position_x`=-2849.81,`position_y`=1240.21,`position_z`=6.8073,`orientation`=4.4434,`MovementType`=1,`spawndist`=5 WHERE `guid`=73215 AND `id`=19784; -- Coilskar Cobra, TDB 70805, 502 yd
UPDATE `creature` SET `position_x`=-4059.53,`position_y`=2524.09,`position_z`=134.888,`orientation`=6.21337,`MovementType`=0,`spawndist`=0 WHERE `guid`=71292 AND `id`=19802; -- Illidari Shocktrooper, TDB 70900, 328 yd
UPDATE `creature` SET `position_x`=-4082.54,`position_y`=2506.97,`position_z`=140.22,`orientation`=0.331613,`MovementType`=0,`spawndist`=0 WHERE `guid`=71301 AND `id`=19802; -- Illidari Shocktrooper, TDB 70901, 424 yd
UPDATE `creature` SET `position_x`=-4027.03,`position_y`=2752.2,`position_z`=178.543,`orientation`=3.10433,`MovementType`=1,`spawndist`=5 WHERE `guid`=71302 AND `id`=19802; -- Illidari Shocktrooper, TDB 70894, 477 yd
UPDATE `creature` SET `position_x`=-3889.82,`position_y`=2515.52,`position_z`=90.8502,`orientation`=4.15388,`MovementType`=0,`spawndist`=0 WHERE `guid`=72834 AND `id`=19802; -- Illidari Shocktrooper, TDB 70910, 69 yd
UPDATE `creature` SET `position_x`=-3965.08,`position_y`=2542.71,`position_z`=150.98,`orientation`=0.831668,`MovementType`=1,`spawndist`=5 WHERE `guid`=72836 AND `id`=19802; -- Illidari Shocktrooper, TDB 70905, 234 yd
UPDATE `creature` SET `position_x`=-4010.4,`position_y`=2585.57,`position_z`=115.348,`orientation`=0.338426,`MovementType`=1,`spawndist`=5 WHERE `guid`=72838 AND `id`=19802; -- Illidari Shocktrooper, TDB 70904, 311 yd
UPDATE `creature` SET `position_x`=-3889.89,`position_y`=2645.83,`position_z`=104.938,`orientation`=0.778699,`MovementType`=1,`spawndist`=5 WHERE `guid`=72840 AND `id`=19802; -- Illidari Shocktrooper, TDB 70913, 87 yd
UPDATE `creature` SET `position_x`=-4020.41,`position_y`=2660.25,`position_z`=124.775,`orientation`=3.65565,`MovementType`=1,`spawndist`=5 WHERE `guid`=72843 AND `id`=19802; -- Illidari Shocktrooper, TDB 70897, 386 yd
UPDATE `creature` SET `position_x`=-3959.84,`position_y`=2614.4,`position_z`=104.996,`orientation`=0.838165,`MovementType`=1,`spawndist`=5 WHERE `guid`=72845 AND `id`=19802; -- Illidari Shocktrooper, TDB 70908, 279 yd
UPDATE `creature` SET `position_x`=-3955.16,`position_y`=2481.05,`position_z`=115.563,`orientation`=0.122173,`MovementType`=0,`spawndist`=0 WHERE `guid`=72851 AND `id`=19802; -- Illidari Shocktrooper, TDB 70906, 152 yd
UPDATE `creature` SET `position_x`=-3954.51,`position_y`=2508.52,`position_z`=113.783,`orientation`=0.191986,`MovementType`=0,`spawndist`=0 WHERE `guid`=72852 AND `id`=19802; -- Illidari Shocktrooper, TDB 70907, 188 yd
UPDATE `creature` SET `position_x`=-4095.23,`position_y`=2562.57,`position_z`=139.111,`orientation`=0.279253,`MovementType`=0,`spawndist`=0 WHERE `guid`=72856 AND `id`=19802; -- Illidari Shocktrooper, TDB 70902, 458 yd
UPDATE `creature` SET `position_x`=-4067.48,`position_y`=2561.03,`position_z`=134.446,`orientation`=0.034907,`MovementType`=0,`spawndist`=0 WHERE `guid`=72858 AND `id`=19802; -- Illidari Shocktrooper, TDB 70922, 400 yd
UPDATE `creature` SET `position_x`=-3983.98,`position_y`=2689.68,`position_z`=127.092,`orientation`=1.04947,`MovementType`=1,`spawndist`=5 WHERE `guid`=72861 AND `id`=19802; -- Illidari Shocktrooper, TDB 70893, 367 yd
UPDATE `creature` SET `position_x`=-4053.54,`position_y`=2622.81,`position_z`=127.818,`orientation`=1.84822,`MovementType`=1,`spawndist`=5 WHERE `guid`=72863 AND `id`=19802; -- Illidari Shocktrooper, TDB 70917, 422 yd
UPDATE `creature` SET `position_x`=-3760.71,`position_y`=2618.22,`position_z`=93.317,`orientation`=0.773393,`MovementType`=1,`spawndist`=5 WHERE `guid`=72864 AND `id`=19802; -- Illidari Shocktrooper, TDB 70916, 27 yd
UPDATE `creature` SET `position_x`=-3642.69,`position_y`=2611.42,`position_z`=76.5276,`orientation`=2.43286,`MovementType`=1,`spawndist`=5 WHERE `guid`=72869 AND `id`=19802; -- Illidari Shocktrooper, TDB 70919, 17 yd
UPDATE `creature` SET `position_x`=-3925.03,`position_y`=2641.81,`position_z`=106.691,`orientation`=3.54006,`MovementType`=2,`spawndist`=0 WHERE `guid`=72873 AND `id`=19802; -- Illidari Shocktrooper, TDB 70909, 263 yd
UPDATE `creature` SET `position_x`=-3886.51,`position_y`=2730.46,`position_z`=144.556,`orientation`=4.13413,`MovementType`=1,`spawndist`=5 WHERE `guid`=72875 AND `id`=19802; -- Illidari Shocktrooper, TDB 70915, 294 yd
UPDATE `creature` SET `position_x`=-3893.69,`position_y`=2680.28,`position_z`=121.209,`orientation`=0.552806,`MovementType`=1,`spawndist`=5 WHERE `guid`=72878 AND `id`=19802; -- Illidari Shocktrooper, TDB 70914, 259 yd
UPDATE `creature` SET `position_x`=-4086.45,`position_y`=2531.97,`position_z`=138.208,`orientation`=2.91501,`MovementType`=0,`spawndist`=0 WHERE `guid`=72880 AND `id`=19802; -- Illidari Shocktrooper, TDB 70899, 441 yd
UPDATE `creature` SET `position_x`=-4048.31,`position_y`=2688.5,`position_z`=137.867,`orientation`=1.49507,`MovementType`=1,`spawndist`=5 WHERE `guid`=72884 AND `id`=19802; -- Illidari Shocktrooper, TDB 70896, 456 yd
UPDATE `creature` SET `position_x`=-4060.91,`position_y`=2576.94,`position_z`=131.356,`orientation`=2.12411,`MovementType`=2,`spawndist`=0 WHERE `guid`=74111 AND `id`=19802; -- Illidari Shocktrooper, TDB 70921, 391 yd
UPDATE `creature` SET `position_x`=-4065.62,`position_y`=2760.92,`position_z`=173.36,`orientation`=0.84761,`MovementType`=1,`spawndist`=5 WHERE `guid`=74112 AND `id`=19802; -- Illidari Shocktrooper, TDB 70895, 526 yd
UPDATE `creature` SET `position_x`=-4060.94,`position_y`=2605.23,`position_z`=131.124,`orientation`=5.41275,`MovementType`=1,`spawndist`=5 WHERE `guid`=74113 AND `id`=19802; -- Illidari Shocktrooper, TDB 70898, 430 yd
UPDATE `creature` SET `position_x`=-3833.01,`position_y`=1561.89,`position_z`=42.2378,`orientation`=5.18968,`MovementType`=2,`spawndist`=0 WHERE `guid`=71231 AND `id`=21050; -- Enraged Earth Spirit, TDB 106460, 70 yd
UPDATE `creature` SET `position_x`=-3768.28,`position_y`=1611.41,`position_z`=42.0603,`orientation`=1.76327,`MovementType`=1,`spawndist`=5 WHERE `guid`=71234 AND `id`=21050; -- Enraged Earth Spirit, TDB 106459, 237 yd
UPDATE `creature` SET `position_x`=-3866.74,`position_y`=1336.03,`position_z`=42.7486,`orientation`=2.14247,`MovementType`=2,`spawndist`=0 WHERE `guid`=71235 AND `id`=21050; -- Enraged Earth Spirit, TDB 106409, 68 yd
UPDATE `creature` SET `position_x`=-3473.86,`position_y`=1639.24,`position_z`=53.9217,`orientation`=1.46985,`MovementType`=1,`spawndist`=5 WHERE `guid`=71259 AND `id`=21050; -- Enraged Earth Spirit, TDB 106454, 144 yd
UPDATE `creature` SET `position_x`=-3328.62,`position_y`=1641.06,`position_z`=89.9,`orientation`=2.59389,`MovementType`=1,`spawndist`=5 WHERE `guid`=71262 AND `id`=21050; -- Enraged Earth Spirit, TDB 106441, 339 yd
UPDATE `creature` SET `position_x`=-3749.21,`position_y`=1753.94,`position_z`=83.4297,`orientation`=5.96163,`MovementType`=1,`spawndist`=5 WHERE `guid`=72723 AND `id`=21050; -- Enraged Earth Spirit, TDB 106427, 50 yd
UPDATE `creature` SET `position_x`=-3217.03,`position_y`=1614.58,`position_z`=70.6184,`orientation`=2.13346,`MovementType`=1,`spawndist`=5 WHERE `guid`=72729 AND `id`=21050; -- Enraged Earth Spirit, TDB 106444, 434 yd
UPDATE `creature` SET `position_x`=-3418.54,`position_y`=1716.53,`position_z`=106.613,`orientation`=2.20875,`MovementType`=1,`spawndist`=5 WHERE `guid`=72732 AND `id`=21050; -- Enraged Earth Spirit, TDB 106440, 182 yd
UPDATE `creature` SET `position_x`=-3186.01,`position_y`=1480.49,`position_z`=55.147,`orientation`=4.98156,`MovementType`=2,`spawndist`=0 WHERE `guid`=72733 AND `id`=21050; -- Enraged Earth Spirit, TDB 106448, 558 yd
UPDATE `creature` SET `position_x`=-3747.35,`position_y`=1896.42,`position_z`=104.948,`orientation`=0.701709,`MovementType`=1,`spawndist`=5 WHERE `guid`=72735 AND `id`=21050; -- Enraged Earth Spirit, TDB 106433, 35 yd
UPDATE `creature` SET `position_x`=-3417.78,`position_y`=1652.07,`position_z`=111.668,`orientation`=3.50989,`MovementType`=1,`spawndist`=5 WHERE `guid`=72737 AND `id`=21050; -- Enraged Earth Spirit, TDB 106443, 243 yd
UPDATE `creature` SET `position_x`=-3234.64,`position_y`=1496.7,`position_z`=53.6191,`orientation`=2.07511,`MovementType`=2,`spawndist`=0 WHERE `guid`=72738 AND `id`=21050; -- Enraged Earth Spirit, TDB 106446, 515 yd
UPDATE `creature` SET `position_x`=-3750.26,`position_y`=1813.89,`position_z`=89.6853,`orientation`=2.48003,`MovementType`=1,`spawndist`=5 WHERE `guid`=72740 AND `id`=21050; -- Enraged Earth Spirit, TDB 106428, 94 yd
UPDATE `creature` SET `position_x`=-3466.11,`position_y`=1809.79,`position_z`=103.944,`orientation`=6.22427,`MovementType`=1,`spawndist`=5 WHERE `guid`=72741 AND `id`=21050; -- Enraged Earth Spirit, TDB 106438, 48 yd
UPDATE `creature` SET `position_x`=-3348.61,`position_y`=1750.61,`position_z`=101.406,`orientation`=0.831706,`MovementType`=1,`spawndist`=5 WHERE `guid`=72742 AND `id`=21050; -- Enraged Earth Spirit, TDB 106439, 207 yd
UPDATE `creature` SET `position_x`=-3286.54,`position_y`=1686.47,`position_z`=75.6401,`orientation`=0.366946,`MovementType`=1,`spawndist`=5 WHERE `guid`=72765 AND `id`=21050; -- Enraged Earth Spirit, TDB 106442, 332 yd
UPDATE `creature` SET `position_x`=-3181.77,`position_y`=1512.9,`position_z`=61.2214,`orientation`=2.29262,`MovementType`=1,`spawndist`=5 WHERE `guid`=73279 AND `id`=21050; -- Enraged Earth Spirit, TDB 106445, 102 yd
UPDATE `creature` SET `position_x`=-3149.65,`position_y`=1385.47,`position_z`=12.661,`orientation`=5.95624,`MovementType`=1,`spawndist`=5 WHERE `guid`=73316 AND `id`=21050; -- Enraged Earth Spirit, TDB 106450, 95 yd
UPDATE `creature` SET `position_x`=-3182.7,`position_y`=1314.61,`position_z`=23.5287,`orientation`=0.468016,`MovementType`=2,`spawndist`=0 WHERE `guid`=73430 AND `id`=21050; -- Enraged Earth Spirit, TDB 106451, 53 yd
UPDATE `creature` SET `position_x`=-3254.08,`position_y`=1315.39,`position_z`=66.9697,`orientation`=4.71239,`MovementType`=1,`spawndist`=5 WHERE `guid`=73805 AND `id`=21050; -- Enraged Earth Spirit, TDB 106452, 743 yd
UPDATE `creature` SET `position_x`=-3878.6,`position_y`=1180.44,`position_z`=72.4859,`orientation`=2.53073,`MovementType`=1,`spawndist`=5 WHERE `guid`=73818 AND `id`=21050; -- Enraged Earth Spirit, TDB 106415, 135 yd
UPDATE `creature` SET `position_x`=-3819.02,`position_y`=1653.58,`position_z`=74.8555,`orientation`=4.49789,`MovementType`=1,`spawndist`=5 WHERE `guid`=73867 AND `id`=21050; -- Enraged Earth Spirit, TDB 106424, 263 yd
UPDATE `creature` SET `position_x`=-3814.05,`position_y`=1717.88,`position_z`=93.483,`orientation`=2.57839,`MovementType`=1,`spawndist`=5 WHERE `guid`=73873 AND `id`=21050; -- Enraged Earth Spirit, TDB 106425, 326 yd
UPDATE `creature` SET `position_x`=-3883.6,`position_y`=1587.64,`position_z`=81.933,`orientation`=4.34951,`MovementType`=1,`spawndist`=5 WHERE `guid`=73931 AND `id`=21050; -- Enraged Earth Spirit, TDB 106422, 87 yd
UPDATE `creature` SET `position_x`=-3037.59,`position_y`=391.485,`position_z`=0.10729,`orientation`=0.655917,`MovementType`=1,`spawndist`=5 WHERE `guid`=73686 AND `id`=21060; -- Enraged Air Spirit, TDB 73984, 992 yd
UPDATE `creature` SET `position_x`=-3913.8,`position_y`=666.605,`position_z`=0.93066,`orientation`=5.28623,`MovementType`=1,`spawndist`=5 WHERE `guid`=73690 AND `id`=21060; -- Enraged Air Spirit, TDB 73985, 144 yd
UPDATE `creature` SET `position_x`=-3024.56,`position_y`=393.694,`position_z`=1.57099,`orientation`=4.72479,`MovementType`=1,`spawndist`=5 WHERE `guid`=73702 AND `id`=21060; -- Enraged Air Spirit, TDB 73983, 1041 yd
UPDATE `creature` SET `position_x`=-2974.29,`position_y`=333.244,`position_z`=-10.392,`orientation`=2.72159,`MovementType`=1,`spawndist`=5 WHERE `guid`=73712 AND `id`=21060; -- Enraged Air Spirit, TDB 73982, 1172 yd
UPDATE `creature` SET `position_x`=-2999.53,`position_y`=267.444,`position_z`=-5.3586,`orientation`=0.717728,`MovementType`=1,`spawndist`=5 WHERE `guid`=73716 AND `id`=21060; -- Enraged Air Spirit, TDB 73981, 1193 yd
UPDATE `creature` SET `position_x`=-3873.48,`position_y`=1528.28,`position_z`=40.611,`orientation`=3.78045,`MovementType`=1,`spawndist`=5 WHERE `guid`=71232 AND `id`=21061; -- Enraged Fire Spirit, TDB 106369, 38 yd
UPDATE `creature` SET `position_x`=-3655.4,`position_y`=1558.27,`position_z`=49.4238,`orientation`=3.34238,`MovementType`=1,`spawndist`=5 WHERE `guid`=71239 AND `id`=21061; -- Enraged Fire Spirit, TDB 106378, 16 yd
UPDATE `creature` SET `position_x`=-3710.82,`position_y`=1516.76,`position_z`=48.4062,`orientation`=1.64677,`MovementType`=1,`spawndist`=5 WHERE `guid`=71241 AND `id`=21061; -- Enraged Fire Spirit, TDB 106374, 33 yd
UPDATE `creature` SET `position_x`=-3718.24,`position_y`=1584.41,`position_z`=43.832,`orientation`=2.1266,`MovementType`=1,`spawndist`=5 WHERE `guid`=71250 AND `id`=21061; -- Enraged Fire Spirit, TDB 106375, 58 yd
UPDATE `creature` SET `position_x`=-3512.37,`position_y`=1657.09,`position_z`=46.5084,`orientation`=0.812379,`MovementType`=2,`spawndist`=0 WHERE `guid`=71253 AND `id`=21061; -- Enraged Fire Spirit, TDB 106388, 128 yd
UPDATE `creature` SET `position_x`=-3778.27,`position_y`=1549.23,`position_z`=45.3244,`orientation`=5.32437,`MovementType`=1,`spawndist`=5 WHERE `guid`=71256 AND `id`=21061; -- Enraged Fire Spirit, TDB 106373, 301 yd
UPDATE `creature` SET `position_x`=-3607.61,`position_y`=1725.36,`position_z`=39.6476,`orientation`=1.57954,`MovementType`=2,`spawndist`=0 WHERE `guid`=72727 AND `id`=21061; -- Enraged Fire Spirit, TDB 106384, 50 yd
UPDATE `creature` SET `position_x`=-3567.78,`position_y`=1687.13,`position_z`=39.196,`orientation`=0.580259,`MovementType`=2,`spawndist`=0 WHERE `guid`=72730 AND `id`=21061; -- Enraged Fire Spirit, TDB 106383, 74 yd
UPDATE `creature` SET `position_x`=-3692.61,`position_y`=1653.05,`position_z`=39.5606,`orientation`=5.04862,`MovementType`=2,`spawndist`=0 WHERE `guid`=72731 AND `id`=21061; -- Enraged Fire Spirit, TDB 106379, 158 yd
UPDATE `creature` SET `position_x`=-3514.87,`position_y`=1579.91,`position_z`=46.9587,`orientation`=2.1356,`MovementType`=1,`spawndist`=5 WHERE `guid`=72734 AND `id`=21061; -- Enraged Fire Spirit, TDB 106387, 213 yd
UPDATE `creature` SET `position_x`=-3016.8,`position_y`=1379.48,`position_z`=11.4796,`orientation`=3.46588,`MovementType`=2,`spawndist`=0 WHERE `guid`=73284 AND `id`=21061; -- Enraged Fire Spirit, TDB 106405, 71 yd
UPDATE `creature` SET `position_x`=-3806.79,`position_y`=1549.52,`position_z`=37.9821,`orientation`=0.420714,`MovementType`=2,`spawndist`=0 WHERE `guid`=73289 AND `id`=21061; -- Enraged Fire Spirit, TDB 106370, 782 yd
UPDATE `creature` SET `position_x`=-3963.22,`position_y`=1303.42,`position_z`=39.7245,`orientation`=1.64708,`MovementType`=2,`spawndist`=0 WHERE `guid`=73815 AND `id`=21061; -- Enraged Fire Spirit, TDB 106361, 49 yd
UPDATE `creature` SET `position_x`=-3854.83,`position_y`=1443.3,`position_z`=40.571,`orientation`=1.32575,`MovementType`=2,`spawndist`=0 WHERE `guid`=73816 AND `id`=21061; -- Enraged Fire Spirit, TDB 106368, 137 yd
UPDATE `creature` SET `position_x`=-3946.14,`position_y`=1516.71,`position_z`=40.2113,`orientation`=0.986133,`MovementType`=1,`spawndist`=5 WHERE `guid`=73834 AND `id`=21061; -- Enraged Fire Spirit, TDB 106371, 195 yd
UPDATE `creature` SET `position_x`=-3725.13,`position_y`=464.207,`position_z`=104.056,`orientation`=2.76754,`MovementType`=0,`spawndist`=0 WHERE `guid`=76670 AND `id`=21180; -- Demon Hunter Initiate, TDB 32696, 47 yd
UPDATE `creature` SET `position_x`=-3732.71,`position_y`=468.205,`position_z`=104.064,`orientation`=5.71749,`MovementType`=0,`spawndist`=0 WHERE `guid`=76676 AND `id`=21180; -- Demon Hunter Initiate, TDB 32695, 154 yd
UPDATE `creature` SET `position_x`=-3799.2,`position_y`=269.539,`position_z`=120.647,`orientation`=4.52324,`MovementType`=2,`spawndist`=0 WHERE `guid`=76679 AND `id`=21180; -- Demon Hunter Initiate, TDB 74292, 49 yd
UPDATE `creature` SET `position_x`=-3828.73,`position_y`=286.632,`position_z`=120.695,`orientation`=4.18879,`MovementType`=0,`spawndist`=0 WHERE `guid`=76682 AND `id`=21180; -- Demon Hunter Initiate, TDB 74295, 20 yd
UPDATE `creature` SET `position_x`=-3794.57,`position_y`=427.432,`position_z`=104.227,`orientation`=1.68447,`MovementType`=0,`spawndist`=0 WHERE `guid`=77392 AND `id`=21180; -- Demon Hunter Initiate, TDB 32700, 83 yd
UPDATE `creature` SET `position_x`=-3794.49,`position_y`=430.153,`position_z`=104.18,`orientation`=4.66584,`MovementType`=0,`spawndist`=0 WHERE `guid`=77393 AND `id`=21180; -- Demon Hunter Initiate, TDB 32699, 119 yd
UPDATE `creature` SET `position_x`=-3901.63,`position_y`=306.733,`position_z`=137.146,`orientation`=1.51844,`MovementType`=2,`spawndist`=0 WHERE `guid`=77394 AND `id`=21180; -- Demon Hunter Initiate, TDB 74284, 70 yd
UPDATE `creature` SET `position_x`=-4037.65,`position_y`=2510.24,`position_z`=133.187,`orientation`=1.87205,`MovementType`=1,`spawndist`=5 WHERE `guid`=72837 AND `id`=21337; -- Illidari Shadowstalker, TDB 74712, 240 yd
UPDATE `creature` SET `position_x`=-3796.88,`position_y`=2615.17,`position_z`=90.8896,`orientation`=3.07821,`MovementType`=1,`spawndist`=5 WHERE `guid`=72854 AND `id`=21337; -- Illidari Shadowstalker, TDB 74710, 115 yd
UPDATE `creature` SET `position_x`=-3699.33,`position_y`=2662.49,`position_z`=108.963,`orientation`=0.203721,`MovementType`=1,`spawndist`=5 WHERE `guid`=72860 AND `id`=21337; -- Illidari Shadowstalker, TDB 74711, 82 yd
UPDATE `creature` SET `position_x`=-4082.33,`position_y`=2545.31,`position_z`=137.611,`orientation`=2.89993,`MovementType`=1,`spawndist`=5 WHERE `guid`=72876 AND `id`=21337; -- Illidari Shadowstalker, TDB 74709, 437 yd
UPDATE `creature` SET `position_x`=-4255.41,`position_y`=1927.11,`position_z`=92.8555,`orientation`=4.43562,`MovementType`=1,`spawndist`=5 WHERE `guid`=71273 AND `id`=21408; -- Felfire Diemetradon, TDB 74936, 749 yd
UPDATE `creature` SET `position_x`=-4224.71,`position_y`=1889.53,`position_z`=106.932,`orientation`=0.031606,`MovementType`=1,`spawndist`=5 WHERE `guid`=71274 AND `id`=21408; -- Felfire Diemetradon, TDB 74937, 725 yd
UPDATE `creature` SET `position_x`=-3317.44,`position_y`=2582.21,`position_z`=56.6214,`orientation`=5.43015,`MovementType`=1,`spawndist`=5 WHERE `guid`=72659 AND `id`=21408; -- Felfire Diemetradon, TDB 74905, 63 yd
UPDATE `creature` SET `position_x`=-3379.4,`position_y`=2454.86,`position_z`=57.0621,`orientation`=1.54628,`MovementType`=1,`spawndist`=5 WHERE `guid`=72668 AND `id`=21408; -- Felfire Diemetradon, TDB 74897, 18 yd
UPDATE `creature` SET `position_x`=-4291.72,`position_y`=1874.5,`position_z`=121.636,`orientation`=2.31754,`MovementType`=1,`spawndist`=5 WHERE `guid`=72680 AND `id`=21408; -- Felfire Diemetradon, TDB 74935, 808 yd
UPDATE `creature` SET `position_x`=-2971.93,`position_y`=2344.91,`position_z`=50.7162,`orientation`=5.3441,`MovementType`=1,`spawndist`=5 WHERE `guid`=72778 AND `id`=21408; -- Felfire Diemetradon, TDB 74915, 593 yd
UPDATE `creature` SET `position_x`=-2986,`position_y`=2380,`position_z`=50.2,`orientation`=3,`MovementType`=0,`spawndist`=0 WHERE `guid`=72804 AND `id`=21408; -- Felfire Diemetradon, TDB 74909, 584 yd
UPDATE `creature` SET `position_x`=-2957.42,`position_y`=2311.76,`position_z`=61.0361,`orientation`=3.08107,`MovementType`=1,`spawndist`=5 WHERE `guid`=72805 AND `id`=21408; -- Felfire Diemetradon, TDB 74913, 609 yd
UPDATE `creature` SET `position_x`=-4245.31,`position_y`=1941.5,`position_z`=84.8954,`orientation`=4.74168,`MovementType`=1,`spawndist`=5 WHERE `guid`=72810 AND `id`=21408; -- Felfire Diemetradon, TDB 74938, 719 yd
UPDATE `creature` SET `position_x`=-3398.72,`position_y`=2480.1,`position_z`=50.59,`orientation`=3.34428,`MovementType`=1,`spawndist`=5 WHERE `guid`=72894 AND `id`=21408; -- Felfire Diemetradon, TDB 74898, 57 yd
UPDATE `creature` SET `position_x`=-3339.59,`position_y`=2583.09,`position_z`=59.8406,`orientation`=3.53777,`MovementType`=0,`spawndist`=0 WHERE `guid`=72895 AND `id`=21408; -- Felfire Diemetradon, TDB 74941, 132 yd
UPDATE `creature` SET `position_x`=-3414.9,`position_y`=2485.19,`position_z`=50.4778,`orientation`=0.908306,`MovementType`=1,`spawndist`=5 WHERE `guid`=72896 AND `id`=21408; -- Felfire Diemetradon, TDB 74894, 20 yd
UPDATE `creature` SET `position_x`=-3438.7,`position_y`=2573.76,`position_z`=57.0488,`orientation`=3.49932,`MovementType`=0,`spawndist`=0 WHERE `guid`=72897 AND `id`=21408; -- Felfire Diemetradon, TDB 74939, 37 yd
UPDATE `creature` SET `position_x`=-3358.57,`position_y`=2511.62,`position_z`=50.9488,`orientation`=1.74943,`MovementType`=1,`spawndist`=5 WHERE `guid`=72906 AND `id`=21408; -- Felfire Diemetradon, TDB 74903, 19 yd
UPDATE `creature` SET `position_x`=-3356.9,`position_y`=2580.66,`position_z`=58.9447,`orientation`=3.11087,`MovementType`=0,`spawndist`=0 WHERE `guid`=72910 AND `id`=21408; -- Felfire Diemetradon, TDB 74942, 31 yd
UPDATE `creature` SET `position_x`=-2982.89,`position_y`=2376.77,`position_z`=50.4662,`orientation`=4.62456,`MovementType`=1,`spawndist`=5 WHERE `guid`=72991 AND `id`=21408; -- Felfire Diemetradon, TDB 74911, 19 yd
UPDATE `creature` SET `position_x`=-2945.2,`position_y`=2371.67,`position_z`=49.9662,`orientation`=4.77938,`MovementType`=1,`spawndist`=5 WHERE `guid`=72992 AND `id`=21408; -- Felfire Diemetradon, TDB 74910, 17 yd
UPDATE `creature` SET `position_x`=-2982,`position_y`=2358,`position_z`=50.1,`orientation`=5,`MovementType`=0,`spawndist`=0 WHERE `guid`=73020 AND `id`=21408; -- Felfire Diemetradon, TDB 74908, 33 yd
UPDATE `creature` SET `position_x`=-2975.59,`position_y`=2305.87,`position_z`=60.4457,`orientation`=5.61482,`MovementType`=1,`spawndist`=5 WHERE `guid`=73055 AND `id`=21408; -- Felfire Diemetradon, TDB 74914, 382 yd
UPDATE `creature` SET `position_x`=-3344.42,`position_y`=2206.38,`position_z`=73.5417,`orientation`=4.41749,`MovementType`=1,`spawndist`=5 WHERE `guid`=73060 AND `id`=21408; -- Felfire Diemetradon, TDB 74944, 18 yd
UPDATE `creature` SET `position_x`=-3386.51,`position_y`=2252.14,`position_z`=68.2237,`orientation`=1.53797,`MovementType`=1,`spawndist`=5 WHERE `guid`=73063 AND `id`=21408; -- Felfire Diemetradon, TDB 74892, 20 yd
UPDATE `creature` SET `position_x`=-4207.86,`position_y`=1747.11,`position_z`=89.9953,`orientation`=0.284518,`MovementType`=1,`spawndist`=5 WHERE `guid`=73884 AND `id`=21408; -- Felfire Diemetradon, TDB 74920, 194 yd
UPDATE `creature` SET `position_x`=-4246.67,`position_y`=1676.1,`position_z`=89.4346,`orientation`=4.74895,`MovementType`=1,`spawndist`=5 WHERE `guid`=73915 AND `id`=21408; -- Felfire Diemetradon, TDB 74933, 26 yd
UPDATE `creature` SET `position_x`=-4236.46,`position_y`=1640.41,`position_z`=101.072,`orientation`=5.55253,`MovementType`=1,`spawndist`=5 WHERE `guid`=73916 AND `id`=21408; -- Felfire Diemetradon, TDB 74931, 102 yd
UPDATE `creature` SET `position_x`=-4157.51,`position_y`=1711.88,`position_z`=93.3907,`orientation`=2.39378,`MovementType`=1,`spawndist`=5 WHERE `guid`=73918 AND `id`=21408; -- Felfire Diemetradon, TDB 74925, 20 yd
UPDATE `creature` SET `position_x`=-3023,`position_y`=2278,`position_z`=64.62,`orientation`=2,`MovementType`=0,`spawndist`=0 WHERE `guid`=72993 AND `id`=21450; -- Skethyl Owl, TDB 75177, 72 yd
UPDATE `creature` SET `position_x`=-3017.9,`position_y`=2121.26,`position_z`=88.569,`orientation`=0.298571,`MovementType`=1,`spawndist`=5 WHERE `guid`=73026 AND `id`=21450; -- Skethyl Owl, TDB 75181, 94 yd
UPDATE `creature` SET `position_x`=-3134,`position_y`=2121,`position_z`=79.81,`orientation`=3,`MovementType`=0,`spawndist`=0 WHERE `guid`=73044 AND `id`=21450; -- Skethyl Owl, TDB 75174, 115 yd
UPDATE `creature` SET `position_x`=-3107,`position_y`=2089,`position_z`=84.82,`orientation`=0,`MovementType`=0,`spawndist`=0 WHERE `guid`=73046 AND `id`=21450; -- Skethyl Owl, TDB 75170, 186 yd
UPDATE `creature` SET `position_x`=-3109.78,`position_y`=2175.27,`position_z`=74.6279,`orientation`=3.63846,`MovementType`=1,`spawndist`=5 WHERE `guid`=73054 AND `id`=21450; -- Skethyl Owl, TDB 75168, 53 yd
UPDATE `creature` SET `position_x`=-4100.58,`position_y`=1817.53,`position_z`=114.524,`orientation`=4.27153,`MovementType`=1,`spawndist`=5 WHERE `guid`=73907 AND `id`=21450; -- Skethyl Owl, TDB 75187, 65 yd
UPDATE `creature` SET `position_x`=-4165.79,`position_y`=1862.67,`position_z`=104.911,`orientation`=6.06955,`MovementType`=1,`spawndist`=5 WHERE `guid`=73938 AND `id`=21450; -- Skethyl Owl, TDB 75189, 146 yd
UPDATE `creature` SET `position_x`=-4199.08,`position_y`=1812.25,`position_z`=126.627,`orientation`=1.95495,`MovementType`=1,`spawndist`=5 WHERE `guid`=73943 AND `id`=21450; -- Skethyl Owl, TDB 75188, 178 yd
UPDATE `creature` SET `position_x`=-3022.05,`position_y`=2053.77,`position_z`=97.3489,`orientation`=4.18958,`MovementType`=1,`spawndist`=5 WHERE `guid`=73950 AND `id`=21450; -- Skethyl Owl, TDB 75182, 1004 yd
UPDATE `creature` SET `position_x`=-2974.2,`position_y`=2153.31,`position_z`=98.5607,`orientation`=5.89376,`MovementType`=1,`spawndist`=5 WHERE `guid`=73964 AND `id`=21450; -- Skethyl Owl, TDB 75180, 1101 yd
UPDATE `creature` SET `position_x`=-3046.15,`position_y`=2030.26,`position_z`=97.4177,`orientation`=5.08957,`MovementType`=1,`spawndist`=5 WHERE `guid`=73979 AND `id`=21450; -- Skethyl Owl, TDB 75185, 919 yd
UPDATE `creature` SET `position_x`=-4557.09,`position_y`=1126.68,`position_z`=-13.9123,`orientation`=2.74695,`MovementType`=1,`spawndist`=5 WHERE `guid`=71172 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75345, 1128 yd
UPDATE `creature` SET `position_x`=-4507.62,`position_y`=1139.32,`position_z`=39.253,`orientation`=1.74943,`MovementType`=1,`spawndist`=5 WHERE `guid`=71174 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75344, 1075 yd
UPDATE `creature` SET `position_x`=-4437.72,`position_y`=1063.4,`position_z`=40.9906,`orientation`=5.83178,`MovementType`=1,`spawndist`=5 WHERE `guid`=71177 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75336, 958 yd
UPDATE `creature` SET `position_x`=-4412.1,`position_y`=1026.74,`position_z`=40.4573,`orientation`=0.740345,`MovementType`=1,`spawndist`=5 WHERE `guid`=71178 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75337, 904 yd
UPDATE `creature` SET `position_x`=-2960.25,`position_y`=1148.53,`position_z`=-5.48577,`orientation`=4.98693,`MovementType`=1,`spawndist`=5 WHERE `guid`=73186 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75334, 397 yd
UPDATE `creature` SET `position_x`=-2887.36,`position_y`=1145.96,`position_z`=-9.39815,`orientation`=3.14595,`MovementType`=1,`spawndist`=5 WHERE `guid`=73191 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75330, 377 yd
UPDATE `creature` SET `position_x`=-4734.94,`position_y`=1076.97,`position_z`=-34.4131,`orientation`=3.49236,`MovementType`=1,`spawndist`=5 WHERE `guid`=73261 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75340, 2097 yd
UPDATE `creature` SET `position_x`=-4711.9,`position_y`=1120.72,`position_z`=-27.7187,`orientation`=1.56252,`MovementType`=1,`spawndist`=5 WHERE `guid`=73264 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75339, 2018 yd
UPDATE `creature` SET `position_x`=-2948.57,`position_y`=1115.34,`position_z`=-3.67339,`orientation`=1.71604,`MovementType`=1,`spawndist`=5 WHERE `guid`=73268 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75333, 491 yd
UPDATE `creature` SET `position_x`=-2908.74,`position_y`=1114.82,`position_z`=5.81109,`orientation`=5.70575,`MovementType`=1,`spawndist`=5 WHERE `guid`=73275 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75332, 449 yd
UPDATE `creature` SET `position_x`=-2978.7,`position_y`=1158.47,`position_z`=4.43563,`orientation`=4.64765,`MovementType`=1,`spawndist`=5 WHERE `guid`=73315 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75335, 91 yd
UPDATE `creature` SET `position_x`=-4598.35,`position_y`=1075.85,`position_z`=-23.0691,`orientation`=3.87811,`MovementType`=1,`spawndist`=5 WHERE `guid`=73576 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75341, 1166 yd
UPDATE `creature` SET `position_x`=-4483.17,`position_y`=973.403,`position_z`=13.5212,`orientation`=5.37797,`MovementType`=1,`spawndist`=5 WHERE `guid`=73580 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75338, 1000 yd
UPDATE `creature` SET `position_x`=-3848.59,`position_y`=1127.66,`position_z`=22.4624,`orientation`=4.87722,`MovementType`=1,`spawndist`=5 WHERE `guid`=73714 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75318, 69 yd
UPDATE `creature` SET `position_x`=-4438.41,`position_y`=1200.96,`position_z`=40.3279,`orientation`=5.96347,`MovementType`=1,`spawndist`=5 WHERE `guid`=73806 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75342, 434 yd
UPDATE `creature` SET `position_x`=-4449.56,`position_y`=1142.02,`position_z`=41.0604,`orientation`=1.23638,`MovementType`=1,`spawndist`=5 WHERE `guid`=73835 AND `id`=21462; -- Greater Felfire Diemetradon, TDB 75343, 473 yd
UPDATE `creature` SET `position_x`=-4203.24,`position_y`=722.261,`position_z`=24.501,`orientation`=3.42687,`MovementType`=2,`spawndist`=0 WHERE `guid`=61887 AND `id`=21477; -- Rocknail Flayer, TDB 75358, 65 yd
UPDATE `creature` SET `position_x`=-3900.6,`position_y`=750.043,`position_z`=8.60822,`orientation`=0.556357,`MovementType`=2,`spawndist`=0 WHERE `guid`=73680 AND `id`=21477; -- Rocknail Flayer, TDB 75352, 50 yd
UPDATE `creature` SET `position_x`=-4125.77,`position_y`=763.814,`position_z`=2.00371,`orientation`=3.54797,`MovementType`=2,`spawndist`=0 WHERE `guid`=73691 AND `id`=21477; -- Rocknail Flayer, TDB 75357, 197 yd
UPDATE `creature` SET `position_x`=-4156.82,`position_y`=962.684,`position_z`=28.5924,`orientation`=2.65175,`MovementType`=2,`spawndist`=0 WHERE `guid`=81294 AND `id`=21477; -- Rocknail Flayer, TDB 75355, 120 yd
UPDATE `creature` SET `position_x`=-3997.61,`position_y`=755.332,`position_z`=0.90605,`orientation`=1.16186,`MovementType`=1,`spawndist`=5 WHERE `guid`=73678 AND `id`=21478; -- Rocknail Ripper, TDB 75368, 21 yd
UPDATE `creature` SET `position_x`=-3965.83,`position_y`=719.826,`position_z`=3.11348,`orientation`=3.16855,`MovementType`=1,`spawndist`=5 WHERE `guid`=73687 AND `id`=21478; -- Rocknail Ripper, TDB 75364, 120 yd
UPDATE `creature` SET `position_x`=-4055.73,`position_y`=906.093,`position_z`=5.81486,`orientation`=1.3981,`MovementType`=1,`spawndist`=5 WHERE `guid`=73692 AND `id`=21478; -- Rocknail Ripper, TDB 75381, 102 yd
UPDATE `creature` SET `position_x`=-3986.2,`position_y`=709.964,`position_z`=4.41489,`orientation`=2.93874,`MovementType`=1,`spawndist`=5 WHERE `guid`=73693 AND `id`=21478; -- Rocknail Ripper, TDB 75369, 136 yd
UPDATE `creature` SET `position_x`=-3950.88,`position_y`=707.386,`position_z`=4.11348,`orientation`=3.1563,`MovementType`=1,`spawndist`=5 WHERE `guid`=73694 AND `id`=21478; -- Rocknail Ripper, TDB 75365, 138 yd
UPDATE `creature` SET `position_x`=-4093.75,`position_y`=764.583,`position_z`=0.00371,`orientation`=1.84428,`MovementType`=1,`spawndist`=5 WHERE `guid`=73695 AND `id`=21478; -- Rocknail Ripper, TDB 75386, 180 yd
UPDATE `creature` SET `position_x`=-3990.54,`position_y`=685.971,`position_z`=10.5261,`orientation`=3.18272,`MovementType`=1,`spawndist`=5 WHERE `guid`=73697 AND `id`=21478; -- Rocknail Ripper, TDB 75370, 219 yd
UPDATE `creature` SET `position_x`=-3943.95,`position_y`=680.424,`position_z`=6.70806,`orientation`=0.893311,`MovementType`=1,`spawndist`=5 WHERE `guid`=73698 AND `id`=21478; -- Rocknail Ripper, TDB 75367, 205 yd
UPDATE `creature` SET `position_x`=-4063.35,`position_y`=920.549,`position_z`=6.23618,`orientation`=5.23662,`MovementType`=1,`spawndist`=5 WHERE `guid`=73721 AND `id`=21478; -- Rocknail Ripper, TDB 75380, 107 yd
UPDATE `creature` SET `position_x`=-3966.72,`position_y`=1048.38,`position_z`=69.5277,`orientation`=5.65764,`MovementType`=2,`spawndist`=0 WHERE `guid`=71227 AND `id`=21648; -- Mature Netherwing Drake, TDB 75556, 131 yd
UPDATE `creature` SET `position_x`=-3950.08,`position_y`=985.428,`position_z`=83.5365,`orientation`=3.45411,`MovementType`=2,`spawndist`=0 WHERE `guid`=73704 AND `id`=21648; -- Mature Netherwing Drake, TDB 75555, 128 yd
UPDATE `creature` SET `position_x`=-4047.74,`position_y`=1066.57,`position_z`=106.13,`orientation`=5.29404,`MovementType`=2,`spawndist`=0 WHERE `guid`=73737 AND `id`=21648; -- Mature Netherwing Drake, TDB 75553, 153 yd
UPDATE `creature` SET `position_x`=-4052.34,`position_y`=716.308,`position_z`=48.6694,`orientation`=3.54082,`MovementType`=2,`spawndist`=0 WHERE `guid`=73824 AND `id`=21648; -- Mature Netherwing Drake, TDB 75548, 481 yd
UPDATE `creature` SET `position_x`=-4083.68,`position_y`=848.062,`position_z`=58.4342,`orientation`=3.20167,`MovementType`=2,`spawndist`=0 WHERE `guid`=92801 AND `id`=21648; -- Mature Netherwing Drake, TDB 75545, 45 yd
UPDATE `creature` SET `position_x`=-4134.37,`position_y`=850.285,`position_z`=61.2638,`orientation`=4.12381,`MovementType`=2,`spawndist`=0 WHERE `guid`=92803 AND `id`=21648; -- Mature Netherwing Drake, TDB 75541, 67 yd
UPDATE `creature` SET `position_x`=-4066.47,`position_y`=752.399,`position_z`=43.0442,`orientation`=5.22789,`MovementType`=2,`spawndist`=0 WHERE `guid`=92804 AND `id`=21648; -- Mature Netherwing Drake, TDB 75542, 125 yd
UPDATE `creature` SET `position_x`=-4103.47,`position_y`=2518.16,`position_z`=141.454,`orientation`=5.56852,`MovementType`=1,`spawndist`=5 WHERE `guid`=72853 AND `id`=21656; -- Illidari Satyr, TDB 75648, 282 yd
UPDATE `creature` SET `position_x`=-4109.43,`position_y`=2548.55,`position_z`=140.463,`orientation`=4.29813,`MovementType`=1,`spawndist`=5 WHERE `guid`=72862 AND `id`=21656; -- Illidari Satyr, TDB 75652, 345 yd
UPDATE `creature` SET `position_x`=-3768.23,`position_y`=2700.43,`position_z`=103.187,`orientation`=0.174095,`MovementType`=1,`spawndist`=5 WHERE `guid`=72866 AND `id`=21656; -- Illidari Satyr, TDB 75651, 119 yd
UPDATE `creature` SET `position_x`=-3270.78,`position_y`=949.295,`position_z`=43.0955,`orientation`=3.26595,`MovementType`=2,`spawndist`=0 WHERE `guid`=71159 AND `id`=21808; -- Illidari Overseer, TDB 76170, 71 yd
UPDATE `creature` SET `position_x`=-3180.94,`position_y`=1132.83,`position_z`=78.5556,`orientation`=0.257672,`MovementType`=2,`spawndist`=0 WHERE `guid`=73329 AND `id`=21808; -- Illidari Overseer, TDB 76168, 79 yd
UPDATE `creature` SET `position_x`=-3404.59,`position_y`=861.869,`position_z`=-22.8115,`orientation`=6.15592,`MovementType`=2,`spawndist`=0 WHERE `guid`=73349 AND `id`=21808; -- Illidari Overseer, TDB 76172, 250 yd
UPDATE `creature` SET `position_x`=-3355.4,`position_y`=1174.93,`position_z`=60.3469,`orientation`=0.027337,`MovementType`=2,`spawndist`=0 WHERE `guid`=73406 AND `id`=21808; -- Illidari Overseer, TDB 76167, 51 yd
UPDATE `creature` SET `position_x`=-3287.04,`position_y`=948.351,`position_z`=39.7317,`orientation`=0.009765,`MovementType`=2,`spawndist`=0 WHERE `guid`=73417 AND `id`=21808; -- Illidari Overseer, TDB 76171, 105 yd
UPDATE `creature` SET `position_x`=-2624.17,`position_y`=2571.22,`position_z`=75.0111,`orientation`=4.70832,`MovementType`=2,`spawndist`=0 WHERE `guid`=126591 AND `id`=21961; -- Cataclysm Overseer, TDB 213306, 69 yd
UPDATE `creature` SET `position_x`=-2657.85,`position_y`=2594.25,`position_z`=74.9474,`orientation`=4.68602,`MovementType`=2,`spawndist`=0 WHERE `guid`=126624 AND `id`=21961; -- Cataclysm Overseer, TDB 213308, 42 yd
UPDATE `creature` SET `position_x`=-2775.07,`position_y`=2395.29,`position_z`=93.287,`orientation`=1.55227,`MovementType`=2,`spawndist`=0 WHERE `guid`=126653 AND `id`=21961; -- Cataclysm Overseer, TDB 213311, 122 yd
UPDATE `creature` SET `position_x`=-2759.87,`position_y`=2277.61,`position_z`=93.2987,`orientation`=4.68112,`MovementType`=2,`spawndist`=0 WHERE `guid`=126655 AND `id`=21961; -- Cataclysm Overseer, TDB 213310, 64 yd
UPDATE `creature` SET `position_x`=-2743.21,`position_y`=2099,`position_z`=117.292,`orientation`=4.72582,`MovementType`=2,`spawndist`=0 WHERE `guid`=126665 AND `id`=21961; -- Cataclysm Overseer, TDB 213307, 48 yd
UPDATE `creature` SET `position_x`=-4279.21,`position_y`=1299.72,`position_z`=48.065,`orientation`=3.12106,`MovementType`=0,`spawndist`=0 WHERE `guid`=73741 AND `id`=22018; -- Eclipsion Cavalier, TDB 213297, 126 yd
UPDATE `creature` SET `position_x`=-4223.79,`position_y`=1311.04,`position_z`=56.1999,`orientation`=3.10787,`MovementType`=0,`spawndist`=0 WHERE `guid`=73764 AND `id`=22018; -- Eclipsion Cavalier, TDB 213298, 57 yd
UPDATE `creature` SET `position_x`=-4312.6,`position_y`=1371.35,`position_z`=144.507,`orientation`=5.58963,`MovementType`=0,`spawndist`=0 WHERE `guid`=73809 AND `id`=22018; -- Eclipsion Cavalier, TDB 77168, 200 yd
UPDATE `creature` SET `position_x`=-4102.84,`position_y`=1353.31,`position_z`=72.3164,`orientation`=0.152353,`MovementType`=0,`spawndist`=0 WHERE `guid`=73856 AND `id`=22018; -- Eclipsion Cavalier, TDB 213299, 49 yd
UPDATE `creature` SET `position_x`=-4117.88,`position_y`=1380.96,`position_z`=80.2978,`orientation`=5.42377,`MovementType`=0,`spawndist`=0 WHERE `guid`=73857 AND `id`=22018; -- Eclipsion Cavalier, TDB 213300, 19 yd
UPDATE `creature` SET `position_x`=-4932.89,`position_y`=22.4055,`position_z`=62.2445,`orientation`=3.61283,`MovementType`=0,`spawndist`=0 WHERE `guid`=77494 AND `id`=22253; -- Dragonmaw Ascendant, TDB 52330, 489 yd
UPDATE `creature` SET `position_x`=-5004.89,`position_y`=702.881,`position_z`=82.044,`orientation`=4.27476,`MovementType`=2,`spawndist`=0 WHERE `guid`=77508 AND `id`=22253; -- Dragonmaw Ascendant, TDB 52278, 93 yd
UPDATE `creature` SET `position_x`=-5026.08,`position_y`=30.3253,`position_z`=78.8116,`orientation`=1.42613,`MovementType`=2,`spawndist`=0 WHERE `guid`=77525 AND `id`=22253; -- Dragonmaw Ascendant, TDB 52282, 115 yd
UPDATE `creature` SET `position_x`=-5210.22,`position_y`=418.937,`position_z`=73.921,`orientation`=4.30382,`MovementType`=2,`spawndist`=0 WHERE `guid`=77542 AND `id`=22253; -- Dragonmaw Ascendant, TDB 52280, 244 yd
UPDATE `creature` SET `position_x`=-5022.06,`position_y`=479.931,`position_z`=87.0028,`orientation`=4.69259,`MovementType`=2,`spawndist`=0 WHERE `guid`=77552 AND `id`=22253; -- Dragonmaw Ascendant, TDB 52279, 88 yd
UPDATE `creature` SET `position_x`=-5110.54,`position_y`=154.916,`position_z`=-10.5743,`orientation`=1.11505,`MovementType`=1,`spawndist`=4 WHERE `guid`=78690 AND `id`=23169; -- Nethermine Flayer, TDB 143783, 73 yd
UPDATE `creature` SET `position_x`=-5010.78,`position_y`=274.031,`position_z`=-1.59692,`orientation`=4.01841,`MovementType`=1,`spawndist`=4 WHERE `guid`=78691 AND `id`=23169; -- Nethermine Flayer, TDB 143760, 225 yd
UPDATE `creature` SET `position_x`=-5018.06,`position_y`=224.327,`position_z`=-10.2253,`orientation`=0.688617,`MovementType`=1,`spawndist`=4 WHERE `guid`=78692 AND `id`=23169; -- Nethermine Flayer, TDB 143764, 195 yd
UPDATE `creature` SET `position_x`=-5001.91,`position_y`=292.276,`position_z`=-0.909523,`orientation`=1.15177,`MovementType`=1,`spawndist`=4 WHERE `guid`=78693 AND `id`=23169; -- Nethermine Flayer, TDB 143790, 270 yd
UPDATE `creature` SET `position_x`=-5116.2,`position_y`=103.056,`position_z`=-12.6599,`orientation`=4.63843,`MovementType`=1,`spawndist`=4 WHERE `guid`=78694 AND `id`=23169; -- Nethermine Flayer, TDB 143781, 75 yd
UPDATE `creature` SET `position_x`=-5058.35,`position_y`=196.923,`position_z`=-9.94155,`orientation`=5.70228,`MovementType`=1,`spawndist`=4 WHERE `guid`=78695 AND `id`=23169; -- Nethermine Flayer, TDB 143819, 56 yd
UPDATE `creature` SET `position_x`=-5094.84,`position_y`=177.709,`position_z`=-8.40872,`orientation`=4.03879,`MovementType`=1,`spawndist`=4 WHERE `guid`=78697 AND `id`=23169; -- Nethermine Flayer, TDB 143777, 53 yd
UPDATE `creature` SET `position_x`=-4991.77,`position_y`=250.844,`position_z`=-5.68125,`orientation`=2.22313,`MovementType`=1,`spawndist`=4 WHERE `guid`=78699 AND `id`=23169; -- Nethermine Flayer, TDB 143788, 255 yd
UPDATE `creature` SET `position_x`=-4975.55,`position_y`=269.095,`position_z`=-6.79952,`orientation`=5.49943,`MovementType`=1,`spawndist`=4 WHERE `guid`=78700 AND `id`=23169; -- Nethermine Flayer, TDB 143768, 303 yd
UPDATE `creature` SET `position_x`=-4975.54,`position_y`=227.946,`position_z`=-10.7442,`orientation`=0.62282,`MovementType`=1,`spawndist`=4 WHERE `guid`=78701 AND `id`=23169; -- Nethermine Flayer, TDB 143787, 153 yd
UPDATE `creature` SET `position_x`=-5071.98,`position_y`=158.804,`position_z`=-10.6722,`orientation`=0.0177878,`MovementType`=1,`spawndist`=4 WHERE `guid`=78702 AND `id`=23169; -- Nethermine Flayer, TDB 143821, 18 yd
UPDATE `creature` SET `position_x`=-5199.88,`position_y`=260.577,`position_z`=71.3678,`orientation`=3.58053,`MovementType`=0,`spawndist`=0 WHERE `guid`=70010 AND `id`=23264; -- Overmine Flayer, TDB 52097, 47 yd
UPDATE `creature` SET `position_x`=-5119.12,`position_y`=668.285,`position_z`=85.0648,`orientation`=1.47565,`MovementType`=0,`spawndist`=0 WHERE `guid`=71720 AND `id`=23264; -- Overmine Flayer, TDB 52101, 191 yd
UPDATE `creature` SET `position_x`=-5033.75,`position_y`=387.807,`position_z`=170.647,`orientation`=4.44133,`MovementType`=0,`spawndist`=0 WHERE `guid`=71775 AND `id`=23264; -- Overmine Flayer, TDB 52095, 55 yd
UPDATE `creature` SET `position_x`=-5181.54,`position_y`=133.403,`position_z`=73.1526,`orientation`=3.71797,`MovementType`=0,`spawndist`=0 WHERE `guid`=72286 AND `id`=23264; -- Overmine Flayer, TDB 52100, 249 yd
UPDATE `creature` SET `position_x`=-4922.88,`position_y`=216.524,`position_z`=63.3957,`orientation`=0.804148,`MovementType`=0,`spawndist`=0 WHERE `guid`=72300 AND `id`=23264; -- Overmine Flayer, TDB 52093, 50 yd
UPDATE `creature` SET `position_x`=-5107.16,`position_y`=249.876,`position_z`=148.188,`orientation`=5.35161,`MovementType`=0,`spawndist`=0 WHERE `guid`=72329 AND `id`=23264; -- Overmine Flayer, TDB 52099, 74 yd
UPDATE `creature` SET `position_x`=-5009.07,`position_y`=130.602,`position_z`=77.0179,`orientation`=6.26581,`MovementType`=0,`spawndist`=0 WHERE `guid`=72332 AND `id`=23264; -- Overmine Flayer, TDB 52092, 111 yd
UPDATE `creature` SET `position_x`=-5230.63,`position_y`=64.2247,`position_z`=64.7511,`orientation`=6.18962,`MovementType`=0,`spawndist`=0 WHERE `guid`=74132 AND `id`=23264; -- Overmine Flayer, TDB 52087, 384 yd
UPDATE `creature` SET `position_x`=-4896.16,`position_y`=554.051,`position_z`=42.3303,`orientation`=5.51025,`MovementType`=0,`spawndist`=0 WHERE `guid`=77861 AND `id`=23264; -- Overmine Flayer, TDB 52103, 39 yd
UPDATE `creature` SET `position_x`=-5167.71,`position_y`=313.147,`position_z`=74.7626,`orientation`=3.22318,`MovementType`=0,`spawndist`=0 WHERE `guid`=81296 AND `id`=23264; -- Overmine Flayer, TDB 52096, 161 yd
UPDATE `creature` SET `position_x`=-5194.02,`position_y`=35.3885,`position_z`=71.2372,`orientation`=5.95086,`MovementType`=0,`spawndist`=0 WHERE `guid`=92033 AND `id`=23264; -- Overmine Flayer, TDB 52088, 349 yd
UPDATE `creature` SET `position_x`=-5209.89,`position_y`=-72.5772,`position_z`=67.4847,`orientation`=0.338408,`MovementType`=0,`spawndist`=0 WHERE `guid`=92034 AND `id`=23264; -- Overmine Flayer, TDB 52089, 594 yd
UPDATE `creature` SET `position_x`=-4957.43,`position_y`=524.511,`position_z`=78.8385,`orientation`=2.17623,`MovementType`=0,`spawndist`=0 WHERE `guid`=92035 AND `id`=23264; -- Overmine Flayer, TDB 52102, 98 yd
UPDATE `creature` SET `position_x`=-4924.91,`position_y`=375.725,`position_z`=84.607,`orientation`=0.841059,`MovementType`=0,`spawndist`=0 WHERE `guid`=92510 AND `id`=23264; -- Overmine Flayer, TDB 52094, 37 yd
UPDATE `creature` SET `position_x`=-5015.72,`position_y`=393.48,`position_z`=-13.5635,`orientation`=2.03573,`MovementType`=2,`spawndist`=0 WHERE `guid`=124507 AND `id`=23285; -- Nethermine Burster, TDB 52061, 262 yd
UPDATE `creature` SET `position_x`=-5100.12,`position_y`=472.324,`position_z`=-8.88636,`orientation`=5.63443,`MovementType`=2,`spawndist`=0 WHERE `guid`=124508 AND `id`=23285; -- Nethermine Burster, TDB 52086, 138 yd
UPDATE `creature` SET `position_x`=-5082.33,`position_y`=474.295,`position_z`=-7.78404,`orientation`=4.8844,`MovementType`=2,`spawndist`=0 WHERE `guid`=124510 AND `id`=23285; -- Nethermine Burster, TDB 52085, 49 yd
UPDATE `creature` SET `position_x`=-5097.48,`position_y`=383.49,`position_z`=-13.3539,`orientation`=6.22583,`MovementType`=2,`spawndist`=0 WHERE `guid`=124511 AND `id`=23285; -- Nethermine Burster, TDB 52054, 132 yd

DELETE FROM `creature_addon` WHERE `guid` IN (71338,72620,72931,72935,72948,72952,63302,63903,73215,71292,71301,71302,72834,72836,72838,72840,72843,72845,72851,72852,72856,72858,72861,72863,72864,72869,72873,72875,72878,72880,72884,74111,74112,74113,71231,71234,71235,71259,71262,72723,72729,72732,72733,72735,72737,72738,72740,72741,72742,72765,73279,73316,73430,73805,73818,73867,73873,73931,73686,73690,73702,73712,73716,71232,71239,71241,71250,71253,71256,72727,72730,72731,72734,73284,73289,73815,73816,73834,76670,76676,76679,76682,77392,77393,77394,72837,72854,72860,72876,71273,71274,72659,72668,72680,72778,72804,72805,72810,72894,72895,72896,72897,72906,72910,72991,72992,73020,73055,73060,73063,73884,73915,73916,73918,72993,73026,73044,73046,73054,73907,73938,73943,73950,73964,73979,71172,71174,71177,71178,73186,73191,73261,73264,73268,73275,73315,73576,73580,73714,73806,73835,61887,73680,73691,81294,73678,73687,73692,73693,73694,73695,73697,73698,73721,71227,73704,73737,73824,92801,92803,92804,72853,72862,72866,71159,73329,73349,73406,73417,126591,126624,126653,126655,126665,73741,73764,73809,73856,73857,77494,77508,77525,77542,77552,78690,78691,78692,78693,78694,78695,78697,78699,78700,78701,78702,70010,71720,71775,72286,72300,72329,72332,74132,77861,81296,92033,92034,92035,92510,124507,124508,124510,124511);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(72873,709090,0,0,0,0,0,0,0,0,NULL),
(74111,709210,0,0,0,0,0,0,0,0,NULL),
(71231,1064600,0,0,1,0,0,0,0,0,NULL),
(71235,1064090,0,0,1,0,0,0,0,0,NULL),
(72733,1064480,0,0,1,0,0,0,0,0,NULL),
(72738,1064460,0,0,1,0,0,0,0,0,NULL),
(73430,1064510,0,0,1,0,0,0,0,0,NULL),
(71253,1063880,0,0,1,0,0,0,0,0,NULL),
(72727,1063840,0,0,1,0,0,0,0,0,NULL),
(72730,1063830,0,0,1,0,0,0,0,0,NULL),
(72731,1063790,0,0,1,0,0,0,0,0,NULL),
(73284,1064050,0,0,1,0,0,0,0,0,NULL),
(73289,1063700,0,0,1,0,0,0,0,0,NULL),
(73815,1063610,0,0,1,0,0,0,0,0,NULL),
(73816,1063680,0,0,1,0,0,0,0,0,NULL),
(76679,742920,0,0,0,0,0,0,0,0,NULL),
(77392,0,0,0,0,0,0,0,0,0,NULL),
(77393,0,0,0,0,0,0,0,0,0,NULL),
(77394,742840,0,0,0,0,0,0,0,0,NULL),
(61887,753580,0,0,0,0,0,0,0,0,NULL),
(73680,753520,0,0,0,0,0,0,0,0,NULL),
(73691,753570,0,0,4097,0,0,0,0,0,NULL),
(81294,753550,0,0,0,0,0,0,0,0,NULL),
(71227,755560,0,0,1,0,0,0,0,3,NULL),
(73704,755550,0,0,1,0,0,0,0,3,NULL),
(73737,755530,0,0,1,0,0,0,0,3,NULL),
(73824,755480,0,0,1,0,0,0,0,3,NULL),
(92801,755450,0,0,1,0,0,0,0,3,NULL),
(92803,755410,0,0,1,0,0,0,0,3,NULL),
(92804,755420,0,0,1,0,0,0,0,3,NULL),
(71159,761700,0,0,0,0,0,0,0,0,NULL),
(73329,761680,0,0,0,0,0,0,0,0,NULL),
(73349,761720,0,0,0,0,0,0,0,0,NULL),
(73406,761670,0,0,0,0,0,0,0,0,NULL),
(73417,761710,0,0,0,0,0,0,0,0,NULL),
(126591,2133060,0,0,1,0,0,0,0,0,NULL),
(126624,2133080,0,0,1,0,0,0,0,0,NULL),
(126653,2133110,0,0,1,0,0,0,0,0,NULL),
(126655,2133100,0,0,1,0,0,0,0,0,NULL),
(126665,2133070,0,0,1,0,0,0,0,0,NULL),
(73809,0,0,0,0,0,0,0,0,0,NULL),
(77508,522780,0,0,1,0,0,0,0,0,NULL),
(77525,522820,0,0,1,0,0,0,0,0,NULL),
(77542,522800,0,0,1,0,0,0,0,0,NULL),
(77552,522790,0,0,1,0,0,0,0,0,NULL),
(124507,520610,0,0,1,0,0,0,0,0,NULL),
(124508,520860,0,0,1,0,0,0,0,0,NULL),
(124510,520850,0,0,1,0,0,0,0,0,NULL),
(124511,520540,0,0,1,0,0,0,0,0,NULL);

SELECT COUNT(*) AS `moved` FROM `creature` c JOIN (
  SELECT 71338 AS g,-3182.46 AS x,3080.7 AS y
  UNION ALL SELECT 72620 AS g,-3319.99 AS x,2986.9 AS y
  UNION ALL SELECT 72931 AS g,-3083.36 AS x,2948.5 AS y
  UNION ALL SELECT 72935 AS g,-3286.87 AS x,2855.22 AS y
  UNION ALL SELECT 72948 AS g,-3046.35 AS x,2986.17 AS y
  UNION ALL SELECT 72952 AS g,-3154.07 AS x,2818.38 AS y
  UNION ALL SELECT 63302 AS g,-2782.89 AS x,1390.15 AS y
  UNION ALL SELECT 63903 AS g,-2791.7 AS x,1396.92 AS y
  UNION ALL SELECT 73215 AS g,-2849.81 AS x,1240.21 AS y
  UNION ALL SELECT 71292 AS g,-4059.53 AS x,2524.09 AS y
  UNION ALL SELECT 71301 AS g,-4082.54 AS x,2506.97 AS y
  UNION ALL SELECT 71302 AS g,-4027.03 AS x,2752.2 AS y
  UNION ALL SELECT 72834 AS g,-3889.82 AS x,2515.52 AS y
  UNION ALL SELECT 72836 AS g,-3965.08 AS x,2542.71 AS y
  UNION ALL SELECT 72838 AS g,-4010.4 AS x,2585.57 AS y
  UNION ALL SELECT 72840 AS g,-3889.89 AS x,2645.83 AS y
  UNION ALL SELECT 72843 AS g,-4020.41 AS x,2660.25 AS y
  UNION ALL SELECT 72845 AS g,-3959.84 AS x,2614.4 AS y
  UNION ALL SELECT 72851 AS g,-3955.16 AS x,2481.05 AS y
  UNION ALL SELECT 72852 AS g,-3954.51 AS x,2508.52 AS y
  UNION ALL SELECT 72856 AS g,-4095.23 AS x,2562.57 AS y
  UNION ALL SELECT 72858 AS g,-4067.48 AS x,2561.03 AS y
  UNION ALL SELECT 72861 AS g,-3983.98 AS x,2689.68 AS y
  UNION ALL SELECT 72863 AS g,-4053.54 AS x,2622.81 AS y
  UNION ALL SELECT 72864 AS g,-3760.71 AS x,2618.22 AS y
  UNION ALL SELECT 72869 AS g,-3642.69 AS x,2611.42 AS y
  UNION ALL SELECT 72873 AS g,-3925.03 AS x,2641.81 AS y
  UNION ALL SELECT 72875 AS g,-3886.51 AS x,2730.46 AS y
  UNION ALL SELECT 72878 AS g,-3893.69 AS x,2680.28 AS y
  UNION ALL SELECT 72880 AS g,-4086.45 AS x,2531.97 AS y
  UNION ALL SELECT 72884 AS g,-4048.31 AS x,2688.5 AS y
  UNION ALL SELECT 74111 AS g,-4060.91 AS x,2576.94 AS y
  UNION ALL SELECT 74112 AS g,-4065.62 AS x,2760.92 AS y
  UNION ALL SELECT 74113 AS g,-4060.94 AS x,2605.23 AS y
  UNION ALL SELECT 71231 AS g,-3833.01 AS x,1561.89 AS y
  UNION ALL SELECT 71234 AS g,-3768.28 AS x,1611.41 AS y
  UNION ALL SELECT 71235 AS g,-3866.74 AS x,1336.03 AS y
  UNION ALL SELECT 71259 AS g,-3473.86 AS x,1639.24 AS y
  UNION ALL SELECT 71262 AS g,-3328.62 AS x,1641.06 AS y
  UNION ALL SELECT 72723 AS g,-3749.21 AS x,1753.94 AS y
  UNION ALL SELECT 72729 AS g,-3217.03 AS x,1614.58 AS y
  UNION ALL SELECT 72732 AS g,-3418.54 AS x,1716.53 AS y
  UNION ALL SELECT 72733 AS g,-3186.01 AS x,1480.49 AS y
  UNION ALL SELECT 72735 AS g,-3747.35 AS x,1896.42 AS y
  UNION ALL SELECT 72737 AS g,-3417.78 AS x,1652.07 AS y
  UNION ALL SELECT 72738 AS g,-3234.64 AS x,1496.7 AS y
  UNION ALL SELECT 72740 AS g,-3750.26 AS x,1813.89 AS y
  UNION ALL SELECT 72741 AS g,-3466.11 AS x,1809.79 AS y
  UNION ALL SELECT 72742 AS g,-3348.61 AS x,1750.61 AS y
  UNION ALL SELECT 72765 AS g,-3286.54 AS x,1686.47 AS y
  UNION ALL SELECT 73279 AS g,-3181.77 AS x,1512.9 AS y
  UNION ALL SELECT 73316 AS g,-3149.65 AS x,1385.47 AS y
  UNION ALL SELECT 73430 AS g,-3182.7 AS x,1314.61 AS y
  UNION ALL SELECT 73805 AS g,-3254.08 AS x,1315.39 AS y
  UNION ALL SELECT 73818 AS g,-3878.6 AS x,1180.44 AS y
  UNION ALL SELECT 73867 AS g,-3819.02 AS x,1653.58 AS y
  UNION ALL SELECT 73873 AS g,-3814.05 AS x,1717.88 AS y
  UNION ALL SELECT 73931 AS g,-3883.6 AS x,1587.64 AS y
  UNION ALL SELECT 73686 AS g,-3037.59 AS x,391.485 AS y
  UNION ALL SELECT 73690 AS g,-3913.8 AS x,666.605 AS y
  UNION ALL SELECT 73702 AS g,-3024.56 AS x,393.694 AS y
  UNION ALL SELECT 73712 AS g,-2974.29 AS x,333.244 AS y
  UNION ALL SELECT 73716 AS g,-2999.53 AS x,267.444 AS y
  UNION ALL SELECT 71232 AS g,-3873.48 AS x,1528.28 AS y
  UNION ALL SELECT 71239 AS g,-3655.4 AS x,1558.27 AS y
  UNION ALL SELECT 71241 AS g,-3710.82 AS x,1516.76 AS y
  UNION ALL SELECT 71250 AS g,-3718.24 AS x,1584.41 AS y
  UNION ALL SELECT 71253 AS g,-3512.37 AS x,1657.09 AS y
  UNION ALL SELECT 71256 AS g,-3778.27 AS x,1549.23 AS y
  UNION ALL SELECT 72727 AS g,-3607.61 AS x,1725.36 AS y
  UNION ALL SELECT 72730 AS g,-3567.78 AS x,1687.13 AS y
  UNION ALL SELECT 72731 AS g,-3692.61 AS x,1653.05 AS y
  UNION ALL SELECT 72734 AS g,-3514.87 AS x,1579.91 AS y
  UNION ALL SELECT 73284 AS g,-3016.8 AS x,1379.48 AS y
  UNION ALL SELECT 73289 AS g,-3806.79 AS x,1549.52 AS y
  UNION ALL SELECT 73815 AS g,-3963.22 AS x,1303.42 AS y
  UNION ALL SELECT 73816 AS g,-3854.83 AS x,1443.3 AS y
  UNION ALL SELECT 73834 AS g,-3946.14 AS x,1516.71 AS y
  UNION ALL SELECT 76670 AS g,-3725.13 AS x,464.207 AS y
  UNION ALL SELECT 76676 AS g,-3732.71 AS x,468.205 AS y
  UNION ALL SELECT 76679 AS g,-3799.2 AS x,269.539 AS y
  UNION ALL SELECT 76682 AS g,-3828.73 AS x,286.632 AS y
  UNION ALL SELECT 77392 AS g,-3794.57 AS x,427.432 AS y
  UNION ALL SELECT 77393 AS g,-3794.49 AS x,430.153 AS y
  UNION ALL SELECT 77394 AS g,-3901.63 AS x,306.733 AS y
  UNION ALL SELECT 72837 AS g,-4037.65 AS x,2510.24 AS y
  UNION ALL SELECT 72854 AS g,-3796.88 AS x,2615.17 AS y
  UNION ALL SELECT 72860 AS g,-3699.33 AS x,2662.49 AS y
  UNION ALL SELECT 72876 AS g,-4082.33 AS x,2545.31 AS y
  UNION ALL SELECT 71273 AS g,-4255.41 AS x,1927.11 AS y
  UNION ALL SELECT 71274 AS g,-4224.71 AS x,1889.53 AS y
  UNION ALL SELECT 72659 AS g,-3317.44 AS x,2582.21 AS y
  UNION ALL SELECT 72668 AS g,-3379.4 AS x,2454.86 AS y
  UNION ALL SELECT 72680 AS g,-4291.72 AS x,1874.5 AS y
  UNION ALL SELECT 72778 AS g,-2971.93 AS x,2344.91 AS y
  UNION ALL SELECT 72804 AS g,-2986 AS x,2380 AS y
  UNION ALL SELECT 72805 AS g,-2957.42 AS x,2311.76 AS y
  UNION ALL SELECT 72810 AS g,-4245.31 AS x,1941.5 AS y
  UNION ALL SELECT 72894 AS g,-3398.72 AS x,2480.1 AS y
  UNION ALL SELECT 72895 AS g,-3339.59 AS x,2583.09 AS y
  UNION ALL SELECT 72896 AS g,-3414.9 AS x,2485.19 AS y
  UNION ALL SELECT 72897 AS g,-3438.7 AS x,2573.76 AS y
  UNION ALL SELECT 72906 AS g,-3358.57 AS x,2511.62 AS y
  UNION ALL SELECT 72910 AS g,-3356.9 AS x,2580.66 AS y
  UNION ALL SELECT 72991 AS g,-2982.89 AS x,2376.77 AS y
  UNION ALL SELECT 72992 AS g,-2945.2 AS x,2371.67 AS y
  UNION ALL SELECT 73020 AS g,-2982 AS x,2358 AS y
  UNION ALL SELECT 73055 AS g,-2975.59 AS x,2305.87 AS y
  UNION ALL SELECT 73060 AS g,-3344.42 AS x,2206.38 AS y
  UNION ALL SELECT 73063 AS g,-3386.51 AS x,2252.14 AS y
  UNION ALL SELECT 73884 AS g,-4207.86 AS x,1747.11 AS y
  UNION ALL SELECT 73915 AS g,-4246.67 AS x,1676.1 AS y
  UNION ALL SELECT 73916 AS g,-4236.46 AS x,1640.41 AS y
  UNION ALL SELECT 73918 AS g,-4157.51 AS x,1711.88 AS y
  UNION ALL SELECT 72993 AS g,-3023 AS x,2278 AS y
  UNION ALL SELECT 73026 AS g,-3017.9 AS x,2121.26 AS y
  UNION ALL SELECT 73044 AS g,-3134 AS x,2121 AS y
  UNION ALL SELECT 73046 AS g,-3107 AS x,2089 AS y
  UNION ALL SELECT 73054 AS g,-3109.78 AS x,2175.27 AS y
  UNION ALL SELECT 73907 AS g,-4100.58 AS x,1817.53 AS y
  UNION ALL SELECT 73938 AS g,-4165.79 AS x,1862.67 AS y
  UNION ALL SELECT 73943 AS g,-4199.08 AS x,1812.25 AS y
  UNION ALL SELECT 73950 AS g,-3022.05 AS x,2053.77 AS y
  UNION ALL SELECT 73964 AS g,-2974.2 AS x,2153.31 AS y
  UNION ALL SELECT 73979 AS g,-3046.15 AS x,2030.26 AS y
  UNION ALL SELECT 71172 AS g,-4557.09 AS x,1126.68 AS y
  UNION ALL SELECT 71174 AS g,-4507.62 AS x,1139.32 AS y
  UNION ALL SELECT 71177 AS g,-4437.72 AS x,1063.4 AS y
  UNION ALL SELECT 71178 AS g,-4412.1 AS x,1026.74 AS y
  UNION ALL SELECT 73186 AS g,-2960.25 AS x,1148.53 AS y
  UNION ALL SELECT 73191 AS g,-2887.36 AS x,1145.96 AS y
  UNION ALL SELECT 73261 AS g,-4734.94 AS x,1076.97 AS y
  UNION ALL SELECT 73264 AS g,-4711.9 AS x,1120.72 AS y
  UNION ALL SELECT 73268 AS g,-2948.57 AS x,1115.34 AS y
  UNION ALL SELECT 73275 AS g,-2908.74 AS x,1114.82 AS y
  UNION ALL SELECT 73315 AS g,-2978.7 AS x,1158.47 AS y
  UNION ALL SELECT 73576 AS g,-4598.35 AS x,1075.85 AS y
  UNION ALL SELECT 73580 AS g,-4483.17 AS x,973.403 AS y
  UNION ALL SELECT 73714 AS g,-3848.59 AS x,1127.66 AS y
  UNION ALL SELECT 73806 AS g,-4438.41 AS x,1200.96 AS y
  UNION ALL SELECT 73835 AS g,-4449.56 AS x,1142.02 AS y
  UNION ALL SELECT 61887 AS g,-4203.24 AS x,722.261 AS y
  UNION ALL SELECT 73680 AS g,-3900.6 AS x,750.043 AS y
  UNION ALL SELECT 73691 AS g,-4125.77 AS x,763.814 AS y
  UNION ALL SELECT 81294 AS g,-4156.82 AS x,962.684 AS y
  UNION ALL SELECT 73678 AS g,-3997.61 AS x,755.332 AS y
  UNION ALL SELECT 73687 AS g,-3965.83 AS x,719.826 AS y
  UNION ALL SELECT 73692 AS g,-4055.73 AS x,906.093 AS y
  UNION ALL SELECT 73693 AS g,-3986.2 AS x,709.964 AS y
  UNION ALL SELECT 73694 AS g,-3950.88 AS x,707.386 AS y
  UNION ALL SELECT 73695 AS g,-4093.75 AS x,764.583 AS y
  UNION ALL SELECT 73697 AS g,-3990.54 AS x,685.971 AS y
  UNION ALL SELECT 73698 AS g,-3943.95 AS x,680.424 AS y
  UNION ALL SELECT 73721 AS g,-4063.35 AS x,920.549 AS y
  UNION ALL SELECT 71227 AS g,-3966.72 AS x,1048.38 AS y
  UNION ALL SELECT 73704 AS g,-3950.08 AS x,985.428 AS y
  UNION ALL SELECT 73737 AS g,-4047.74 AS x,1066.57 AS y
  UNION ALL SELECT 73824 AS g,-4052.34 AS x,716.308 AS y
  UNION ALL SELECT 92801 AS g,-4083.68 AS x,848.062 AS y
  UNION ALL SELECT 92803 AS g,-4134.37 AS x,850.285 AS y
  UNION ALL SELECT 92804 AS g,-4066.47 AS x,752.399 AS y
  UNION ALL SELECT 72853 AS g,-4103.47 AS x,2518.16 AS y
  UNION ALL SELECT 72862 AS g,-4109.43 AS x,2548.55 AS y
  UNION ALL SELECT 72866 AS g,-3768.23 AS x,2700.43 AS y
  UNION ALL SELECT 71159 AS g,-3270.78 AS x,949.295 AS y
  UNION ALL SELECT 73329 AS g,-3180.94 AS x,1132.83 AS y
  UNION ALL SELECT 73349 AS g,-3404.59 AS x,861.869 AS y
  UNION ALL SELECT 73406 AS g,-3355.4 AS x,1174.93 AS y
  UNION ALL SELECT 73417 AS g,-3287.04 AS x,948.351 AS y
  UNION ALL SELECT 126591 AS g,-2624.17 AS x,2571.22 AS y
  UNION ALL SELECT 126624 AS g,-2657.85 AS x,2594.25 AS y
  UNION ALL SELECT 126653 AS g,-2775.07 AS x,2395.29 AS y
  UNION ALL SELECT 126655 AS g,-2759.87 AS x,2277.61 AS y
  UNION ALL SELECT 126665 AS g,-2743.21 AS x,2099 AS y
  UNION ALL SELECT 73741 AS g,-4279.21 AS x,1299.72 AS y
  UNION ALL SELECT 73764 AS g,-4223.79 AS x,1311.04 AS y
  UNION ALL SELECT 73809 AS g,-4312.6 AS x,1371.35 AS y
  UNION ALL SELECT 73856 AS g,-4102.84 AS x,1353.31 AS y
  UNION ALL SELECT 73857 AS g,-4117.88 AS x,1380.96 AS y
  UNION ALL SELECT 77494 AS g,-4932.89 AS x,22.4055 AS y
  UNION ALL SELECT 77508 AS g,-5004.89 AS x,702.881 AS y
  UNION ALL SELECT 77525 AS g,-5026.08 AS x,30.3253 AS y
  UNION ALL SELECT 77542 AS g,-5210.22 AS x,418.937 AS y
  UNION ALL SELECT 77552 AS g,-5022.06 AS x,479.931 AS y
  UNION ALL SELECT 78690 AS g,-5110.54 AS x,154.916 AS y
  UNION ALL SELECT 78691 AS g,-5010.78 AS x,274.031 AS y
  UNION ALL SELECT 78692 AS g,-5018.06 AS x,224.327 AS y
  UNION ALL SELECT 78693 AS g,-5001.91 AS x,292.276 AS y
  UNION ALL SELECT 78694 AS g,-5116.2 AS x,103.056 AS y
  UNION ALL SELECT 78695 AS g,-5058.35 AS x,196.923 AS y
  UNION ALL SELECT 78697 AS g,-5094.84 AS x,177.709 AS y
  UNION ALL SELECT 78699 AS g,-4991.77 AS x,250.844 AS y
  UNION ALL SELECT 78700 AS g,-4975.55 AS x,269.095 AS y
  UNION ALL SELECT 78701 AS g,-4975.54 AS x,227.946 AS y
  UNION ALL SELECT 78702 AS g,-5071.98 AS x,158.804 AS y
  UNION ALL SELECT 70010 AS g,-5199.88 AS x,260.577 AS y
  UNION ALL SELECT 71720 AS g,-5119.12 AS x,668.285 AS y
  UNION ALL SELECT 71775 AS g,-5033.75 AS x,387.807 AS y
  UNION ALL SELECT 72286 AS g,-5181.54 AS x,133.403 AS y
  UNION ALL SELECT 72300 AS g,-4922.88 AS x,216.524 AS y
  UNION ALL SELECT 72329 AS g,-5107.16 AS x,249.876 AS y
  UNION ALL SELECT 72332 AS g,-5009.07 AS x,130.602 AS y
  UNION ALL SELECT 74132 AS g,-5230.63 AS x,64.2247 AS y
  UNION ALL SELECT 77861 AS g,-4896.16 AS x,554.051 AS y
  UNION ALL SELECT 81296 AS g,-5167.71 AS x,313.147 AS y
  UNION ALL SELECT 92033 AS g,-5194.02 AS x,35.3885 AS y
  UNION ALL SELECT 92034 AS g,-5209.89 AS x,-72.5772 AS y
  UNION ALL SELECT 92035 AS g,-4957.43 AS x,524.511 AS y
  UNION ALL SELECT 92510 AS g,-4924.91 AS x,375.725 AS y
  UNION ALL SELECT 124507 AS g,-5015.72 AS x,393.48 AS y
  UNION ALL SELECT 124508 AS g,-5100.12 AS x,472.324 AS y
  UNION ALL SELECT 124510 AS g,-5082.33 AS x,474.295 AS y
  UNION ALL SELECT 124511 AS g,-5097.48 AS x,383.49 AS y
) t ON c.`guid`=t.g AND ABS(c.`position_x`-t.x)<0.01 AND ABS(c.`position_y`-t.y)<0.01;
SELECT COUNT(*) AS `on_paths` FROM `creature_addon` a JOIN `waypoint_data` w ON w.`id`=a.`path_id` AND w.`point`=1 WHERE a.`guid` IN (71338,72620,72931,72935,72948,72952,63302,63903,73215,71292,71301,71302,72834,72836,72838,72840,72843,72845,72851,72852,72856,72858,72861,72863,72864,72869,72873,72875,72878,72880,72884,74111,74112,74113,71231,71234,71235,71259,71262,72723,72729,72732,72733,72735,72737,72738,72740,72741,72742,72765,73279,73316,73430,73805,73818,73867,73873,73931,73686,73690,73702,73712,73716,71232,71239,71241,71250,71253,71256,72727,72730,72731,72734,73284,73289,73815,73816,73834,76670,76676,76679,76682,77392,77393,77394,72837,72854,72860,72876,71273,71274,72659,72668,72680,72778,72804,72805,72810,72894,72895,72896,72897,72906,72910,72991,72992,73020,73055,73060,73063,73884,73915,73916,73918,72993,73026,73044,73046,73054,73907,73938,73943,73950,73964,73979,71172,71174,71177,71178,73186,73191,73261,73264,73268,73275,73315,73576,73580,73714,73806,73835,61887,73680,73691,81294,73678,73687,73692,73693,73694,73695,73697,73698,73721,71227,73704,73737,73824,92801,92803,92804,72853,72862,72866,71159,73329,73349,73406,73417,126591,126624,126653,126655,126665,73741,73764,73809,73856,73857,77494,77508,77525,77542,77552,78690,78691,78692,78693,78694,78695,78697,78699,78700,78701,78702,70010,71720,71775,72286,72300,72329,72332,74132,77861,81296,92033,92034,92035,92510,124507,124508,124510,124511);
