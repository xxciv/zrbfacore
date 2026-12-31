-- Borean Tundra: wrong place, right count (Wayfarer directive W9).
-- For these entries we now have the same number of spawns as TDB 8.3.7 and AzerothCore (which match each other here),
-- but part of ours sat in dump clusters away from TDB's spots (e.g. 44 of the 65 Oiled Fledgelings piled up away from
-- the oil fields). Each unmatched spawn moves to an unmatched TDB spot with TDB's movement, addon and patrol path.
-- Counts unchanged. Run after 2026_12_31_31. Warsong Marksmen stay at Warsong Hold (TDB has 3 of them ~700 yd away); spawns
-- that lead or follow a group (Enraged Tempests) are not moved.
-- Safe to run twice (absolute values by guid + entry; addon DELETE then INSERT).

-- Nerub'ar Venomspitter 24563: 12 moved
-- Nexus Watcher 24770: 9 moved
-- Winterfin Oracle 25216: 15 moved
-- Red Guardian Drake 25364: 3 moved
-- Enraged Tempest 25415: 14 moved
-- Magmoth Forager 25429: 15 moved
-- Magmoth Crusher 25434: 7 moved
-- Bloodspore Moth 25464: 24 moved
-- Bloodspore Harvester 25467: 15 moved
-- Bloodspore Roaster 25468: 6 moved
-- Bloodspore Firestarter 25470: 16 moved
-- Kvaldir Mistweaver 25479: 12 moved
-- Wooly Rhino Matriarch 25487: 10 moved
-- Wooly Rhino Bull 25489: 6 moved
-- Skadir Mariner 25523: 5 moved
-- Plagued Magnataur 25615: 13 moved
-- Nerub'ar Warrior 25619: 7 moved
-- Nerub'ar Tunneler 25622: 7 moved
-- Marsh Caribou 25680: 23 moved
-- Gorloc Waddler 25685: 6 moved
-- Gorloc Mud Splasher 25699: 15 moved
-- Coldarra Spellweaver 25722: 15 moved
-- Coldarra Wyrmkin 25728: 7 moved
-- Wooly Mammoth Bull 25743: 5 moved
-- Oil-covered Hawk 25748: 12 moved
-- Oil-soaked Caribou 25750: 5 moved
-- 55-D Collect-A-Tron 25793: 3 moved
-- Oiled Fledgeling 25817: 44 moved
-- Fizzcrank Recon Pilot 25841: 8 moved
-- Bone Warrior 26126: 9 moved
-- Nexus Drake Hatchling 26127: 7 moved
-- Fleeing Cultist 26189: 3 moved
-- Steam Cloud 32544: 4 moved

UPDATE `creature` SET `position_x`=3748.82,`position_y`=4717.92,`position_z`=-13.2016,`orientation`=3.29812,`MovementType`=1,`spawndist`=5 WHERE `guid`=118187 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57139, 27 yd
UPDATE `creature` SET `position_x`=3774.33,`position_y`=4681.18,`position_z`=-12.3075,`orientation`=5.56007,`MovementType`=1,`spawndist`=5 WHERE `guid`=118188 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57138, 28 yd
UPDATE `creature` SET `position_x`=3682.51,`position_y`=4688.85,`position_z`=-12.85,`orientation`=2.15929,`MovementType`=1,`spawndist`=5 WHERE `guid`=118189 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57146, 120 yd
UPDATE `creature` SET `position_x`=3716.63,`position_y`=4750.77,`position_z`=-13.809,`orientation`=0.227211,`MovementType`=1,`spawndist`=5 WHERE `guid`=118190 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57140, 36 yd
UPDATE `creature` SET `position_x`=3587.59,`position_y`=4755.59,`position_z`=-12.9955,`orientation`=4.64899,`MovementType`=1,`spawndist`=5 WHERE `guid`=118191 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57143, 159 yd
UPDATE `creature` SET `position_x`=3644.44,`position_y`=4645.22,`position_z`=-13.6715,`orientation`=4.09921,`MovementType`=1,`spawndist`=5 WHERE `guid`=118192 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57145, 226 yd
UPDATE `creature` SET `position_x`=3672.39,`position_y`=4856.66,`position_z`=-12.9953,`orientation`=4.99065,`MovementType`=1,`spawndist`=5 WHERE `guid`=118193 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57141, 31 yd
UPDATE `creature` SET `position_x`=3673.61,`position_y`=4630.21,`position_z`=-12.9948,`orientation`=0.364649,`MovementType`=1,`spawndist`=5 WHERE `guid`=118194 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57148, 288 yd
UPDATE `creature` SET `position_x`=3698.37,`position_y`=4621.97,`position_z`=-7.99667,`orientation`=0.117257,`MovementType`=1,`spawndist`=5 WHERE `guid`=118195 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57136, 305 yd
UPDATE `creature` SET `position_x`=3760.84,`position_y`=4622.56,`position_z`=-12.9944,`orientation`=1.29535,`MovementType`=1,`spawndist`=5 WHERE `guid`=118196 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57137, 280 yd
UPDATE `creature` SET `position_x`=3703.05,`position_y`=4649.7,`position_z`=-12.9836,`orientation`=3.84396,`MovementType`=1,`spawndist`=5 WHERE `guid`=118197 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57147, 188 yd
UPDATE `creature` SET `position_x`=3649.7,`position_y`=4814.95,`position_z`=-13.322,`orientation`=4.55082,`MovementType`=1,`spawndist`=5 WHERE `guid`=118198 AND `id`=24563; -- Nerub'ar Venomspitter, TDB 57142, 24 yd
UPDATE `creature` SET `position_x`=3721.69,`position_y`=6769.55,`position_z`=434.06,`orientation`=3.00543,`MovementType`=2,`spawndist`=0 WHERE `guid`=103654 AND `id`=24770; -- Nexus Watcher, TDB 124117, 20 yd
UPDATE `creature` SET `position_x`=4038.05,`position_y`=7165.02,`position_z`=238.298,`orientation`=3.27256,`MovementType`=2,`spawndist`=0 WHERE `guid`=103655 AND `id`=24770; -- Nexus Watcher, TDB 124124, 359 yd
UPDATE `creature` SET `position_x`=3939.18,`position_y`=6790.81,`position_z`=282.544,`orientation`=3.71471,`MovementType`=2,`spawndist`=0 WHERE `guid`=103656 AND `id`=24770; -- Nexus Watcher, TDB 124122, 117 yd
UPDATE `creature` SET `position_x`=4153.97,`position_y`=7033.59,`position_z`=344.786,`orientation`=0.179893,`MovementType`=2,`spawndist`=0 WHERE `guid`=103657 AND `id`=24770; -- Nexus Watcher, TDB 124121, 570 yd
UPDATE `creature` SET `position_x`=4139.24,`position_y`=7034.89,`position_z`=270.522,`orientation`=1.30555,`MovementType`=2,`spawndist`=0 WHERE `guid`=103658 AND `id`=24770; -- Nexus Watcher, TDB 124125, 436 yd
UPDATE `creature` SET `position_x`=3757.91,`position_y`=6580.69,`position_z`=295.79,`orientation`=0.648543,`MovementType`=2,`spawndist`=0 WHERE `guid`=103846 AND `id`=24770; -- Nexus Watcher, TDB 124116, 48 yd
UPDATE `creature` SET `position_x`=3971.78,`position_y`=6806.6,`position_z`=510.364,`orientation`=3.27784,`MovementType`=2,`spawndist`=0 WHERE `guid`=103848 AND `id`=24770; -- Nexus Watcher, TDB 124119, 221 yd
UPDATE `creature` SET `position_x`=3684.25,`position_y`=7115.13,`position_z`=444.394,`orientation`=0.427723,`MovementType`=2,`spawndist`=0 WHERE `guid`=103849 AND `id`=24770; -- Nexus Watcher, TDB 124118, 34 yd
UPDATE `creature` SET `position_x`=3785.62,`position_y`=7350.96,`position_z`=394.815,`orientation`=2.02084,`MovementType`=2,`spawndist`=0 WHERE `guid`=103853 AND `id`=24770; -- Nexus Watcher, TDB 124126, 243 yd
UPDATE `creature` SET `position_x`=4284.06,`position_y`=6283.03,`position_z`=0.36084,`orientation`=4.25153,`MovementType`=1,`spawndist`=5 WHERE `guid`=97445 AND `id`=25216; -- Winterfin Oracle, TDB 122838, 54 yd
UPDATE `creature` SET `position_x`=4059.27,`position_y`=6266.11,`position_z`=22.159,`orientation`=0.283669,`MovementType`=1,`spawndist`=5 WHERE `guid`=97463 AND `id`=25216; -- Winterfin Oracle, TDB 122819, 153 yd
UPDATE `creature` SET `position_x`=4063.81,`position_y`=6264.57,`position_z`=23.4441,`orientation`=6.27412,`MovementType`=0,`spawndist`=0 WHERE `guid`=97466 AND `id`=25216; -- Winterfin Oracle, TDB 122792, 220 yd
UPDATE `creature` SET `position_x`=3928.94,`position_y`=6406.57,`position_z`=13.9941,`orientation`=2.76887,`MovementType`=1,`spawndist`=5 WHERE `guid`=97467 AND `id`=25216; -- Winterfin Oracle, TDB 122804, 103 yd
UPDATE `creature` SET `position_x`=3944.13,`position_y`=6368.61,`position_z`=11.397,`orientation`=3.53633,`MovementType`=1,`spawndist`=5 WHERE `guid`=97471 AND `id`=25216; -- Winterfin Oracle, TDB 122803, 19 yd
UPDATE `creature` SET `position_x`=4018.39,`position_y`=6276.51,`position_z`=7.83475,`orientation`=5.63688,`MovementType`=1,`spawndist`=5 WHERE `guid`=97476 AND `id`=25216; -- Winterfin Oracle, TDB 122817, 28 yd
UPDATE `creature` SET `position_x`=4022.49,`position_y`=6326.39,`position_z`=8.52253,`orientation`=3.34116,`MovementType`=1,`spawndist`=5 WHERE `guid`=97478 AND `id`=25216; -- Winterfin Oracle, TDB 122818, 46 yd
UPDATE `creature` SET `position_x`=3997.04,`position_y`=6348.2,`position_z`=8.05543,`orientation`=5.09534,`MovementType`=1,`spawndist`=5 WHERE `guid`=97479 AND `id`=25216; -- Winterfin Oracle, TDB 122816, 41 yd
UPDATE `creature` SET `position_x`=4188.7,`position_y`=6304.81,`position_z`=13.3154,`orientation`=1.88304,`MovementType`=1,`spawndist`=5 WHERE `guid`=97491 AND `id`=25216; -- Winterfin Oracle, TDB 122829, 111 yd
UPDATE `creature` SET `position_x`=4169.87,`position_y`=6174.96,`position_z`=9.27637,`orientation`=0.481337,`MovementType`=1,`spawndist`=5 WHERE `guid`=97492 AND `id`=25216; -- Winterfin Oracle, TDB 122835, 17 yd
UPDATE `creature` SET `position_x`=4293.75,`position_y`=6214.58,`position_z`=0.705102,`orientation`=1.24895,`MovementType`=1,`spawndist`=5 WHERE `guid`=97507 AND `id`=25216; -- Winterfin Oracle, TDB 122826, 226 yd
UPDATE `creature` SET `position_x`=4281.6,`position_y`=6403.95,`position_z`=0.652001,`orientation`=1.07258,`MovementType`=1,`spawndist`=5 WHERE `guid`=97508 AND `id`=25216; -- Winterfin Oracle, TDB 122830, 37 yd
UPDATE `creature` SET `position_x`=4213.42,`position_y`=6248.43,`position_z`=8.32139,`orientation`=3.03096,`MovementType`=1,`spawndist`=5 WHERE `guid`=97509 AND `id`=25216; -- Winterfin Oracle, TDB 122834, 28 yd
UPDATE `creature` SET `position_x`=4241.96,`position_y`=6190.66,`position_z`=0.937441,`orientation`=5.65487,`MovementType`=0,`spawndist`=0 WHERE `guid`=97510 AND `id`=25216; -- Winterfin Oracle, TDB 122849, 16 yd
UPDATE `creature` SET `position_x`=4293.91,`position_y`=6261.33,`position_z`=0.829847,`orientation`=1.10279,`MovementType`=1,`spawndist`=5 WHERE `guid`=97511 AND `id`=25216; -- Winterfin Oracle, TDB 122836, 25 yd
UPDATE `creature` SET `position_x`=3684.19,`position_y`=5838.03,`position_z`=208.134,`orientation`=1.62611,`MovementType`=2,`spawndist`=0 WHERE `guid`=103252 AND `id`=25364; -- Red Guardian Drake, TDB 97987, 129 yd
UPDATE `creature` SET `position_x`=3700.3,`position_y`=6164.64,`position_z`=155.779,`orientation`=0.411589,`MovementType`=2,`spawndist`=0 WHERE `guid`=103253 AND `id`=25364; -- Red Guardian Drake, TDB 97983, 158 yd
UPDATE `creature` SET `position_x`=3688.44,`position_y`=6162.17,`position_z`=198.167,`orientation`=2.13737,`MovementType`=2,`spawndist`=0 WHERE `guid`=103254 AND `id`=25364; -- Red Guardian Drake, TDB 97982, 96 yd
UPDATE `creature` SET `position_x`=4554.44,`position_y`=6143.83,`position_z`=81.153,`orientation`=2.67571,`MovementType`=1,`spawndist`=5 WHERE `guid`=91007 AND `id`=25415; -- Enraged Tempest, TDB 102479, 389 yd
UPDATE `creature` SET `position_x`=4647.69,`position_y`=5949.15,`position_z`=48.8253,`orientation`=4.20112,`MovementType`=1,`spawndist`=5 WHERE `guid`=91014 AND `id`=25415; -- Enraged Tempest, TDB 102484, 50 yd
UPDATE `creature` SET `position_x`=4615.69,`position_y`=5992.75,`position_z`=65.772,`orientation`=3.95185,`MovementType`=1,`spawndist`=5 WHERE `guid`=91015 AND `id`=25415; -- Enraged Tempest, TDB 102483, 119 yd
UPDATE `creature` SET `position_x`=4594.76,`position_y`=6025.87,`position_z`=79.992,`orientation`=5.83412,`MovementType`=1,`spawndist`=5 WHERE `guid`=91017 AND `id`=25415; -- Enraged Tempest, TDB 102477, 161 yd
UPDATE `creature` SET `position_x`=4580.38,`position_y`=5951.37,`position_z`=63.8868,`orientation`=0.131261,`MovementType`=1,`spawndist`=5 WHERE `guid`=118399 AND `id`=25415; -- Enraged Tempest, TDB 102482, 76 yd
UPDATE `creature` SET `position_x`=4585.86,`position_y`=6143.73,`position_z`=84.8484,`orientation`=4.45508,`MovementType`=1,`spawndist`=5 WHERE `guid`=118401 AND `id`=25415; -- Enraged Tempest, TDB 102452, 356 yd
UPDATE `creature` SET `position_x`=4532.6,`position_y`=6132.28,`position_z`=77.6959,`orientation`=5.36468,`MovementType`=1,`spawndist`=5 WHERE `guid`=118402 AND `id`=25415; -- Enraged Tempest, TDB 102438, 332 yd
UPDATE `creature` SET `position_x`=4519.04,`position_y`=6094.4,`position_z`=79.5065,`orientation`=5.55378,`MovementType`=1,`spawndist`=5 WHERE `guid`=118403 AND `id`=25415; -- Enraged Tempest, TDB 102440, 261 yd
UPDATE `creature` SET `position_x`=4496.11,`position_y`=6109.2,`position_z`=79.6827,`orientation`=2.58962,`MovementType`=1,`spawndist`=5 WHERE `guid`=118404 AND `id`=25415; -- Enraged Tempest, TDB 102474, 303 yd
UPDATE `creature` SET `position_x`=4542.43,`position_y`=5985.95,`position_z`=72.3917,`orientation`=1.11638,`MovementType`=1,`spawndist`=5 WHERE `guid`=118405 AND `id`=25415; -- Enraged Tempest, TDB 102485, 92 yd
UPDATE `creature` SET `position_x`=4484.06,`position_y`=5988.08,`position_z`=61.3047,`orientation`=1.35234,`MovementType`=1,`spawndist`=5 WHERE `guid`=118407 AND `id`=25415; -- Enraged Tempest, TDB 102472, 27 yd
UPDATE `creature` SET `position_x`=4547.11,`position_y`=6057.48,`position_z`=77.9878,`orientation`=0.960552,`MovementType`=1,`spawndist`=5 WHERE `guid`=118409 AND `id`=25415; -- Enraged Tempest, TDB 102475, 47 yd
UPDATE `creature` SET `position_x`=4483.39,`position_y`=5916.8,`position_z`=61.7729,`orientation`=2.62508,`MovementType`=1,`spawndist`=5 WHERE `guid`=118411 AND `id`=25415; -- Enraged Tempest, TDB 102441, 24 yd
UPDATE `creature` SET `position_x`=4587.19,`position_y`=6076.33,`position_z`=81.0662,`orientation`=1.15346,`MovementType`=1,`spawndist`=5 WHERE `guid`=118412 AND `id`=25415; -- Enraged Tempest, TDB 102481, 225 yd
UPDATE `creature` SET `position_x`=4557.85,`position_y`=5156.33,`position_z`=68.0732,`orientation`=5.07891,`MovementType`=0,`spawndist`=0 WHERE `guid`=97361 AND `id`=25429; -- Magmoth Forager, TDB 103513, 30 yd
UPDATE `creature` SET `position_x`=4430.92,`position_y`=5262.94,`position_z`=76.0018,`orientation`=0.645772,`MovementType`=0,`spawndist`=0 WHERE `guid`=97363 AND `id`=25429; -- Magmoth Forager, TDB 103584, 118 yd
UPDATE `creature` SET `position_x`=4396.86,`position_y`=5404.9,`position_z`=84.9534,`orientation`=2.59717,`MovementType`=1,`spawndist`=5 WHERE `guid`=97367 AND `id`=25429; -- Magmoth Forager, TDB 103496, 21 yd
UPDATE `creature` SET `position_x`=4393.54,`position_y`=5393.9,`position_z`=84.8475,`orientation`=4.2586,`MovementType`=0,`spawndist`=0 WHERE `guid`=97368 AND `id`=25429; -- Magmoth Forager, TDB 103492, 34 yd
UPDATE `creature` SET `position_x`=4485.26,`position_y`=5304.62,`position_z`=81.1354,`orientation`=0.531153,`MovementType`=1,`spawndist`=5 WHERE `guid`=97370 AND `id`=25429; -- Magmoth Forager, TDB 103583, 27 yd
UPDATE `creature` SET `position_x`=4424.15,`position_y`=5415.71,`position_z`=80.5856,`orientation`=1.40749,`MovementType`=1,`spawndist`=5 WHERE `guid`=97372 AND `id`=25429; -- Magmoth Forager, TDB 103497, 289 yd
UPDATE `creature` SET `position_x`=4472.9,`position_y`=5144.14,`position_z`=60.742,`orientation`=0.977384,`MovementType`=0,`spawndist`=0 WHERE `guid`=97373 AND `id`=25429; -- Magmoth Forager, TDB 103519, 40 yd
UPDATE `creature` SET `position_x`=4303.23,`position_y`=5353.26,`position_z`=45.5664,`orientation`=3.15582,`MovementType`=1,`spawndist`=5 WHERE `guid`=97379 AND `id`=25429; -- Magmoth Forager, TDB 103489, 385 yd
UPDATE `creature` SET `position_x`=4342.38,`position_y`=5382.15,`position_z`=45.1312,`orientation`=2.27292,`MovementType`=1,`spawndist`=5 WHERE `guid`=97393 AND `id`=25429; -- Magmoth Forager, TDB 103493, 53 yd
UPDATE `creature` SET `position_x`=4423.98,`position_y`=5263.4,`position_z`=76.0579,`orientation`=5.79449,`MovementType`=0,`spawndist`=0 WHERE `guid`=97395 AND `id`=25429; -- Magmoth Forager, TDB 103582, 51 yd
UPDATE `creature` SET `position_x`=4444.8,`position_y`=5201.74,`position_z`=76.4327,`orientation`=3.1765,`MovementType`=0,`spawndist`=0 WHERE `guid`=97396 AND `id`=25429; -- Magmoth Forager, TDB 103567, 37 yd
UPDATE `creature` SET `position_x`=4481.76,`position_y`=5153.57,`position_z`=62.4487,`orientation`=0.787643,`MovementType`=1,`spawndist`=5 WHERE `guid`=97398 AND `id`=25429; -- Magmoth Forager, TDB 103571, 22 yd
UPDATE `creature` SET `position_x`=4280.64,`position_y`=5309.9,`position_z`=54.4178,`orientation`=0.837758,`MovementType`=0,`spawndist`=0 WHERE `guid`=97400 AND `id`=25429; -- Magmoth Forager, TDB 103486, 40 yd
UPDATE `creature` SET `position_x`=4332.9,`position_y`=5442.4,`position_z`=44.8251,`orientation`=5.28035,`MovementType`=1,`spawndist`=5 WHERE `guid`=97402 AND `id`=25429; -- Magmoth Forager, TDB 103491, 29 yd
UPDATE `creature` SET `position_x`=4355.13,`position_y`=5454.87,`position_z`=48.8798,`orientation`=4.64258,`MovementType`=0,`spawndist`=0 WHERE `guid`=97403 AND `id`=25429; -- Magmoth Forager, TDB 103501, 56 yd
UPDATE `creature` SET `position_x`=4484.13,`position_y`=5001.91,`position_z`=46.29,`orientation`=4.14859,`MovementType`=2,`spawndist`=0 WHERE `guid`=95552 AND `id`=25434; -- Magmoth Crusher, TDB 104194, 439 yd
UPDATE `creature` SET `position_x`=4504.26,`position_y`=5358.9,`position_z`=81.78,`orientation`=4.21554,`MovementType`=2,`spawndist`=0 WHERE `guid`=97352 AND `id`=25434; -- Magmoth Crusher, TDB 104192, 101 yd
UPDATE `creature` SET `position_x`=4387.23,`position_y`=5450.66,`position_z`=48.6951,`orientation`=2.51327,`MovementType`=0,`spawndist`=0 WHERE `guid`=97387 AND `id`=25434; -- Magmoth Crusher, TDB 104112, 86 yd
UPDATE `creature` SET `position_x`=4481.99,`position_y`=5267.53,`position_z`=76.02,`orientation`=3.01836,`MovementType`=2,`spawndist`=0 WHERE `guid`=97388 AND `id`=25434; -- Magmoth Crusher, TDB 104193, 48 yd
UPDATE `creature` SET `position_x`=4403.19,`position_y`=5156.29,`position_z`=53.46,`orientation`=5.57147,`MovementType`=2,`spawndist`=0 WHERE `guid`=97389 AND `id`=25434; -- Magmoth Crusher, TDB 104191, 122 yd
UPDATE `creature` SET `position_x`=4418.95,`position_y`=5423.01,`position_z`=81.46,`orientation`=4.16828,`MovementType`=2,`spawndist`=0 WHERE `guid`=97390 AND `id`=25434; -- Magmoth Crusher, TDB 104110, 102 yd
UPDATE `creature` SET `position_x`=4483.82,`position_y`=5028.79,`position_z`=51.54,`orientation`=5.35059,`MovementType`=2,`spawndist`=0 WHERE `guid`=97391 AND `id`=25434; -- Magmoth Crusher, TDB 104180, 355 yd
UPDATE `creature` SET `position_x`=2556.86,`position_y`=5562.01,`position_z`=54.8012,`orientation`=0.321795,`MovementType`=1,`spawndist`=5 WHERE `guid`=91097 AND `id`=25464; -- Bloodspore Moth, TDB 107106, 15 yd
UPDATE `creature` SET `position_x`=2889.19,`position_y`=5599.2,`position_z`=57.9592,`orientation`=5.13931,`MovementType`=1,`spawndist`=5 WHERE `guid`=91099 AND `id`=25464; -- Bloodspore Moth, TDB 132710, 118 yd
UPDATE `creature` SET `position_x`=2970.14,`position_y`=5459.77,`position_z`=60.6207,`orientation`=3.32056,`MovementType`=1,`spawndist`=5 WHERE `guid`=91100 AND `id`=25464; -- Bloodspore Moth, TDB 132698, 21 yd
UPDATE `creature` SET `position_x`=2822.26,`position_y`=5519.37,`position_z`=53.7416,`orientation`=0.402294,`MovementType`=2,`spawndist`=0 WHERE `guid`=91101 AND `id`=25464; -- Bloodspore Moth, TDB 132708, 125 yd
UPDATE `creature` SET `position_x`=2544.93,`position_y`=5592.54,`position_z`=40.3894,`orientation`=0.537087,`MovementType`=1,`spawndist`=5 WHERE `guid`=96426 AND `id`=25464; -- Bloodspore Moth, TDB 107105, 41 yd
UPDATE `creature` SET `position_x`=2644.84,`position_y`=5583.68,`position_z`=50.0621,`orientation`=5.39302,`MovementType`=1,`spawndist`=5 WHERE `guid`=96427 AND `id`=25464; -- Bloodspore Moth, TDB 132702, 45 yd
UPDATE `creature` SET `position_x`=2713.32,`position_y`=5552.45,`position_z`=47.2621,`orientation`=1.09079,`MovementType`=1,`spawndist`=5 WHERE `guid`=96428 AND `id`=25464; -- Bloodspore Moth, TDB 132703, 31 yd
UPDATE `creature` SET `position_x`=2820.59,`position_y`=5519.41,`position_z`=53.5736,`orientation`=2.29072,`MovementType`=1,`spawndist`=5 WHERE `guid`=96429 AND `id`=25464; -- Bloodspore Moth, TDB 132713, 43 yd
UPDATE `creature` SET `position_x`=2868.92,`position_y`=5538.84,`position_z`=58.0789,`orientation`=1.17806,`MovementType`=1,`spawndist`=5 WHERE `guid`=96430 AND `id`=25464; -- Bloodspore Moth, TDB 132712, 24 yd
UPDATE `creature` SET `position_x`=2512.03,`position_y`=5626.31,`position_z`=47.7227,`orientation`=5.62609,`MovementType`=0,`spawndist`=0 WHERE `guid`=96433 AND `id`=25464; -- Bloodspore Moth, TDB 107108, 15 yd
UPDATE `creature` SET `position_x`=2485.83,`position_y`=5608.29,`position_z`=54.9036,`orientation`=1.48337,`MovementType`=1,`spawndist`=5 WHERE `guid`=96434 AND `id`=25464; -- Bloodspore Moth, TDB 107107, 28 yd
UPDATE `creature` SET `position_x`=2442.68,`position_y`=5608.7,`position_z`=45.6029,`orientation`=4.32173,`MovementType`=1,`spawndist`=5 WHERE `guid`=96435 AND `id`=25464; -- Bloodspore Moth, TDB 107110, 40 yd
UPDATE `creature` SET `position_x`=2887.43,`position_y`=5522.5,`position_z`=57.5547,`orientation`=4.04649,`MovementType`=1,`spawndist`=5 WHERE `guid`=96437 AND `id`=25464; -- Bloodspore Moth, TDB 132714, 23 yd
UPDATE `creature` SET `position_x`=2916.08,`position_y`=5634.06,`position_z`=45.684,`orientation`=4.81711,`MovementType`=0,`spawndist`=0 WHERE `guid`=96438 AND `id`=25464; -- Bloodspore Moth, TDB 132716, 19 yd
UPDATE `creature` SET `position_x`=2677.08,`position_y`=5881.11,`position_z`=94.1931,`orientation`=0.377157,`MovementType`=1,`spawndist`=5 WHERE `guid`=97286 AND `id`=25464; -- Bloodspore Moth, TDB 132689, 19 yd
UPDATE `creature` SET `position_x`=2695.16,`position_y`=5847.68,`position_z`=97.2326,`orientation`=5.46936,`MovementType`=1,`spawndist`=5 WHERE `guid`=97287 AND `id`=25464; -- Bloodspore Moth, TDB 132688, 135 yd
UPDATE `creature` SET `position_x`=2670.72,`position_y`=5856.63,`position_z`=110.605,`orientation`=4.68171,`MovementType`=1,`spawndist`=5 WHERE `guid`=97288 AND `id`=25464; -- Bloodspore Moth, TDB 132694, 214 yd
UPDATE `creature` SET `position_x`=2491.24,`position_y`=5554.17,`position_z`=39.0045,`orientation`=3.39779,`MovementType`=1,`spawndist`=5 WHERE `guid`=97289 AND `id`=25464; -- Bloodspore Moth, TDB 107118, 575 yd
UPDATE `creature` SET `position_x`=2677.42,`position_y`=5825.77,`position_z`=99.0936,`orientation`=1.29078,`MovementType`=1,`spawndist`=5 WHERE `guid`=97290 AND `id`=25464; -- Bloodspore Moth, TDB 132690, 248 yd
UPDATE `creature` SET `position_x`=2747.09,`position_y`=5492.3,`position_z`=54.9339,`orientation`=4.57582,`MovementType`=1,`spawndist`=5 WHERE `guid`=97291 AND `id`=25464; -- Bloodspore Moth, TDB 132699, 425 yd
UPDATE `creature` SET `position_x`=2994.06,`position_y`=5649.14,`position_z`=51.6487,`orientation`=1.81,`MovementType`=1,`spawndist`=5 WHERE `guid`=97292 AND `id`=25464; -- Bloodspore Moth, TDB 132706, 197 yd
UPDATE `creature` SET `position_x`=2782.27,`position_y`=5597.72,`position_z`=44.3924,`orientation`=2.20148,`MovementType`=0,`spawndist`=0 WHERE `guid`=97293 AND `id`=25464; -- Bloodspore Moth, TDB 132705, 299 yd
UPDATE `creature` SET `position_x`=2948.98,`position_y`=5563.09,`position_z`=51.6489,`orientation`=1.22131,`MovementType`=1,`spawndist`=5 WHERE `guid`=97295 AND `id`=25464; -- Bloodspore Moth, TDB 132707, 44 yd
UPDATE `creature` SET `position_x`=2816.07,`position_y`=5620.52,`position_z`=47.3114,`orientation`=4.173,`MovementType`=1,`spawndist`=5 WHERE `guid`=97296 AND `id`=25464; -- Bloodspore Moth, TDB 132717, 39 yd
UPDATE `creature` SET `position_x`=2586.58,`position_y`=5552.83,`position_z`=35.9187,`orientation`=5.16913,`MovementType`=1,`spawndist`=5 WHERE `guid`=120031 AND `id`=25467; -- Bloodspore Harvester, TDB 107275, 131 yd
UPDATE `creature` SET `position_x`=2684.04,`position_y`=5552.13,`position_z`=45.1256,`orientation`=4.51109,`MovementType`=1,`spawndist`=5 WHERE `guid`=120032 AND `id`=25467; -- Bloodspore Harvester, TDB 132736, 36 yd
UPDATE `creature` SET `position_x`=2819.76,`position_y`=5548.96,`position_z`=52.5093,`orientation`=2.50467,`MovementType`=1,`spawndist`=5 WHERE `guid`=120034 AND `id`=25467; -- Bloodspore Harvester, TDB 132735, 65 yd
UPDATE `creature` SET `position_x`=2820.48,`position_y`=5581.73,`position_z`=48.7155,`orientation`=3.21371,`MovementType`=1,`spawndist`=5 WHERE `guid`=120035 AND `id`=25467; -- Bloodspore Harvester, TDB 132737, 58 yd
UPDATE `creature` SET `position_x`=2841.22,`position_y`=5496.42,`position_z`=55.7568,`orientation`=3.30767,`MovementType`=1,`spawndist`=5 WHERE `guid`=120037 AND `id`=25467; -- Bloodspore Harvester, TDB 132729, 175 yd
UPDATE `creature` SET `position_x`=3007.4,`position_y`=5614.75,`position_z`=51.7396,`orientation`=4.41589,`MovementType`=1,`spawndist`=5 WHERE `guid`=120038 AND `id`=25467; -- Bloodspore Harvester, TDB 132731, 244 yd
UPDATE `creature` SET `position_x`=2751.39,`position_y`=5463.34,`position_z`=56.176,`orientation`=6.17935,`MovementType`=1,`spawndist`=5 WHERE `guid`=120039 AND `id`=25467; -- Bloodspore Harvester, TDB 132726, 202 yd
UPDATE `creature` SET `position_x`=2720.11,`position_y`=5448.6,`position_z`=58.0386,`orientation`=1.82374,`MovementType`=1,`spawndist`=5 WHERE `guid`=120040 AND `id`=25467; -- Bloodspore Harvester, TDB 132725, 216 yd
UPDATE `creature` SET `position_x`=2523.31,`position_y`=5620.74,`position_z`=46.5407,`orientation`=6.09862,`MovementType`=1,`spawndist`=5 WHERE `guid`=120042 AND `id`=25467; -- Bloodspore Harvester, TDB 107285, 135 yd
UPDATE `creature` SET `position_x`=2611.8,`position_y`=5559.32,`position_z`=38.6458,`orientation`=2.20297,`MovementType`=1,`spawndist`=5 WHERE `guid`=120043 AND `id`=25467; -- Bloodspore Harvester, TDB 132739, 93 yd
UPDATE `creature` SET `position_x`=2543.69,`position_y`=5625.33,`position_z`=43.1256,`orientation`=2.29269,`MovementType`=1,`spawndist`=5 WHERE `guid`=120044 AND `id`=25467; -- Bloodspore Harvester, TDB 107266, 53 yd
UPDATE `creature` SET `position_x`=2880.82,`position_y`=5637.64,`position_z`=42.7428,`orientation`=1.72503,`MovementType`=1,`spawndist`=5 WHERE `guid`=120045 AND `id`=25467; -- Bloodspore Harvester, TDB 132733, 33 yd
UPDATE `creature` SET `position_x`=2960.03,`position_y`=5546.33,`position_z`=50.8989,`orientation`=6.12188,`MovementType`=1,`spawndist`=5 WHERE `guid`=120047 AND `id`=25467; -- Bloodspore Harvester, TDB 132730, 71 yd
UPDATE `creature` SET `position_x`=2995.77,`position_y`=5561.42,`position_z`=48.6303,`orientation`=0.616414,`MovementType`=1,`spawndist`=5 WHERE `guid`=20499924 AND `id`=25467; -- Bloodspore Harvester, TDB 132728, 339 yd
UPDATE `creature` SET `position_x`=2688.23,`position_y`=5479.66,`position_z`=56.2507,`orientation`=3.17103,`MovementType`=1,`spawndist`=5 WHERE `guid`=20499927 AND `id`=25467; -- Bloodspore Harvester, TDB 107250, 181 yd
UPDATE `creature` SET `position_x`=2747.93,`position_y`=5599.25,`position_z`=47.8514,`orientation`=2.09439,`MovementType`=0,`spawndist`=0 WHERE `guid`=120048 AND `id`=25468; -- Bloodspore Roaster, TDB 132747, 146 yd
UPDATE `creature` SET `position_x`=2746.99,`position_y`=5617.97,`position_z`=47.9604,`orientation`=1.74533,`MovementType`=0,`spawndist`=0 WHERE `guid`=120049 AND `id`=25468; -- Bloodspore Roaster, TDB 132742, 74 yd
UPDATE `creature` SET `position_x`=2731.67,`position_y`=5615.71,`position_z`=47.9604,`orientation`=1.36136,`MovementType`=0,`spawndist`=0 WHERE `guid`=120050 AND `id`=25468; -- Bloodspore Roaster, TDB 132741, 83 yd
UPDATE `creature` SET `position_x`=2505.96,`position_y`=5653.62,`position_z`=48.9889,`orientation`=1.57144,`MovementType`=1,`spawndist`=5 WHERE `guid`=120051 AND `id`=25468; -- Bloodspore Roaster, TDB 107360, 120 yd
UPDATE `creature` SET `position_x`=2779.26,`position_y`=5547.21,`position_z`=45.5862,`orientation`=1.43117,`MovementType`=0,`spawndist`=0 WHERE `guid`=120052 AND `id`=25468; -- Bloodspore Roaster, TDB 132743, 297 yd
UPDATE `creature` SET `position_x`=2736.22,`position_y`=5592.95,`position_z`=47.9603,`orientation`=1.50098,`MovementType`=0,`spawndist`=0 WHERE `guid`=120053 AND `id`=25468; -- Bloodspore Roaster, TDB 132746, 52 yd
UPDATE `creature` SET `position_x`=2950.41,`position_y`=5456.1,`position_z`=57.2923,`orientation`=0.204463,`MovementType`=1,`spawndist`=5 WHERE `guid`=96407 AND `id`=25470; -- Bloodspore Firestarter, TDB 132764, 26 yd
UPDATE `creature` SET `position_x`=2880.52,`position_y`=5487.02,`position_z`=55.747,`orientation`=1.09721,`MovementType`=1,`spawndist`=5 WHERE `guid`=96408 AND `id`=25470; -- Bloodspore Firestarter, TDB 132765, 84 yd
UPDATE `creature` SET `position_x`=2859.22,`position_y`=5595.66,`position_z`=52.8757,`orientation`=3.26212,`MovementType`=1,`spawndist`=5 WHERE `guid`=96409 AND `id`=25470; -- Bloodspore Firestarter, TDB 132772, 46 yd
UPDATE `creature` SET `position_x`=2810.46,`position_y`=5643.29,`position_z`=48.0613,`orientation`=3.06976,`MovementType`=1,`spawndist`=5 WHERE `guid`=96410 AND `id`=25470; -- Bloodspore Firestarter, TDB 132766, 34 yd
UPDATE `creature` SET `position_x`=2618.94,`position_y`=5628.6,`position_z`=39.609,`orientation`=5.83177,`MovementType`=1,`spawndist`=5 WHERE `guid`=96412 AND `id`=25470; -- Bloodspore Firestarter, TDB 132771, 25 yd
UPDATE `creature` SET `position_x`=2483.27,`position_y`=5574.52,`position_z`=43.2811,`orientation`=5.47222,`MovementType`=1,`spawndist`=5 WHERE `guid`=96413 AND `id`=25470; -- Bloodspore Firestarter, TDB 107563, 54 yd
UPDATE `creature` SET `position_x`=2647.58,`position_y`=5580.74,`position_z`=43.5555,`orientation`=5.67627,`MovementType`=1,`spawndist`=5 WHERE `guid`=96415 AND `id`=25470; -- Bloodspore Firestarter, TDB 132769, 27 yd
UPDATE `creature` SET `position_x`=2910.42,`position_y`=5606.31,`position_z`=47.7708,`orientation`=5.95081,`MovementType`=1,`spawndist`=5 WHERE `guid`=96416 AND `id`=25470; -- Bloodspore Firestarter, TDB 132767, 83 yd
UPDATE `creature` SET `position_x`=2586.58,`position_y`=5648.33,`position_z`=40.2614,`orientation`=5.65256,`MovementType`=1,`spawndist`=5 WHERE `guid`=96417 AND `id`=25470; -- Bloodspore Firestarter, TDB 132760, 161 yd
UPDATE `creature` SET `position_x`=2547.09,`position_y`=5874.45,`position_z`=120.983,`orientation`=4.27335,`MovementType`=1,`spawndist`=5 WHERE `guid`=96418 AND `id`=25470; -- Bloodspore Firestarter, TDB 132761, 75 yd
UPDATE `creature` SET `position_x`=2487.56,`position_y`=5514.83,`position_z`=34.2843,`orientation`=1.4377,`MovementType`=1,`spawndist`=5 WHERE `guid`=96419 AND `id`=25470; -- Bloodspore Firestarter, TDB 107562, 446 yd
UPDATE `creature` SET `position_x`=2547.97,`position_y`=5873.49,`position_z`=121.003,`orientation`=5.08946,`MovementType`=1,`spawndist`=5 WHERE `guid`=96421 AND `id`=25470; -- Bloodspore Firestarter, TDB 107529, 40 yd
UPDATE `creature` SET `position_x`=2445.45,`position_y`=5567.87,`position_z`=40.5782,`orientation`=4.4738,`MovementType`=1,`spawndist`=5 WHERE `guid`=96422 AND `id`=25470; -- Bloodspore Firestarter, TDB 107554, 368 yd
UPDATE `creature` SET `position_x`=2514.69,`position_y`=5508.71,`position_z`=32.481,`orientation`=1.90933,`MovementType`=1,`spawndist`=5 WHERE `guid`=96423 AND `id`=25470; -- Bloodspore Firestarter, TDB 107564, 383 yd
UPDATE `creature` SET `position_x`=2882.75,`position_y`=5675.11,`position_z`=44.5976,`orientation`=4.90999,`MovementType`=1,`spawndist`=5 WHERE `guid`=96424 AND `id`=25470; -- Bloodspore Firestarter, TDB 132768, 237 yd
UPDATE `creature` SET `position_x`=2430.82,`position_y`=5651.55,`position_z`=53.1795,`orientation`=1.27438,`MovementType`=1,`spawndist`=5 WHERE `guid`=96425 AND `id`=25470; -- Bloodspore Firestarter, TDB 107557, 299 yd
UPDATE `creature` SET `position_x`=2956.55,`position_y`=6767.88,`position_z`=10.3407,`orientation`=3.735,`MovementType`=0,`spawndist`=0 WHERE `guid`=118295 AND `id`=25479; -- Kvaldir Mistweaver, TDB 108091, 117 yd
UPDATE `creature` SET `position_x`=2980.35,`position_y`=6706.45,`position_z`=23.9792,`orientation`=4.40463,`MovementType`=0,`spawndist`=0 WHERE `guid`=118296 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57053, 194 yd
UPDATE `creature` SET `position_x`=2933.21,`position_y`=6768.46,`position_z`=10.6687,`orientation`=5.89686,`MovementType`=0,`spawndist`=0 WHERE `guid`=118297 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57052, 64 yd
UPDATE `creature` SET `position_x`=2971.69,`position_y`=6865.27,`position_z`=0.635937,`orientation`=1.02742,`MovementType`=0,`spawndist`=0 WHERE `guid`=118299 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57048, 35 yd
UPDATE `creature` SET `position_x`=3009.42,`position_y`=6807.95,`position_z`=0.980674,`orientation`=0.36376,`MovementType`=0,`spawndist`=0 WHERE `guid`=118300 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57050, 47 yd
UPDATE `creature` SET `position_x`=3085.97,`position_y`=6735.3,`position_z`=0.746273,`orientation`=0.990279,`MovementType`=0,`spawndist`=0 WHERE `guid`=118301 AND `id`=25479; -- Kvaldir Mistweaver, TDB 108090, 25 yd
UPDATE `creature` SET `position_x`=2395.37,`position_y`=6899.99,`position_z`=-0.466291,`orientation`=2.10155,`MovementType`=0,`spawndist`=0 WHERE `guid`=118302 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57040, 34 yd
UPDATE `creature` SET `position_x`=2366.83,`position_y`=6772.9,`position_z`=0.00206021,`orientation`=3.16577,`MovementType`=0,`spawndist`=0 WHERE `guid`=118303 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57034, 41 yd
UPDATE `creature` SET `position_x`=2356.44,`position_y`=6703.22,`position_z`=1.14315,`orientation`=3.16275,`MovementType`=0,`spawndist`=0 WHERE `guid`=118304 AND `id`=25479; -- Kvaldir Mistweaver, TDB 108088, 21 yd
UPDATE `creature` SET `position_x`=2355.15,`position_y`=6738.72,`position_z`=0.362939,`orientation`=3.23646,`MovementType`=0,`spawndist`=0 WHERE `guid`=118305 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57033, 67 yd
UPDATE `creature` SET `position_x`=2434.25,`position_y`=6791.35,`position_z`=5.48058,`orientation`=2.4589,`MovementType`=0,`spawndist`=0 WHERE `guid`=118306 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57036, 16 yd
UPDATE `creature` SET `position_x`=2563.84,`position_y`=6883.57,`position_z`=-0.460322,`orientation`=1.94839,`MovementType`=0,`spawndist`=0 WHERE `guid`=118308 AND `id`=25479; -- Kvaldir Mistweaver, TDB 57044, 65 yd
UPDATE `creature` SET `position_x`=2019.21,`position_y`=6038.16,`position_z`=40.1174,`orientation`=1.42796,`MovementType`=1,`spawndist`=5 WHERE `guid`=95671 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109044, 27 yd
UPDATE `creature` SET `position_x`=2013.6,`position_y`=6088.66,`position_z`=39.9924,`orientation`=0.315551,`MovementType`=1,`spawndist`=5 WHERE `guid`=95680 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109135, 31 yd
UPDATE `creature` SET `position_x`=2063.41,`position_y`=6106.79,`position_z`=47.1083,`orientation`=3.58557,`MovementType`=1,`spawndist`=5 WHERE `guid`=95688 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109134, 292 yd
UPDATE `creature` SET `position_x`=2074.89,`position_y`=5870.81,`position_z`=47.2676,`orientation`=4.27015,`MovementType`=1,`spawndist`=5 WHERE `guid`=95689 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109126, 51 yd
UPDATE `creature` SET `position_x`=2088.01,`position_y`=5810.79,`position_z`=51.0188,`orientation`=5.8511,`MovementType`=1,`spawndist`=5 WHERE `guid`=95690 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109070, 26 yd
UPDATE `creature` SET `position_x`=2054.46,`position_y`=5748.39,`position_z`=41.9739,`orientation`=3.94006,`MovementType`=1,`spawndist`=5 WHERE `guid`=95691 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109071, 55 yd
UPDATE `creature` SET `position_x`=2017.05,`position_y`=6145.45,`position_z`=33.0131,`orientation`=0.61696,`MovementType`=1,`spawndist`=5 WHERE `guid`=95739 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109120, 1146 yd
UPDATE `creature` SET `position_x`=3271.99,`position_y`=5908.85,`position_z`=90.2638,`orientation`=6.09711,`MovementType`=1,`spawndist`=5 WHERE `guid`=95743 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109119, 48 yd
UPDATE `creature` SET `position_x`=3232.06,`position_y`=6037.4,`position_z`=79.3618,`orientation`=5.36045,`MovementType`=1,`spawndist`=5 WHERE `guid`=95748 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109138, 54 yd
UPDATE `creature` SET `position_x`=3283.54,`position_y`=6040.26,`position_z`=79.9008,`orientation`=1.45693,`MovementType`=1,`spawndist`=5 WHERE `guid`=95751 AND `id`=25487; -- Wooly Rhino Matriarch, TDB 109114, 64 yd
UPDATE `creature` SET `position_x`=2052.88,`position_y`=5790.71,`position_z`=40.8627,`orientation`=0.548457,`MovementType`=1,`spawndist`=5 WHERE `guid`=95692 AND `id`=25489; -- Wooly Rhino Bull, TDB 109617, 18 yd
UPDATE `creature` SET `position_x`=2110.3,`position_y`=5739.95,`position_z`=53.8067,`orientation`=5.70791,`MovementType`=1,`spawndist`=5 WHERE `guid`=95741 AND `id`=25489; -- Wooly Rhino Bull, TDB 109590, 1091 yd
UPDATE `creature` SET `position_x`=2058.24,`position_y`=5882.51,`position_z`=46.0406,`orientation`=6.09777,`MovementType`=1,`spawndist`=5 WHERE `guid`=95745 AND `id`=25489; -- Wooly Rhino Bull, TDB 109620, 1145 yd
UPDATE `creature` SET `position_x`=3286.03,`position_y`=6040.2,`position_z`=79.6056,`orientation`=2.93989,`MovementType`=1,`spawndist`=5 WHERE `guid`=95750 AND `id`=25489; -- Wooly Rhino Bull, TDB 109625, 63 yd
UPDATE `creature` SET `position_x`=3303.78,`position_y`=5920.33,`position_z`=86.9009,`orientation`=0.201531,`MovementType`=1,`spawndist`=5 WHERE `guid`=95756 AND `id`=25489; -- Wooly Rhino Bull, TDB 109618, 44 yd
UPDATE `creature` SET `position_x`=2519.57,`position_y`=6293.15,`position_z`=76.3097,`orientation`=3.17632,`MovementType`=1,`spawndist`=5 WHERE `guid`=95993 AND `id`=25489; -- Wooly Rhino Bull, TDB 109616, 22 yd
UPDATE `creature` SET `position_x`=1397.61,`position_y`=5994.96,`position_z`=5.29399,`orientation`=1.89073,`MovementType`=0,`spawndist`=0 WHERE `guid`=103680 AND `id`=25523; -- Skadir Mariner, TDB 54486, 192 yd
UPDATE `creature` SET `position_x`=1316.66,`position_y`=5970.99,`position_z`=22.2444,`orientation`=6.24969,`MovementType`=0,`spawndist`=0 WHERE `guid`=103681 AND `id`=25523; -- Skadir Mariner, TDB 46857, 126 yd
UPDATE `creature` SET `position_x`=1305.91,`position_y`=5545.42,`position_z`=5.55245,`orientation`=5.55649,`MovementType`=2,`spawndist`=0 WHERE `guid`=103682 AND `id`=25523; -- Skadir Mariner, TDB 28691, 63 yd
UPDATE `creature` SET `position_x`=1368.64,`position_y`=5597.19,`position_z`=12.2564,`orientation`=1.32712,`MovementType`=0,`spawndist`=0 WHERE `guid`=103683 AND `id`=25523; -- Skadir Mariner, TDB 28692, 45 yd
UPDATE `creature` SET `position_x`=1360.28,`position_y`=5656.09,`position_z`=5.90133,`orientation`=1.1166,`MovementType`=2,`spawndist`=0 WHERE `guid`=103689 AND `id`=25523; -- Skadir Mariner, TDB 28693, 117 yd
UPDATE `creature` SET `position_x`=4254.72,`position_y`=4229.21,`position_z`=100.588,`orientation`=4.09539,`MovementType`=1,`spawndist`=13 WHERE `guid`=97617 AND `id`=25615; -- Plagued Magnataur, TDB 97743, 96 yd
UPDATE `creature` SET `position_x`=3909.28,`position_y`=4187.81,`position_z`=37.2558,`orientation`=3.02123,`MovementType`=1,`spawndist`=13 WHERE `guid`=97618 AND `id`=25615; -- Plagued Magnataur, TDB 97728, 119 yd
UPDATE `creature` SET `position_x`=3981.3,`position_y`=4186.23,`position_z`=40.4369,`orientation`=2.10351,`MovementType`=1,`spawndist`=13 WHERE `guid`=97619 AND `id`=25615; -- Plagued Magnataur, TDB 97737, 23 yd
UPDATE `creature` SET `position_x`=3956.78,`position_y`=4133.05,`position_z`=49.5333,`orientation`=3.91732,`MovementType`=1,`spawndist`=13 WHERE `guid`=97620 AND `id`=25615; -- Plagued Magnataur, TDB 97717, 32 yd
UPDATE `creature` SET `position_x`=4086.01,`position_y`=4225.22,`position_z`=45.6164,`orientation`=5.56344,`MovementType`=1,`spawndist`=13 WHERE `guid`=97621 AND `id`=25615; -- Plagued Magnataur, TDB 97742, 33 yd
UPDATE `creature` SET `position_x`=3912.27,`position_y`=4095.72,`position_z`=39.6357,`orientation`=0.792304,`MovementType`=1,`spawndist`=13 WHERE `guid`=97622 AND `id`=25615; -- Plagued Magnataur, TDB 97738, 164 yd
UPDATE `creature` SET `position_x`=3988.59,`position_y`=4082.36,`position_z`=55.7409,`orientation`=1.60619,`MovementType`=1,`spawndist`=13 WHERE `guid`=97624 AND `id`=25615; -- Plagued Magnataur, TDB 97739, 90 yd
UPDATE `creature` SET `position_x`=3896.95,`position_y`=3989.39,`position_z`=43.7639,`orientation`=1.53126,`MovementType`=1,`spawndist`=13 WHERE `guid`=97625 AND `id`=25615; -- Plagued Magnataur, TDB 97734, 255 yd
UPDATE `creature` SET `position_x`=3952.9,`position_y`=3970.77,`position_z`=60.0636,`orientation`=3.63446,`MovementType`=2,`spawndist`=0 WHERE `guid`=97626 AND `id`=25615; -- Plagued Magnataur, TDB 97719, 59 yd
UPDATE `creature` SET `position_x`=3903.5,`position_y`=4084.43,`position_z`=37.495,`orientation`=6.14502,`MovementType`=1,`spawndist`=13 WHERE `guid`=97627 AND `id`=25615; -- Plagued Magnataur, TDB 97720, 29 yd
UPDATE `creature` SET `position_x`=4200.89,`position_y`=4209.7,`position_z`=82.3264,`orientation`=5.79136,`MovementType`=1,`spawndist`=13 WHERE `guid`=97628 AND `id`=25615; -- Plagued Magnataur, TDB 97744, 28 yd
UPDATE `creature` SET `position_x`=3873.27,`position_y`=4094.66,`position_z`=32.0457,`orientation`=2.70587,`MovementType`=1,`spawndist`=13 WHERE `guid`=99486 AND `id`=25615; -- Plagued Magnataur, TDB 97727, 502 yd
UPDATE `creature` SET `position_x`=3877.43,`position_y`=4186.51,`position_z`=35.0297,`orientation`=3.06632,`MovementType`=1,`spawndist`=13 WHERE `guid`=99488 AND `id`=25615; -- Plagued Magnataur, TDB 97735, 466 yd
UPDATE `creature` SET `position_x`=3476.69,`position_y`=4625.43,`position_z`=-12.9687,`orientation`=4.99064,`MovementType`=1,`spawndist`=5 WHERE `guid`=97569 AND `id`=25619; -- Nerub'ar Warrior, TDB 57151, 52 yd
UPDATE `creature` SET `position_x`=3638.91,`position_y`=4590.85,`position_z`=-12.9013,`orientation`=2.48673,`MovementType`=2,`spawndist`=0 WHERE `guid`=97573 AND `id`=25619; -- Nerub'ar Warrior, TDB 97945, 308 yd
UPDATE `creature` SET `position_x`=3668.7,`position_y`=4852.46,`position_z`=-12.75,`orientation`=0.310879,`MovementType`=2,`spawndist`=0 WHERE `guid`=97574 AND `id`=25619; -- Nerub'ar Warrior, TDB 57154, 62 yd
UPDATE `creature` SET `position_x`=3601.86,`position_y`=4804.11,`position_z`=-12.9952,`orientation`=4.30855,`MovementType`=1,`spawndist`=5 WHERE `guid`=97575 AND `id`=25619; -- Nerub'ar Warrior, TDB 57155, 39 yd
UPDATE `creature` SET `position_x`=3653.62,`position_y`=4706.43,`position_z`=-12.9351,`orientation`=4.66984,`MovementType`=2,`spawndist`=0 WHERE `guid`=97576 AND `id`=25619; -- Nerub'ar Warrior, TDB 57156, 68 yd
UPDATE `creature` SET `position_x`=3726.14,`position_y`=4638.59,`position_z`=-12.5575,`orientation`=0.157726,`MovementType`=1,`spawndist`=5 WHERE `guid`=97578 AND `id`=25619; -- Nerub'ar Warrior, TDB 57152, 48 yd
UPDATE `creature` SET `position_x`=3540.32,`position_y`=4553.92,`position_z`=-11.9877,`orientation`=2.21033,`MovementType`=2,`spawndist`=0 WHERE `guid`=97580 AND `id`=25619; -- Nerub'ar Warrior, TDB 57150, 72 yd
UPDATE `creature` SET `position_x`=3796.53,`position_y`=4664.67,`position_z`=-12.7174,`orientation`=3.42783,`MovementType`=1,`spawndist`=5 WHERE `guid`=97571 AND `id`=25622; -- Nerub'ar Tunneler, TDB 57117, 37 yd
UPDATE `creature` SET `position_x`=3612.27,`position_y`=4743.57,`position_z`=-12.9952,`orientation`=3.79303,`MovementType`=1,`spawndist`=5 WHERE `guid`=97577 AND `id`=25622; -- Nerub'ar Tunneler, TDB 57125, 33 yd
UPDATE `creature` SET `position_x`=3658.64,`position_y`=4718.36,`position_z`=-12.9955,`orientation`=2.47356,`MovementType`=1,`spawndist`=5 WHERE `guid`=97591 AND `id`=25622; -- Nerub'ar Tunneler, TDB 57121, 209 yd
UPDATE `creature` SET `position_x`=3514.68,`position_y`=4532.1,`position_z`=-12.9955,`orientation`=0.761414,`MovementType`=1,`spawndist`=5 WHERE `guid`=97592 AND `id`=25622; -- Nerub'ar Tunneler, TDB 57110, 18 yd
UPDATE `creature` SET `position_x`=3639.99,`position_y`=4587.53,`position_z`=-12.9013,`orientation`=1.33234,`MovementType`=1,`spawndist`=5 WHERE `guid`=97593 AND `id`=25622; -- Nerub'ar Tunneler, TDB 98072, 48 yd
UPDATE `creature` SET `position_x`=3589.46,`position_y`=4670.9,`position_z`=-12.9956,`orientation`=5.50126,`MovementType`=1,`spawndist`=5 WHERE `guid`=97594 AND `id`=25622; -- Nerub'ar Tunneler, TDB 57126, 57 yd
UPDATE `creature` SET `position_x`=3736.52,`position_y`=4655.63,`position_z`=-12.8522,`orientation`=1.23264,`MovementType`=1,`spawndist`=5 WHERE `guid`=97595 AND `id`=25622; -- Nerub'ar Tunneler, TDB 57118, 48 yd
UPDATE `creature` SET `position_x`=2719.05,`position_y`=5266.04,`position_z`=71.6245,`orientation`=3.9619,`MovementType`=0,`spawndist`=0 WHERE `guid`=96482 AND `id`=25680; -- Marsh Caribou, TDB 103025, 891 yd
UPDATE `creature` SET `position_x`=2737.31,`position_y`=5260.85,`position_z`=70.4597,`orientation`=0.959931,`MovementType`=0,`spawndist`=0 WHERE `guid`=96483 AND `id`=25680; -- Marsh Caribou, TDB 103028, 956 yd
UPDATE `creature` SET `position_x`=2941.12,`position_y`=5246.79,`position_z`=60.764,`orientation`=1.51313,`MovementType`=1,`spawndist`=5 WHERE `guid`=96484 AND `id`=25680; -- Marsh Caribou, TDB 132671, 1140 yd
UPDATE `creature` SET `position_x`=2729.31,`position_y`=5282.22,`position_z`=70.9995,`orientation`=1.41372,`MovementType`=0,`spawndist`=0 WHERE `guid`=96486 AND `id`=25680; -- Marsh Caribou, TDB 103026, 625 yd
UPDATE `creature` SET `position_x`=2715.93,`position_y`=5279.79,`position_z`=69.8763,`orientation`=5.58505,`MovementType`=0,`spawndist`=0 WHERE `guid`=96487 AND `id`=25680; -- Marsh Caribou, TDB 103024, 615 yd
UPDATE `creature` SET `position_x`=2808.65,`position_y`=5416.67,`position_z`=61.0319,`orientation`=4.65511,`MovementType`=1,`spawndist`=5 WHERE `guid`=96490 AND `id`=25680; -- Marsh Caribou, TDB 132654, 27 yd
UPDATE `creature` SET `position_x`=2923.65,`position_y`=5264.53,`position_z`=60.7446,`orientation`=5.64507,`MovementType`=1,`spawndist`=5 WHERE `guid`=96491 AND `id`=25680; -- Marsh Caribou, TDB 132670, 114 yd
UPDATE `creature` SET `position_x`=2736.8,`position_y`=5276.03,`position_z`=70.9694,`orientation`=4.29351,`MovementType`=0,`spawndist`=0 WHERE `guid`=96493 AND `id`=25680; -- Marsh Caribou, TDB 103027, 74 yd
UPDATE `creature` SET `position_x`=2961.88,`position_y`=5317.06,`position_z`=63.2789,`orientation`=5.85749,`MovementType`=1,`spawndist`=5 WHERE `guid`=96495 AND `id`=25680; -- Marsh Caribou, TDB 132655, 62 yd
UPDATE `creature` SET `position_x`=3019.25,`position_y`=5371.27,`position_z`=65.7567,`orientation`=4.53001,`MovementType`=0,`spawndist`=0 WHERE `guid`=96496 AND `id`=25680; -- Marsh Caribou, TDB 132664, 34 yd
UPDATE `creature` SET `position_x`=3053.15,`position_y`=5358.45,`position_z`=62.6797,`orientation`=0.022373,`MovementType`=0,`spawndist`=0 WHERE `guid`=96497 AND `id`=25680; -- Marsh Caribou, TDB 132662, 174 yd
UPDATE `creature` SET `position_x`=3066.06,`position_y`=5184.97,`position_z`=64.1584,`orientation`=5.69529,`MovementType`=0,`spawndist`=0 WHERE `guid`=96498 AND `id`=25680; -- Marsh Caribou, TDB 132667, 268 yd
UPDATE `creature` SET `position_x`=3012.03,`position_y`=5206.28,`position_z`=64.2802,`orientation`=3.18347,`MovementType`=0,`spawndist`=0 WHERE `guid`=96499 AND `id`=25680; -- Marsh Caribou, TDB 132663, 444 yd
UPDATE `creature` SET `position_x`=3062.69,`position_y`=5290.82,`position_z`=58.0377,`orientation`=1.47024,`MovementType`=0,`spawndist`=0 WHERE `guid`=97312 AND `id`=25680; -- Marsh Caribou, TDB 132661, 51 yd
UPDATE `creature` SET `position_x`=3115.05,`position_y`=5151.9,`position_z`=40.8793,`orientation`=1.85355,`MovementType`=1,`spawndist`=5 WHERE `guid`=97313 AND `id`=25680; -- Marsh Caribou, TDB 103120, 270 yd
UPDATE `creature` SET `position_x`=3049.09,`position_y`=5146.68,`position_z`=43.1258,`orientation`=4.189,`MovementType`=1,`spawndist`=5 WHERE `guid`=97314 AND `id`=25680; -- Marsh Caribou, TDB 103058, 495 yd
UPDATE `creature` SET `position_x`=3085.04,`position_y`=5168.71,`position_z`=49.948,`orientation`=3.34348,`MovementType`=0,`spawndist`=0 WHERE `guid`=97315 AND `id`=25680; -- Marsh Caribou, TDB 132666, 390 yd
UPDATE `creature` SET `position_x`=3081.86,`position_y`=5115.2,`position_z`=34.079,`orientation`=1.71578,`MovementType`=1,`spawndist`=5 WHERE `guid`=97316 AND `id`=25680; -- Marsh Caribou, TDB 103122, 437 yd
UPDATE `creature` SET `position_x`=3050.52,`position_y`=5250.13,`position_z`=61.9913,`orientation`=2.02878,`MovementType`=0,`spawndist`=0 WHERE `guid`=97796 AND `id`=25680; -- Marsh Caribou, TDB 132657, 35 yd
UPDATE `creature` SET `position_x`=3139.9,`position_y`=5239.93,`position_z`=58.6239,`orientation`=0.564034,`MovementType`=0,`spawndist`=0 WHERE `guid`=97797 AND `id`=25680; -- Marsh Caribou, TDB 132658, 17 yd
UPDATE `creature` SET `position_x`=3160.51,`position_y`=5356.86,`position_z`=58.4138,`orientation`=6.10651,`MovementType`=0,`spawndist`=0 WHERE `guid`=97798 AND `id`=25680; -- Marsh Caribou, TDB 132656, 78 yd
UPDATE `creature` SET `position_x`=3122.1,`position_y`=5331.68,`position_z`=54.4108,`orientation`=2.54167,`MovementType`=1,`spawndist`=5 WHERE `guid`=97799 AND `id`=25680; -- Marsh Caribou, TDB 132669, 18 yd
UPDATE `creature` SET `position_x`=3073.19,`position_y`=5323.69,`position_z`=59.8513,`orientation`=1.75566,`MovementType`=0,`spawndist`=0 WHERE `guid`=97800 AND `id`=25680; -- Marsh Caribou, TDB 132659, 19 yd
UPDATE `creature` SET `position_x`=3153.09,`position_y`=4425.46,`position_z`=28.4713,`orientation`=2.46091,`MovementType`=0,`spawndist`=0 WHERE `guid`=97683 AND `id`=25685; -- Gorloc Waddler, TDB 103542, 672 yd
UPDATE `creature` SET `position_x`=3308.2,`position_y`=4660.93,`position_z`=31.2192,`orientation`=2.25148,`MovementType`=0,`spawndist`=0 WHERE `guid`=97689 AND `id`=25685; -- Gorloc Waddler, TDB 103586, 818 yd
UPDATE `creature` SET `position_x`=3240.35,`position_y`=4403.38,`position_z`=23.286,`orientation`=0.139626,`MovementType`=0,`spawndist`=0 WHERE `guid`=97697 AND `id`=25685; -- Gorloc Waddler, TDB 103587, 554 yd
UPDATE `creature` SET `position_x`=3134.68,`position_y`=4392.95,`position_z`=25.0933,`orientation`=0.296706,`MovementType`=0,`spawndist`=0 WHERE `guid`=97702 AND `id`=25685; -- Gorloc Waddler, TDB 103577, 651 yd
UPDATE `creature` SET `position_x`=3193.16,`position_y`=4450.5,`position_z`=28.0755,`orientation`=4.55531,`MovementType`=0,`spawndist`=0 WHERE `guid`=97722 AND `id`=25685; -- Gorloc Waddler, TDB 103534, 16 yd
UPDATE `creature` SET `position_x`=3344.59,`position_y`=4656.29,`position_z`=30.3372,`orientation`=3.33358,`MovementType`=0,`spawndist`=0 WHERE `guid`=97730 AND `id`=25685; -- Gorloc Waddler, TDB 103535, 56 yd
UPDATE `creature` SET `position_x`=3741.93,`position_y`=4131.78,`position_z`=24.4958,`orientation`=4.17134,`MovementType`=0,`spawndist`=0 WHERE `guid`=118324 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104761, 36 yd
UPDATE `creature` SET `position_x`=3759.44,`position_y`=4106.19,`position_z`=25.2228,`orientation`=5.63741,`MovementType`=0,`spawndist`=0 WHERE `guid`=118325 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104743, 45 yd
UPDATE `creature` SET `position_x`=3783.2,`position_y`=4098.9,`position_z`=26.916,`orientation`=0.558505,`MovementType`=0,`spawndist`=0 WHERE `guid`=118326 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104770, 23 yd
UPDATE `creature` SET `position_x`=3833.2,`position_y`=4049.84,`position_z`=24.688,`orientation`=0.855211,`MovementType`=0,`spawndist`=0 WHERE `guid`=118327 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104749, 61 yd
UPDATE `creature` SET `position_x`=3800.96,`position_y`=4008.38,`position_z`=24.4722,`orientation`=0.628319,`MovementType`=0,`spawndist`=0 WHERE `guid`=118328 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104750, 22 yd
UPDATE `creature` SET `position_x`=3754.36,`position_y`=3912.72,`position_z`=25.6159,`orientation`=4.32842,`MovementType`=0,`spawndist`=0 WHERE `guid`=118329 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104744, 93 yd
UPDATE `creature` SET `position_x`=3698.28,`position_y`=4028.69,`position_z`=24.1053,`orientation`=5.61996,`MovementType`=0,`spawndist`=0 WHERE `guid`=118330 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104776, 34 yd
UPDATE `creature` SET `position_x`=3246.97,`position_y`=3982.03,`position_z`=24.8846,`orientation`=2.33874,`MovementType`=0,`spawndist`=0 WHERE `guid`=118331 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104766, 426 yd
UPDATE `creature` SET `position_x`=3826.35,`position_y`=4020.9,`position_z`=26.4731,`orientation`=2.11185,`MovementType`=0,`spawndist`=0 WHERE `guid`=118332 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104748, 184 yd
UPDATE `creature` SET `position_x`=3691.53,`position_y`=4010.49,`position_z`=23.9563,`orientation`=0.820305,`MovementType`=0,`spawndist`=0 WHERE `guid`=118333 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104781, 24 yd
UPDATE `creature` SET `position_x`=3708.09,`position_y`=3921.93,`position_z`=24.8244,`orientation`=5.28835,`MovementType`=0,`spawndist`=0 WHERE `guid`=118335 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104742, 17 yd
UPDATE `creature` SET `position_x`=3523.82,`position_y`=3893.29,`position_z`=24.9026,`orientation`=2.21657,`MovementType`=0,`spawndist`=0 WHERE `guid`=118336 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104767, 142 yd
UPDATE `creature` SET `position_x`=3518.01,`position_y`=3980.56,`position_z`=28.4822,`orientation`=4.2586,`MovementType`=0,`spawndist`=0 WHERE `guid`=118337 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104778, 100 yd
UPDATE `creature` SET `position_x`=3485.33,`position_y`=3923.15,`position_z`=25.6253,`orientation`=0.244346,`MovementType`=0,`spawndist`=0 WHERE `guid`=118339 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104793, 184 yd
UPDATE `creature` SET `position_x`=3690.14,`position_y`=4114.28,`position_z`=24.0588,`orientation`=1.309,`MovementType`=0,`spawndist`=0 WHERE `guid`=118340 AND `id`=25699; -- Gorloc Mud Splasher, TDB 104765, 19 yd
UPDATE `creature` SET `position_x`=3911.38,`position_y`=6748.12,`position_z`=150.754,`orientation`=2.85447,`MovementType`=1,`spawndist`=5 WHERE `guid`=118369 AND `id`=25722; -- Coldarra Spellweaver, TDB 122756, 40 yd
UPDATE `creature` SET `position_x`=3982.27,`position_y`=6751.65,`position_z`=156.623,`orientation`=1.03405,`MovementType`=1,`spawndist`=5 WHERE `guid`=118370 AND `id`=25722; -- Coldarra Spellweaver, TDB 122754, 55 yd
UPDATE `creature` SET `position_x`=4128.49,`position_y`=6852.71,`position_z`=174.583,`orientation`=2.68566,`MovementType`=0,`spawndist`=0 WHERE `guid`=118371 AND `id`=25722; -- Coldarra Spellweaver, TDB 122737, 61 yd
UPDATE `creature` SET `position_x`=4050.77,`position_y`=6916.48,`position_z`=164.731,`orientation`=0.828174,`MovementType`=1,`spawndist`=5 WHERE `guid`=118372 AND `id`=25722; -- Coldarra Spellweaver, TDB 122725, 20 yd
UPDATE `creature` SET `position_x`=4077.92,`position_y`=7058.65,`position_z`=166.216,`orientation`=1.24603,`MovementType`=1,`spawndist`=5 WHERE `guid`=118373 AND `id`=25722; -- Coldarra Spellweaver, TDB 122727, 122 yd
UPDATE `creature` SET `position_x`=4157.7,`position_y`=7114.29,`position_z`=171.804,`orientation`=1.79118,`MovementType`=1,`spawndist`=5 WHERE `guid`=118374 AND `id`=25722; -- Coldarra Spellweaver, TDB 122739, 59 yd
UPDATE `creature` SET `position_x`=4082.31,`position_y`=7179.78,`position_z`=175.063,`orientation`=2.86896,`MovementType`=1,`spawndist`=5 WHERE `guid`=118375 AND `id`=25722; -- Coldarra Spellweaver, TDB 122738, 100 yd
UPDATE `creature` SET `position_x`=3884.26,`position_y`=7187.17,`position_z`=167.39,`orientation`=2.90415,`MovementType`=1,`spawndist`=5 WHERE `guid`=118376 AND `id`=25722; -- Coldarra Spellweaver, TDB 122726, 53 yd
UPDATE `creature` SET `position_x`=3854.03,`position_y`=7279.29,`position_z`=177.309,`orientation`=0.996877,`MovementType`=1,`spawndist`=5 WHERE `guid`=118377 AND `id`=25722; -- Coldarra Spellweaver, TDB 122740, 58 yd
UPDATE `creature` SET `position_x`=3786.59,`position_y`=7345.53,`position_z`=199.033,`orientation`=2.29233,`MovementType`=1,`spawndist`=5 WHERE `guid`=118378 AND `id`=25722; -- Coldarra Spellweaver, TDB 122724, 213 yd
UPDATE `creature` SET `position_x`=3726.07,`position_y`=7141.6,`position_z`=162.398,`orientation`=5.17604,`MovementType`=1,`spawndist`=5 WHERE `guid`=118379 AND `id`=25722; -- Coldarra Spellweaver, TDB 122744, 23 yd
UPDATE `creature` SET `position_x`=4016.2,`position_y`=6675.25,`position_z`=175.343,`orientation`=4.96588,`MovementType`=1,`spawndist`=5 WHERE `guid`=118380 AND `id`=25722; -- Coldarra Spellweaver, TDB 122741, 532 yd
UPDATE `creature` SET `position_x`=3982.16,`position_y`=6816.33,`position_z`=158.917,`orientation`=0.457954,`MovementType`=1,`spawndist`=5 WHERE `guid`=118381 AND `id`=25722; -- Coldarra Spellweaver, TDB 122755, 391 yd
UPDATE `creature` SET `position_x`=3643.8,`position_y`=6857.33,`position_z`=160.435,`orientation`=1.41689,`MovementType`=1,`spawndist`=5 WHERE `guid`=118382 AND `id`=25722; -- Coldarra Spellweaver, TDB 122743, 17 yd
UPDATE `creature` SET `position_x`=3711.85,`position_y`=6760.1,`position_z`=158.97,`orientation`=5.75958,`MovementType`=1,`spawndist`=5 WHERE `guid`=118383 AND `id`=25722; -- Coldarra Spellweaver, TDB 122751, 59 yd
UPDATE `creature` SET `position_x`=4008.38,`position_y`=6776.67,`position_z`=161.801,`orientation`=3.94795,`MovementType`=1,`spawndist`=5 WHERE `guid`=103806 AND `id`=25728; -- Coldarra Wyrmkin, TDB 122846, 282 yd
UPDATE `creature` SET `position_x`=3492.84,`position_y`=7109.36,`position_z`=214.988,`orientation`=5.85677,`MovementType`=1,`spawndist`=5 WHERE `guid`=103807 AND `id`=25728; -- Coldarra Wyrmkin, TDB 122814, 351 yd
UPDATE `creature` SET `position_x`=4114.5,`position_y`=6919.72,`position_z`=168.47,`orientation`=2.61145,`MovementType`=1,`spawndist`=5 WHERE `guid`=103857 AND `id`=25728; -- Coldarra Wyrmkin, TDB 122825, 400 yd
UPDATE `creature` SET `position_x`=4056.56,`position_y`=6855.35,`position_z`=165.638,`orientation`=-0.689647,`MovementType`=0,`spawndist`=0 WHERE `guid`=103869 AND `id`=25728; -- Coldarra Wyrmkin, TDB 122827, 336 yd
UPDATE `creature` SET `position_x`=3949.39,`position_y`=6782.82,`position_z`=153.945,`orientation`=6.05864,`MovementType`=1,`spawndist`=5 WHERE `guid`=103870 AND `id`=25728; -- Coldarra Wyrmkin, TDB 122845, 64 yd
UPDATE `creature` SET `position_x`=3583.83,`position_y`=6845.97,`position_z`=174.005,`orientation`=1.54833,`MovementType`=1,`spawndist`=5 WHERE `guid`=103881 AND `id`=25728; -- Coldarra Wyrmkin, TDB 122820, 33 yd
UPDATE `creature` SET `position_x`=4082.2,`position_y`=6888.15,`position_z`=167.542,`orientation`=6.02805,`MovementType`=1,`spawndist`=5 WHERE `guid`=103883 AND `id`=25728; -- Coldarra Wyrmkin, TDB 122837, 467 yd
UPDATE `creature` SET `position_x`=3832.01,`position_y`=5364.4,`position_z`=25.4508,`orientation`=1.14385,`MovementType`=1,`spawndist`=5 WHERE `guid`=96502 AND `id`=25743; -- Wooly Mammoth Bull, TDB 109136, 303 yd
UPDATE `creature` SET `position_x`=3515.55,`position_y`=5206.24,`position_z`=28.5298,`orientation`=2.95841,`MovementType`=1,`spawndist`=5 WHERE `guid`=96508 AND `id`=25743; -- Wooly Mammoth Bull, TDB 109123, 42 yd
UPDATE `creature` SET `position_x`=3770.17,`position_y`=5279.19,`position_z`=29.2739,`orientation`=1.17927,`MovementType`=1,`spawndist`=5 WHERE `guid`=96510 AND `id`=25743; -- Wooly Mammoth Bull, TDB 109085, 36 yd
UPDATE `creature` SET `position_x`=3022.62,`position_y`=5441.75,`position_z`=58.7155,`orientation`=0.730103,`MovementType`=1,`spawndist`=5 WHERE `guid`=96516 AND `id`=25743; -- Wooly Mammoth Bull, TDB 132779, 65 yd
UPDATE `creature` SET `position_x`=3685.7,`position_y`=5381.44,`position_z`=37.4731,`orientation`=3.72959,`MovementType`=1,`spawndist`=5 WHERE `guid`=96558 AND `id`=25743; -- Wooly Mammoth Bull, TDB 109046, 57 yd
UPDATE `creature` SET `position_x`=3848.2,`position_y`=5047.92,`position_z`=-0.581763,`orientation`=3.64997,`MovementType`=1,`spawndist`=5 WHERE `guid`=86651 AND `id`=25748; -- Oil-covered Hawk, TDB 109839, 369 yd
UPDATE `creature` SET `position_x`=3943.7,`position_y`=5099,`position_z`=-0.3672,`orientation`=0.747169,`MovementType`=1,`spawndist`=5 WHERE `guid`=96170 AND `id`=25748; -- Oil-covered Hawk, TDB 109845, 554 yd
UPDATE `creature` SET `position_x`=3990.26,`position_y`=5137.1,`position_z`=-0.857873,`orientation`=2.30696,`MovementType`=1,`spawndist`=5 WHERE `guid`=96171 AND `id`=25748; -- Oil-covered Hawk, TDB 109885, 689 yd
UPDATE `creature` SET `position_x`=3949.54,`position_y`=5247.29,`position_z`=13.1236,`orientation`=3.26377,`MovementType`=1,`spawndist`=5 WHERE `guid`=96172 AND `id`=25748; -- Oil-covered Hawk, TDB 109883, 645 yd
UPDATE `creature` SET `position_x`=3821.45,`position_y`=5116.07,`position_z`=-1.38499,`orientation`=1.27626,`MovementType`=1,`spawndist`=5 WHERE `guid`=96173 AND `id`=25748; -- Oil-covered Hawk, TDB 109801, 329 yd
UPDATE `creature` SET `position_x`=3886.09,`position_y`=5193.58,`position_z`=13.1127,`orientation`=1.39507,`MovementType`=1,`spawndist`=5 WHERE `guid`=96194 AND `id`=25748; -- Oil-covered Hawk, TDB 109884, 492 yd
UPDATE `creature` SET `position_x`=3943.02,`position_y`=5096.89,`position_z`=-0.901126,`orientation`=0.451588,`MovementType`=1,`spawndist`=5 WHERE `guid`=96215 AND `id`=25748; -- Oil-covered Hawk, TDB 109788, 531 yd
UPDATE `creature` SET `position_x`=3864.21,`position_y`=5081.08,`position_z`=-1.385,`orientation`=3.82322,`MovementType`=1,`spawndist`=5 WHERE `guid`=96216 AND `id`=25748; -- Oil-covered Hawk, TDB 109847, 409 yd
UPDATE `creature` SET `position_x`=3649.7,`position_y`=4960.54,`position_z`=-1.20143,`orientation`=3.80877,`MovementType`=1,`spawndist`=5 WHERE `guid`=96217 AND `id`=25748; -- Oil-covered Hawk, TDB 109859, 130 yd
UPDATE `creature` SET `position_x`=3611.27,`position_y`=5002.64,`position_z`=-0.632051,`orientation`=0.490138,`MovementType`=1,`spawndist`=5 WHERE `guid`=96218 AND `id`=25748; -- Oil-covered Hawk, TDB 109849, 91 yd
UPDATE `creature` SET `position_x`=3991.61,`position_y`=5132.13,`position_z`=-0.755901,`orientation`=5.00986,`MovementType`=1,`spawndist`=5 WHERE `guid`=96251 AND `id`=25748; -- Oil-covered Hawk, TDB 109789, 26 yd
UPDATE `creature` SET `position_x`=3952.71,`position_y`=5145.97,`position_z`=-1.3941,`orientation`=3.69323,`MovementType`=1,`spawndist`=5 WHERE `guid`=96252 AND `id`=25748; -- Oil-covered Hawk, TDB 109846, 21 yd
UPDATE `creature` SET `position_x`=3848.67,`position_y`=5116.86,`position_z`=-1.385,`orientation`=2.74177,`MovementType`=1,`spawndist`=5 WHERE `guid`=96167 AND `id`=25750; -- Oil-soaked Caribou, TDB 110048, 440 yd
UPDATE `creature` SET `position_x`=3786.21,`position_y`=5112.57,`position_z`=-1.39552,`orientation`=3.77452,`MovementType`=1,`spawndist`=5 WHERE `guid`=96168 AND `id`=25750; -- Oil-soaked Caribou, TDB 110063, 302 yd
UPDATE `creature` SET `position_x`=3839.69,`position_y`=5019.47,`position_z`=-1.38499,`orientation`=1.51239,`MovementType`=1,`spawndist`=5 WHERE `guid`=96169 AND `id`=25750; -- Oil-soaked Caribou, TDB 110024, 450 yd
UPDATE `creature` SET `position_x`=3610.94,`position_y`=4979.85,`position_z`=-1.64804,`orientation`=4.17237,`MovementType`=1,`spawndist`=5 WHERE `guid`=96211 AND `id`=25750; -- Oil-soaked Caribou, TDB 110049, 43 yd
UPDATE `creature` SET `position_x`=3674.16,`position_y`=4990.56,`position_z`=-1.43005,`orientation`=1.46204,`MovementType`=1,`spawndist`=5 WHERE `guid`=96212 AND `id`=25750; -- Oil-soaked Caribou, TDB 110040, 36 yd
UPDATE `creature` SET `position_x`=3773.99,`position_y`=5034.26,`position_z`=-1.38499,`orientation`=0.900169,`MovementType`=1,`spawndist`=5 WHERE `guid`=96165 AND `id`=25793; -- 55-D Collect-A-Tron, TDB 114160, 350 yd
UPDATE `creature` SET `position_x`=3890.81,`position_y`=5275.84,`position_z`=13.1652,`orientation`=0.904045,`MovementType`=1,`spawndist`=5 WHERE `guid`=96166 AND `id`=25793; -- 55-D Collect-A-Tron, TDB 114162, 571 yd
UPDATE `creature` SET `position_x`=3746.4,`position_y`=5065.33,`position_z`=-1.49838,`orientation`=3.06535,`MovementType`=1,`spawndist`=5 WHERE `guid`=96200 AND `id`=25793; -- 55-D Collect-A-Tron, TDB 114158, 159 yd
UPDATE `creature` SET `position_x`=3797.52,`position_y`=5031.39,`position_z`=-0.384994,`orientation`=0.638347,`MovementType`=1,`spawndist`=5 WHERE `guid`=96174 AND `id`=25817; -- Oiled Fledgeling, TDB 116741, 317 yd
UPDATE `creature` SET `position_x`=3796.74,`position_y`=5034.06,`position_z`=-0.384994,`orientation`=1.41345,`MovementType`=1,`spawndist`=5 WHERE `guid`=96175 AND `id`=25817; -- Oiled Fledgeling, TDB 116742, 315 yd
UPDATE `creature` SET `position_x`=3816.56,`position_y`=5115.27,`position_z`=-0.384994,`orientation`=0.812536,`MovementType`=1,`spawndist`=5 WHERE `guid`=96176 AND `id`=25817; -- Oiled Fledgeling, TDB 116694, 322 yd
UPDATE `creature` SET `position_x`=3802.34,`position_y`=5034.85,`position_z`=-0.384994,`orientation`=3.22982,`MovementType`=1,`spawndist`=5 WHERE `guid`=96177 AND `id`=25817; -- Oiled Fledgeling, TDB 116740, 325 yd
UPDATE `creature` SET `position_x`=3887.53,`position_y`=5190.3,`position_z`=14.1127,`orientation`=0.913711,`MovementType`=1,`spawndist`=5 WHERE `guid`=96178 AND `id`=25817; -- Oiled Fledgeling, TDB 116753, 493 yd
UPDATE `creature` SET `position_x`=3884.91,`position_y`=5192.37,`position_z`=14.1127,`orientation`=0.743011,`MovementType`=1,`spawndist`=5 WHERE `guid`=96179 AND `id`=25817; -- Oiled Fledgeling, TDB 116752, 489 yd
UPDATE `creature` SET `position_x`=3881.93,`position_y`=5194.53,`position_z`=14.1127,`orientation`=1.00721,`MovementType`=1,`spawndist`=5 WHERE `guid`=96180 AND `id`=25817; -- Oiled Fledgeling, TDB 116754, 486 yd
UPDATE `creature` SET `position_x`=3943.2,`position_y`=5099.7,`position_z`=-0.362602,`orientation`=0.913289,`MovementType`=1,`spawndist`=5 WHERE `guid`=96181 AND `id`=25817; -- Oiled Fledgeling, TDB 116712, 552 yd
UPDATE `creature` SET `position_x`=3950.78,`position_y`=5243.84,`position_z`=13.1236,`orientation`=2.87979,`MovementType`=1,`spawndist`=5 WHERE `guid`=96182 AND `id`=25817; -- Oiled Fledgeling, TDB 116751, 667 yd
UPDATE `creature` SET `position_x`=3951.54,`position_y`=5249.29,`position_z`=13.1236,`orientation`=3.4383,`MovementType`=1,`spawndist`=5 WHERE `guid`=96183 AND `id`=25817; -- Oiled Fledgeling, TDB 116749, 670 yd
UPDATE `creature` SET `position_x`=3950.54,`position_y`=5248.29,`position_z`=13.1236,`orientation`=3.36848,`MovementType`=1,`spawndist`=5 WHERE `guid`=96184 AND `id`=25817; -- Oiled Fledgeling, TDB 116748, 668 yd
UPDATE `creature` SET `position_x`=3949.55,`position_y`=5245.24,`position_z`=13.1236,`orientation`=3.01942,`MovementType`=1,`spawndist`=5 WHERE `guid`=96185 AND `id`=25817; -- Oiled Fledgeling, TDB 116750, 664 yd
UPDATE `creature` SET `position_x`=3943.85,`position_y`=5096.15,`position_z`=0.012398,`orientation`=3.47102,`MovementType`=1,`spawndist`=5 WHERE `guid`=96186 AND `id`=25817; -- Oiled Fledgeling, TDB 116674, 600 yd
UPDATE `creature` SET `position_x`=3949.19,`position_y`=5147.24,`position_z`=-0.394099,`orientation`=3.9398,`MovementType`=1,`spawndist`=5 WHERE `guid`=96187 AND `id`=25817; -- Oiled Fledgeling, TDB 116739, 617 yd
UPDATE `creature` SET `position_x`=3953.81,`position_y`=5148.39,`position_z`=-0.394099,`orientation`=3.9082,`MovementType`=1,`spawndist`=5 WHERE `guid`=96188 AND `id`=25817; -- Oiled Fledgeling, TDB 116676, 623 yd
UPDATE `creature` SET `position_x`=3952.98,`position_y`=5145.36,`position_z`=-0.394099,`orientation`=3.87776,`MovementType`=1,`spawndist`=5 WHERE `guid`=96189 AND `id`=25817; -- Oiled Fledgeling, TDB 116675, 621 yd
UPDATE `creature` SET `position_x`=3819.92,`position_y`=5115.04,`position_z`=-0.384994,`orientation`=0.579071,`MovementType`=1,`spawndist`=5 WHERE `guid`=96190 AND `id`=25817; -- Oiled Fledgeling, TDB 116695, 415 yd
UPDATE `creature` SET `position_x`=3823.47,`position_y`=5114.48,`position_z`=-0.384994,`orientation`=1.56766,`MovementType`=1,`spawndist`=5 WHERE `guid`=96191 AND `id`=25817; -- Oiled Fledgeling, TDB 116692, 421 yd
UPDATE `creature` SET `position_x`=3865.87,`position_y`=5085.59,`position_z`=-0.385001,`orientation`=4.43035,`MovementType`=1,`spawndist`=5 WHERE `guid`=96192 AND `id`=25817; -- Oiled Fledgeling, TDB 116719, 464 yd
UPDATE `creature` SET `position_x`=3818.58,`position_y`=5119.76,`position_z`=-0.384994,`orientation`=0.667626,`MovementType`=1,`spawndist`=5 WHERE `guid`=96193 AND `id`=25817; -- Oiled Fledgeling, TDB 116693, 413 yd
UPDATE `creature` SET `position_x`=3611.36,`position_y`=5004.71,`position_z`=-0.385024,`orientation`=4.23027,`MovementType`=1,`spawndist`=5 WHERE `guid`=96219 AND `id`=25817; -- Oiled Fledgeling, TDB 116724, 94 yd
UPDATE `creature` SET `position_x`=3604.72,`position_y`=5001.84,`position_z`=-0.385736,`orientation`=1.59842,`MovementType`=1,`spawndist`=5 WHERE `guid`=96220 AND `id`=25817; -- Oiled Fledgeling, TDB 116723, 87 yd
UPDATE `creature` SET `position_x`=3606.28,`position_y`=5000.22,`position_z`=-0.391542,`orientation`=5.60141,`MovementType`=1,`spawndist`=5 WHERE `guid`=96221 AND `id`=25817; -- Oiled Fledgeling, TDB 116725, 85 yd
UPDATE `creature` SET `position_x`=3602.63,`position_y`=4994.33,`position_z`=-0.398038,`orientation`=0.362505,`MovementType`=1,`spawndist`=5 WHERE `guid`=96222 AND `id`=25817; -- Oiled Fledgeling, TDB 116726, 77 yd
UPDATE `creature` SET `position_x`=3661.55,`position_y`=4966.44,`position_z`=-0.45457,`orientation`=3.60508,`MovementType`=1,`spawndist`=5 WHERE `guid`=96223 AND `id`=25817; -- Oiled Fledgeling, TDB 116732, 145 yd
UPDATE `creature` SET `position_x`=3658.18,`position_y`=4966.17,`position_z`=-0.448569,`orientation`=3.74682,`MovementType`=1,`spawndist`=5 WHERE `guid`=96224 AND `id`=25817; -- Oiled Fledgeling, TDB 116734, 142 yd
UPDATE `creature` SET `position_x`=3654.27,`position_y`=4968.56,`position_z`=-0.668396,`orientation`=4.16949,`MovementType`=1,`spawndist`=5 WHERE `guid`=96225 AND `id`=25817; -- Oiled Fledgeling, TDB 116731, 138 yd
UPDATE `creature` SET `position_x`=3653.33,`position_y`=4963.54,`position_z`=-0.628292,`orientation`=3.75324,`MovementType`=1,`spawndist`=5 WHERE `guid`=96226 AND `id`=25817; -- Oiled Fledgeling, TDB 116733, 132 yd
UPDATE `creature` SET `position_x`=3849.73,`position_y`=5055.68,`position_z`=-0.384999,`orientation`=2.94732,`MovementType`=1,`spawndist`=5 WHERE `guid`=96227 AND `id`=25817; -- Oiled Fledgeling, TDB 116705, 378 yd
UPDATE `creature` SET `position_x`=3853.73,`position_y`=5056.21,`position_z`=-0.384999,`orientation`=1.60477,`MovementType`=1,`spawndist`=5 WHERE `guid`=96228 AND `id`=25817; -- Oiled Fledgeling, TDB 116721, 383 yd
UPDATE `creature` SET `position_x`=3854.2,`position_y`=5057.17,`position_z`=-0.384999,`orientation`=4.7577,`MovementType`=1,`spawndist`=5 WHERE `guid`=96229 AND `id`=25817; -- Oiled Fledgeling, TDB 116722, 385 yd
UPDATE `creature` SET `position_x`=3855.52,`position_y`=5055.77,`position_z`=-0.384999,`orientation`=1.0985,`MovementType`=1,`spawndist`=5 WHERE `guid`=96230 AND `id`=25817; -- Oiled Fledgeling, TDB 116720, 387 yd
UPDATE `creature` SET `position_x`=3864.53,`position_y`=5081.62,`position_z`=-0.385001,`orientation`=4.20355,`MovementType`=1,`spawndist`=5 WHERE `guid`=96231 AND `id`=25817; -- Oiled Fledgeling, TDB 116717, 461 yd
UPDATE `creature` SET `position_x`=3937.95,`position_y`=5100.09,`position_z`=-0.388913,`orientation`=2.18005,`MovementType`=1,`spawndist`=5 WHERE `guid`=96232 AND `id`=25817; -- Oiled Fledgeling, TDB 116713, 531 yd
UPDATE `creature` SET `position_x`=3941.06,`position_y`=5097.72,`position_z`=-0.32879,`orientation`=2.90445,`MovementType`=1,`spawndist`=5 WHERE `guid`=96233 AND `id`=25817; -- Oiled Fledgeling, TDB 116673, 532 yd
UPDATE `creature` SET `position_x`=3866.62,`position_y`=5084.66,`position_z`=-0.385,`orientation`=4.12982,`MovementType`=1,`spawndist`=5 WHERE `guid`=96234 AND `id`=25817; -- Oiled Fledgeling, TDB 116716, 465 yd
UPDATE `creature` SET `position_x`=3956.47,`position_y`=5141.98,`position_z`=-0.3941,`orientation`=3.73749,`MovementType`=1,`spawndist`=5 WHERE `guid`=96243 AND `id`=25817; -- Oiled Fledgeling, TDB 116715, 19 yd
UPDATE `creature` SET `position_x`=3989.56,`position_y`=5137.18,`position_z`=-0.385002,`orientation`=2.54126,`MovementType`=1,`spawndist`=5 WHERE `guid`=96244 AND `id`=25817; -- Oiled Fledgeling, TDB 116678, 19 yd
UPDATE `creature` SET `position_x`=3986.08,`position_y`=5133.88,`position_z`=-0.385003,`orientation`=3.81013,`MovementType`=1,`spawndist`=5 WHERE `guid`=96245 AND `id`=25817; -- Oiled Fledgeling, TDB 116677, 17 yd
UPDATE `creature` SET `position_x`=3954.76,`position_y`=5147.98,`position_z`=-0.394099,`orientation`=3.88926,`MovementType`=1,`spawndist`=5 WHERE `guid`=96246 AND `id`=25817; -- Oiled Fledgeling, TDB 116714, 16 yd
UPDATE `creature` SET `position_x`=3990.32,`position_y`=5134.46,`position_z`=-0.385002,`orientation`=4.06265,`MovementType`=1,`spawndist`=5 WHERE `guid`=96247 AND `id`=25817; -- Oiled Fledgeling, TDB 116756, 28 yd
UPDATE `creature` SET `position_x`=3987.61,`position_y`=5134.29,`position_z`=-0.385002,`orientation`=3.34204,`MovementType`=1,`spawndist`=5 WHERE `guid`=96248 AND `id`=25817; -- Oiled Fledgeling, TDB 116759, 26 yd
UPDATE `creature` SET `position_x`=3944.82,`position_y`=5100.7,`position_z`=-0.221674,`orientation`=6.00429,`MovementType`=1,`spawndist`=5 WHERE `guid`=96249 AND `id`=25817; -- Oiled Fledgeling, TDB 116711, 38 yd
UPDATE `creature` SET `position_x`=3991.68,`position_y`=5135.88,`position_z`=-0.385002,`orientation`=1.44651,`MovementType`=1,`spawndist`=5 WHERE `guid`=96250 AND `id`=25817; -- Oiled Fledgeling, TDB 116757, 31 yd
UPDATE `creature` SET `position_x`=3418.47,`position_y`=5076.99,`position_z`=14.2947,`orientation`=0.331613,`MovementType`=0,`spawndist`=0 WHERE `guid`=47656 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118664, 331 yd
UPDATE `creature` SET `position_x`=3591.06,`position_y`=5034.88,`position_z`=15.2107,`orientation`=4.57276,`MovementType`=0,`spawndist`=0 WHERE `guid`=47665 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118622, 143 yd
UPDATE `creature` SET `position_x`=3499.22,`position_y`=5079.69,`position_z`=13.6477,`orientation`=5.02655,`MovementType`=0,`spawndist`=0 WHERE `guid`=47702 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118686, 40 yd
UPDATE `creature` SET `position_x`=3525.88,`position_y`=5124.33,`position_z`=13.3699,`orientation`=0.890118,`MovementType`=0,`spawndist`=0 WHERE `guid`=117060 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118685, 367 yd
UPDATE `creature` SET `position_x`=3394.59,`position_y`=5143.99,`position_z`=13.1208,`orientation`=4.59022,`MovementType`=0,`spawndist`=0 WHERE `guid`=117061 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118634, 523 yd
UPDATE `creature` SET `position_x`=3493.85,`position_y`=5153.4,`position_z`=16.5017,`orientation`=0.820305,`MovementType`=0,`spawndist`=0 WHERE `guid`=117062 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118684, 409 yd
UPDATE `creature` SET `position_x`=3609.9,`position_y`=5059.68,`position_z`=13.0899,`orientation`=5.91667,`MovementType`=0,`spawndist`=0 WHERE `guid`=117063 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118620, 251 yd
UPDATE `creature` SET `position_x`=3669.97,`position_y`=5060.01,`position_z`=13.0899,`orientation`=1.09956,`MovementType`=0,`spawndist`=0 WHERE `guid`=117065 AND `id`=25841; -- Fizzcrank Recon Pilot, TDB 118643, 18 yd
UPDATE `creature` SET `position_x`=4187.16,`position_y`=4639.78,`position_z`=11.7606,`orientation`=4.85368,`MovementType`=1,`spawndist`=9 WHERE `guid`=97530 AND `id`=26126; -- Bone Warrior, TDB 97673, 36 yd
UPDATE `creature` SET `position_x`=4256.28,`position_y`=4588.71,`position_z`=19.9515,`orientation`=5.30755,`MovementType`=1,`spawndist`=9 WHERE `guid`=97531 AND `id`=26126; -- Bone Warrior, TDB 97669, 54 yd
UPDATE `creature` SET `position_x`=4182.8,`position_y`=4647.51,`position_z`=12.5106,`orientation`=2.08985,`MovementType`=1,`spawndist`=9 WHERE `guid`=97532 AND `id`=26126; -- Bone Warrior, TDB 97663, 27 yd
UPDATE `creature` SET `position_x`=4110.37,`position_y`=4648.76,`position_z`=11.9121,`orientation`=4.82406,`MovementType`=1,`spawndist`=9 WHERE `guid`=97533 AND `id`=26126; -- Bone Warrior, TDB 97666, 41 yd
UPDATE `creature` SET `position_x`=4143.14,`position_y`=4550.1,`position_z`=11.8416,`orientation`=3.43812,`MovementType`=1,`spawndist`=9 WHERE `guid`=97534 AND `id`=26126; -- Bone Warrior, TDB 97662, 28 yd
UPDATE `creature` SET `position_x`=4142.42,`position_y`=4683.54,`position_z`=12.9603,`orientation`=2.13902,`MovementType`=1,`spawndist`=9 WHERE `guid`=97535 AND `id`=26126; -- Bone Warrior, TDB 97664, 22 yd
UPDATE `creature` SET `position_x`=4145.19,`position_y`=4546.82,`position_z`=11.8416,`orientation`=3.67596,`MovementType`=1,`spawndist`=9 WHERE `guid`=97536 AND `id`=26126; -- Bone Warrior, TDB 97699, 78 yd
UPDATE `creature` SET `position_x`=4095.05,`position_y`=4683.75,`position_z`=11.7693,`orientation`=0.72306,`MovementType`=1,`spawndist`=9 WHERE `guid`=97537 AND `id`=26126; -- Bone Warrior, TDB 97671, 85 yd
UPDATE `creature` SET `position_x`=4087.72,`position_y`=4610.66,`position_z`=11.8416,`orientation`=0.302074,`MovementType`=1,`spawndist`=9 WHERE `guid`=97538 AND `id`=26126; -- Bone Warrior, TDB 97668, 170 yd
UPDATE `creature` SET `position_x`=4176.25,`position_y`=7028.53,`position_z`=222.752,`orientation`=4.64258,`MovementType`=2,`spawndist`=0 WHERE `guid`=103255 AND `id`=26127; -- Nexus Drake Hatchling, TDB 121047, 165 yd
UPDATE `creature` SET `position_x`=3737.75,`position_y`=7349.19,`position_z`=277.853,`orientation`=5.26361,`MovementType`=2,`spawndist`=0 WHERE `guid`=103256 AND `id`=26127; -- Nexus Drake Hatchling, TDB 121042, 502 yd
UPDATE `creature` SET `position_x`=4203.81,`position_y`=7207.78,`position_z`=258.847,`orientation`=4.90547,`MovementType`=2,`spawndist`=0 WHERE `guid`=103837 AND `id`=26127; -- Nexus Drake Hatchling, TDB 121043, 310 yd
UPDATE `creature` SET `position_x`=3664.18,`position_y`=7341.13,`position_z`=266.187,`orientation`=3.68347,`MovementType`=2,`spawndist`=0 WHERE `guid`=103838 AND `id`=26127; -- Nexus Drake Hatchling, TDB 121045, 83 yd
UPDATE `creature` SET `position_x`=4107.46,`position_y`=6864.08,`position_z`=205.832,`orientation`=5.29751,`MovementType`=2,`spawndist`=0 WHERE `guid`=103839 AND `id`=26127; -- Nexus Drake Hatchling, TDB 121044, 150 yd
UPDATE `creature` SET `position_x`=4038.05,`position_y`=7165.02,`position_z`=238.298,`orientation`=5.88643,`MovementType`=2,`spawndist`=0 WHERE `guid`=103840 AND `id`=26127; -- Nexus Drake Hatchling, TDB 121041, 166 yd
UPDATE `creature` SET `position_x`=3853.83,`position_y`=7322.09,`position_z`=252.68,`orientation`=1.44448,`MovementType`=2,`spawndist`=0 WHERE `guid`=103842 AND `id`=26127; -- Nexus Drake Hatchling, TDB 121046, 80 yd
UPDATE `creature` SET `position_x`=3392.06,`position_y`=3630.6,`position_z`=19.4975,`orientation`=4.82596,`MovementType`=1,`spawndist`=5 WHERE `guid`=111559 AND `id`=26189; -- Fleeing Cultist, TDB 102713, 94 yd
UPDATE `creature` SET `position_x`=3389.83,`position_y`=3650.14,`position_z`=20.3767,`orientation`=4.82596,`MovementType`=1,`spawndist`=5 WHERE `guid`=114742 AND `id`=26189; -- Fleeing Cultist, TDB 102738, 75 yd
UPDATE `creature` SET `position_x`=3369.02,`position_y`=3644.44,`position_z`=21.0651,`orientation`=4.40467,`MovementType`=1,`spawndist`=5 WHERE `guid`=114743 AND `id`=26189; -- Fleeing Cultist, TDB 102714, 41 yd
UPDATE `creature` SET `position_x`=4033.07,`position_y`=4524.1,`position_z`=-1.63039,`orientation`=2.27993,`MovementType`=1,`spawndist`=5 WHERE `guid`=15155 AND `id`=32544; -- Steam Cloud, TDB 152233, 585 yd
UPDATE `creature` SET `position_x`=3698.67,`position_y`=4904.56,`position_z`=-13.6717,`orientation`=2.27993,`MovementType`=1,`spawndist`=5 WHERE `guid`=86581 AND `id`=32544; -- Steam Cloud, TDB 152232, 374 yd
UPDATE `creature` SET `position_x`=3452.67,`position_y`=4685.5,`position_z`=-12.9957,`orientation`=2.27993,`MovementType`=1,`spawndist`=5 WHERE `guid`=86582 AND `id`=32544; -- Steam Cloud, TDB 152231, 328 yd
UPDATE `creature` SET `position_x`=4079.2,`position_y`=5089.02,`position_z`=-1.50956,`orientation`=2.27993,`MovementType`=1,`spawndist`=5 WHERE `guid`=103187 AND `id`=32544; -- Steam Cloud, TDB 152234, 26 yd

DELETE FROM `creature_addon` WHERE `guid` IN (118187,118188,118189,118190,118191,118192,118193,118194,118195,118196,118197,118198,103654,103655,103656,103657,103658,103846,103848,103849,103853,97445,97463,97466,97467,97471,97476,97478,97479,97491,97492,97507,97508,97509,97510,97511,103252,103253,103254,91007,91014,91015,91017,118399,118401,118402,118403,118404,118405,118407,118409,118411,118412,97361,97363,97367,97368,97370,97372,97373,97379,97393,97395,97396,97398,97400,97402,97403,95552,97352,97387,97388,97389,97390,97391,91097,91099,91100,91101,96426,96427,96428,96429,96430,96433,96434,96435,96437,96438,97286,97287,97288,97289,97290,97291,97292,97293,97295,97296,120031,120032,120034,120035,120037,120038,120039,120040,120042,120043,120044,120045,120047,20499924,20499927,120048,120049,120050,120051,120052,120053,96407,96408,96409,96410,96412,96413,96415,96416,96417,96418,96419,96421,96422,96423,96424,96425,118295,118296,118297,118299,118300,118301,118302,118303,118304,118305,118306,118308,95671,95680,95688,95689,95690,95691,95739,95743,95748,95751,95692,95741,95745,95750,95756,95993,103680,103681,103682,103683,103689,97617,97618,97619,97620,97621,97622,97624,97625,97626,97627,97628,99486,99488,97569,97573,97574,97575,97576,97578,97580,97571,97577,97591,97592,97593,97594,97595,96482,96483,96484,96486,96487,96490,96491,96493,96495,96496,96497,96498,96499,97312,97313,97314,97315,97316,97796,97797,97798,97799,97800,97683,97689,97697,97702,97722,97730,118324,118325,118326,118327,118328,118329,118330,118331,118332,118333,118335,118336,118337,118339,118340,118369,118370,118371,118372,118373,118374,118375,118376,118377,118378,118379,118380,118381,118382,118383,103806,103807,103857,103869,103870,103881,103883,96502,96508,96510,96516,96558,86651,96170,96171,96172,96173,96194,96215,96216,96217,96218,96251,96252,96167,96168,96169,96211,96212,96165,96166,96200,96174,96175,96176,96177,96178,96179,96180,96181,96182,96183,96184,96185,96186,96187,96188,96189,96190,96191,96192,96193,96219,96220,96221,96222,96223,96224,96225,96226,96227,96228,96229,96230,96231,96232,96233,96234,96243,96244,96245,96246,96247,96248,96249,96250,47656,47665,47702,117060,117061,117062,117063,117065,97530,97531,97532,97533,97534,97535,97536,97537,97538,103255,103256,103837,103838,103839,103840,103842,111559,114742,114743,15155,86581,86582,103187);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(118187,0,0,0,4097,0,0,0,0,0,NULL),
(118188,0,0,0,4097,0,0,0,0,0,NULL),
(118192,0,0,5,4097,0,0,0,0,0,NULL),
(118193,0,0,5,4097,0,0,0,0,0,NULL),
(118195,0,0,0,4097,0,0,0,0,0,NULL),
(118196,0,0,5,4097,0,0,0,0,0,NULL),
(118197,0,0,5,4097,0,0,0,0,0,NULL),
(103654,1241170,0,50331648,0,0,0,0,0,0,NULL),
(103655,1241240,0,50331648,0,0,0,0,0,0,NULL),
(103656,1241220,0,50331648,0,0,0,0,0,0,NULL),
(103657,1241210,0,50331648,0,0,0,0,0,0,NULL),
(103658,1241250,0,50331648,0,0,0,0,0,0,NULL),
(103846,1241160,0,50331648,0,0,0,0,0,0,NULL),
(103848,1241190,0,50331648,0,0,0,0,0,0,NULL),
(103849,1241180,0,50331648,0,0,0,0,0,0,NULL),
(103853,1241260,0,50331648,0,0,0,0,0,0,NULL),
(103252,979870,0,0,0,0,0,0,0,0,NULL),
(103253,979830,0,0,0,0,0,0,0,0,NULL),
(103254,979820,0,0,0,0,0,0,0,0,NULL),
(95552,1041940,0,0,1,0,0,0,0,0,NULL),
(97352,1041920,0,0,1,0,0,0,0,0,NULL),
(97387,0,0,0,1,0,0,0,0,0,NULL),
(97388,1041930,0,0,1,0,0,0,0,0,NULL),
(97389,1041910,0,0,1,0,0,0,0,0,NULL),
(97390,1041100,0,0,1,0,0,0,0,0,NULL),
(97391,1041800,0,0,1,0,0,0,0,0,NULL),
(91101,1327080,0,0,1,0,0,0,0,0,NULL),
(120031,0,0,0,1,0,0,0,0,0,NULL),
(120032,0,0,0,1,0,0,0,0,0,'45987'),
(120034,0,0,0,1,0,0,0,0,0,'45987'),
(120035,0,0,0,1,0,0,0,0,0,'45987'),
(120037,0,0,0,1,0,0,0,0,0,'45987'),
(120038,0,0,0,1,0,0,0,0,0,'45987'),
(120039,0,0,0,1,0,0,0,0,0,'45987'),
(120040,0,0,0,1,0,0,0,0,0,'45987'),
(120042,0,0,0,1,0,0,0,0,0,NULL),
(120043,0,0,0,1,0,0,0,0,0,'45987'),
(120044,0,0,0,1,0,0,0,0,0,NULL),
(120045,0,0,0,1,0,0,0,0,0,'45987'),
(120047,0,0,0,1,0,0,0,0,0,'45987'),
(20499924,0,0,0,1,0,0,0,0,0,'45987'),
(20499927,0,0,0,1,0,0,0,0,0,NULL),
(103682,286910,0,0,0,0,0,0,0,0,NULL),
(103689,286930,0,0,0,0,0,0,0,0,NULL),
(97626,977190,0,0,1,0,0,0,0,0,'45797'),
(97569,0,0,5,4097,0,0,0,0,0,NULL),
(97573,979450,0,0,1,0,0,0,0,0,NULL),
(97574,571540,0,0,1,0,0,0,0,0,NULL),
(97576,571560,0,0,1,0,0,0,0,0,NULL),
(97578,0,0,0,4097,0,0,0,0,0,NULL),
(97580,571500,0,0,1,0,0,0,0,0,NULL),
(97571,0,0,5,4097,0,0,0,0,0,NULL),
(97577,0,0,0,4097,0,0,0,0,0,NULL),
(97592,0,0,0,4097,0,0,0,0,0,NULL),
(97593,0,0,0,1,0,0,0,0,0,NULL),
(97595,0,0,5,4097,0,0,0,0,0,NULL),
(96482,0,0,0,1,0,0,0,0,0,'29266'),
(96483,0,0,0,1,0,0,0,0,0,'29266'),
(96484,0,0,0,1,0,0,0,0,0,NULL),
(96486,0,0,0,1,0,0,0,0,0,'29266'),
(96487,0,0,0,1,0,0,0,0,0,'29266'),
(96490,0,0,0,1,0,0,0,0,0,NULL),
(96491,0,0,0,1,0,0,0,0,0,NULL),
(96493,0,0,0,1,0,0,0,0,0,'29266'),
(96495,0,0,0,1,0,0,0,0,0,NULL),
(96496,0,0,0,1,0,0,0,0,0,NULL),
(96497,0,0,0,1,0,0,0,0,0,NULL),
(96498,0,0,0,1,0,0,0,0,0,NULL),
(96499,0,0,0,1,0,0,0,0,0,NULL),
(97312,0,0,0,1,0,0,0,0,0,NULL),
(97313,0,0,0,1,0,0,0,0,0,NULL),
(97314,0,0,0,1,0,0,0,0,0,NULL),
(97315,0,0,0,1,0,0,0,0,0,NULL),
(97316,0,0,0,1,0,0,0,0,0,NULL),
(97796,0,0,0,1,0,0,0,0,0,NULL),
(97797,0,0,0,1,0,0,0,0,0,NULL),
(97798,0,0,0,1,0,0,0,0,0,NULL),
(97799,0,0,0,1,0,0,0,0,0,NULL),
(97800,0,0,0,1,0,0,0,0,0,NULL),
(96516,0,0,0,1,0,0,0,0,0,NULL),
(103255,1210470,0,0,0,0,0,0,0,0,NULL),
(103256,1210420,0,0,0,0,0,0,0,0,NULL),
(103837,1210430,0,0,0,0,0,0,0,0,NULL),
(103838,1210450,0,0,0,0,0,0,0,0,NULL),
(103839,1210440,0,0,0,0,0,0,0,0,NULL),
(103840,1210410,0,0,0,0,0,0,0,0,NULL),
(103842,1210460,0,0,0,0,0,0,0,0,NULL);

SELECT COUNT(*) AS `moved` FROM `creature` c JOIN (
  SELECT 118187 AS g,3748.82 AS x,4717.92 AS y
  UNION ALL SELECT 118188 AS g,3774.33 AS x,4681.18 AS y
  UNION ALL SELECT 118189 AS g,3682.51 AS x,4688.85 AS y
  UNION ALL SELECT 118190 AS g,3716.63 AS x,4750.77 AS y
  UNION ALL SELECT 118191 AS g,3587.59 AS x,4755.59 AS y
  UNION ALL SELECT 118192 AS g,3644.44 AS x,4645.22 AS y
  UNION ALL SELECT 118193 AS g,3672.39 AS x,4856.66 AS y
  UNION ALL SELECT 118194 AS g,3673.61 AS x,4630.21 AS y
  UNION ALL SELECT 118195 AS g,3698.37 AS x,4621.97 AS y
  UNION ALL SELECT 118196 AS g,3760.84 AS x,4622.56 AS y
  UNION ALL SELECT 118197 AS g,3703.05 AS x,4649.7 AS y
  UNION ALL SELECT 118198 AS g,3649.7 AS x,4814.95 AS y
  UNION ALL SELECT 103654 AS g,3721.69 AS x,6769.55 AS y
  UNION ALL SELECT 103655 AS g,4038.05 AS x,7165.02 AS y
  UNION ALL SELECT 103656 AS g,3939.18 AS x,6790.81 AS y
  UNION ALL SELECT 103657 AS g,4153.97 AS x,7033.59 AS y
  UNION ALL SELECT 103658 AS g,4139.24 AS x,7034.89 AS y
  UNION ALL SELECT 103846 AS g,3757.91 AS x,6580.69 AS y
  UNION ALL SELECT 103848 AS g,3971.78 AS x,6806.6 AS y
  UNION ALL SELECT 103849 AS g,3684.25 AS x,7115.13 AS y
  UNION ALL SELECT 103853 AS g,3785.62 AS x,7350.96 AS y
  UNION ALL SELECT 97445 AS g,4284.06 AS x,6283.03 AS y
  UNION ALL SELECT 97463 AS g,4059.27 AS x,6266.11 AS y
  UNION ALL SELECT 97466 AS g,4063.81 AS x,6264.57 AS y
  UNION ALL SELECT 97467 AS g,3928.94 AS x,6406.57 AS y
  UNION ALL SELECT 97471 AS g,3944.13 AS x,6368.61 AS y
  UNION ALL SELECT 97476 AS g,4018.39 AS x,6276.51 AS y
  UNION ALL SELECT 97478 AS g,4022.49 AS x,6326.39 AS y
  UNION ALL SELECT 97479 AS g,3997.04 AS x,6348.2 AS y
  UNION ALL SELECT 97491 AS g,4188.7 AS x,6304.81 AS y
  UNION ALL SELECT 97492 AS g,4169.87 AS x,6174.96 AS y
  UNION ALL SELECT 97507 AS g,4293.75 AS x,6214.58 AS y
  UNION ALL SELECT 97508 AS g,4281.6 AS x,6403.95 AS y
  UNION ALL SELECT 97509 AS g,4213.42 AS x,6248.43 AS y
  UNION ALL SELECT 97510 AS g,4241.96 AS x,6190.66 AS y
  UNION ALL SELECT 97511 AS g,4293.91 AS x,6261.33 AS y
  UNION ALL SELECT 103252 AS g,3684.19 AS x,5838.03 AS y
  UNION ALL SELECT 103253 AS g,3700.3 AS x,6164.64 AS y
  UNION ALL SELECT 103254 AS g,3688.44 AS x,6162.17 AS y
  UNION ALL SELECT 91007 AS g,4554.44 AS x,6143.83 AS y
  UNION ALL SELECT 91014 AS g,4647.69 AS x,5949.15 AS y
  UNION ALL SELECT 91015 AS g,4615.69 AS x,5992.75 AS y
  UNION ALL SELECT 91017 AS g,4594.76 AS x,6025.87 AS y
  UNION ALL SELECT 118399 AS g,4580.38 AS x,5951.37 AS y
  UNION ALL SELECT 118401 AS g,4585.86 AS x,6143.73 AS y
  UNION ALL SELECT 118402 AS g,4532.6 AS x,6132.28 AS y
  UNION ALL SELECT 118403 AS g,4519.04 AS x,6094.4 AS y
  UNION ALL SELECT 118404 AS g,4496.11 AS x,6109.2 AS y
  UNION ALL SELECT 118405 AS g,4542.43 AS x,5985.95 AS y
  UNION ALL SELECT 118407 AS g,4484.06 AS x,5988.08 AS y
  UNION ALL SELECT 118409 AS g,4547.11 AS x,6057.48 AS y
  UNION ALL SELECT 118411 AS g,4483.39 AS x,5916.8 AS y
  UNION ALL SELECT 118412 AS g,4587.19 AS x,6076.33 AS y
  UNION ALL SELECT 97361 AS g,4557.85 AS x,5156.33 AS y
  UNION ALL SELECT 97363 AS g,4430.92 AS x,5262.94 AS y
  UNION ALL SELECT 97367 AS g,4396.86 AS x,5404.9 AS y
  UNION ALL SELECT 97368 AS g,4393.54 AS x,5393.9 AS y
  UNION ALL SELECT 97370 AS g,4485.26 AS x,5304.62 AS y
  UNION ALL SELECT 97372 AS g,4424.15 AS x,5415.71 AS y
  UNION ALL SELECT 97373 AS g,4472.9 AS x,5144.14 AS y
  UNION ALL SELECT 97379 AS g,4303.23 AS x,5353.26 AS y
  UNION ALL SELECT 97393 AS g,4342.38 AS x,5382.15 AS y
  UNION ALL SELECT 97395 AS g,4423.98 AS x,5263.4 AS y
  UNION ALL SELECT 97396 AS g,4444.8 AS x,5201.74 AS y
  UNION ALL SELECT 97398 AS g,4481.76 AS x,5153.57 AS y
  UNION ALL SELECT 97400 AS g,4280.64 AS x,5309.9 AS y
  UNION ALL SELECT 97402 AS g,4332.9 AS x,5442.4 AS y
  UNION ALL SELECT 97403 AS g,4355.13 AS x,5454.87 AS y
  UNION ALL SELECT 95552 AS g,4484.13 AS x,5001.91 AS y
  UNION ALL SELECT 97352 AS g,4504.26 AS x,5358.9 AS y
  UNION ALL SELECT 97387 AS g,4387.23 AS x,5450.66 AS y
  UNION ALL SELECT 97388 AS g,4481.99 AS x,5267.53 AS y
  UNION ALL SELECT 97389 AS g,4403.19 AS x,5156.29 AS y
  UNION ALL SELECT 97390 AS g,4418.95 AS x,5423.01 AS y
  UNION ALL SELECT 97391 AS g,4483.82 AS x,5028.79 AS y
  UNION ALL SELECT 91097 AS g,2556.86 AS x,5562.01 AS y
  UNION ALL SELECT 91099 AS g,2889.19 AS x,5599.2 AS y
  UNION ALL SELECT 91100 AS g,2970.14 AS x,5459.77 AS y
  UNION ALL SELECT 91101 AS g,2822.26 AS x,5519.37 AS y
  UNION ALL SELECT 96426 AS g,2544.93 AS x,5592.54 AS y
  UNION ALL SELECT 96427 AS g,2644.84 AS x,5583.68 AS y
  UNION ALL SELECT 96428 AS g,2713.32 AS x,5552.45 AS y
  UNION ALL SELECT 96429 AS g,2820.59 AS x,5519.41 AS y
  UNION ALL SELECT 96430 AS g,2868.92 AS x,5538.84 AS y
  UNION ALL SELECT 96433 AS g,2512.03 AS x,5626.31 AS y
  UNION ALL SELECT 96434 AS g,2485.83 AS x,5608.29 AS y
  UNION ALL SELECT 96435 AS g,2442.68 AS x,5608.7 AS y
  UNION ALL SELECT 96437 AS g,2887.43 AS x,5522.5 AS y
  UNION ALL SELECT 96438 AS g,2916.08 AS x,5634.06 AS y
  UNION ALL SELECT 97286 AS g,2677.08 AS x,5881.11 AS y
  UNION ALL SELECT 97287 AS g,2695.16 AS x,5847.68 AS y
  UNION ALL SELECT 97288 AS g,2670.72 AS x,5856.63 AS y
  UNION ALL SELECT 97289 AS g,2491.24 AS x,5554.17 AS y
  UNION ALL SELECT 97290 AS g,2677.42 AS x,5825.77 AS y
  UNION ALL SELECT 97291 AS g,2747.09 AS x,5492.3 AS y
  UNION ALL SELECT 97292 AS g,2994.06 AS x,5649.14 AS y
  UNION ALL SELECT 97293 AS g,2782.27 AS x,5597.72 AS y
  UNION ALL SELECT 97295 AS g,2948.98 AS x,5563.09 AS y
  UNION ALL SELECT 97296 AS g,2816.07 AS x,5620.52 AS y
  UNION ALL SELECT 120031 AS g,2586.58 AS x,5552.83 AS y
  UNION ALL SELECT 120032 AS g,2684.04 AS x,5552.13 AS y
  UNION ALL SELECT 120034 AS g,2819.76 AS x,5548.96 AS y
  UNION ALL SELECT 120035 AS g,2820.48 AS x,5581.73 AS y
  UNION ALL SELECT 120037 AS g,2841.22 AS x,5496.42 AS y
  UNION ALL SELECT 120038 AS g,3007.4 AS x,5614.75 AS y
  UNION ALL SELECT 120039 AS g,2751.39 AS x,5463.34 AS y
  UNION ALL SELECT 120040 AS g,2720.11 AS x,5448.6 AS y
  UNION ALL SELECT 120042 AS g,2523.31 AS x,5620.74 AS y
  UNION ALL SELECT 120043 AS g,2611.8 AS x,5559.32 AS y
  UNION ALL SELECT 120044 AS g,2543.69 AS x,5625.33 AS y
  UNION ALL SELECT 120045 AS g,2880.82 AS x,5637.64 AS y
  UNION ALL SELECT 120047 AS g,2960.03 AS x,5546.33 AS y
  UNION ALL SELECT 20499924 AS g,2995.77 AS x,5561.42 AS y
  UNION ALL SELECT 20499927 AS g,2688.23 AS x,5479.66 AS y
  UNION ALL SELECT 120048 AS g,2747.93 AS x,5599.25 AS y
  UNION ALL SELECT 120049 AS g,2746.99 AS x,5617.97 AS y
  UNION ALL SELECT 120050 AS g,2731.67 AS x,5615.71 AS y
  UNION ALL SELECT 120051 AS g,2505.96 AS x,5653.62 AS y
  UNION ALL SELECT 120052 AS g,2779.26 AS x,5547.21 AS y
  UNION ALL SELECT 120053 AS g,2736.22 AS x,5592.95 AS y
  UNION ALL SELECT 96407 AS g,2950.41 AS x,5456.1 AS y
  UNION ALL SELECT 96408 AS g,2880.52 AS x,5487.02 AS y
  UNION ALL SELECT 96409 AS g,2859.22 AS x,5595.66 AS y
  UNION ALL SELECT 96410 AS g,2810.46 AS x,5643.29 AS y
  UNION ALL SELECT 96412 AS g,2618.94 AS x,5628.6 AS y
  UNION ALL SELECT 96413 AS g,2483.27 AS x,5574.52 AS y
  UNION ALL SELECT 96415 AS g,2647.58 AS x,5580.74 AS y
  UNION ALL SELECT 96416 AS g,2910.42 AS x,5606.31 AS y
  UNION ALL SELECT 96417 AS g,2586.58 AS x,5648.33 AS y
  UNION ALL SELECT 96418 AS g,2547.09 AS x,5874.45 AS y
  UNION ALL SELECT 96419 AS g,2487.56 AS x,5514.83 AS y
  UNION ALL SELECT 96421 AS g,2547.97 AS x,5873.49 AS y
  UNION ALL SELECT 96422 AS g,2445.45 AS x,5567.87 AS y
  UNION ALL SELECT 96423 AS g,2514.69 AS x,5508.71 AS y
  UNION ALL SELECT 96424 AS g,2882.75 AS x,5675.11 AS y
  UNION ALL SELECT 96425 AS g,2430.82 AS x,5651.55 AS y
  UNION ALL SELECT 118295 AS g,2956.55 AS x,6767.88 AS y
  UNION ALL SELECT 118296 AS g,2980.35 AS x,6706.45 AS y
  UNION ALL SELECT 118297 AS g,2933.21 AS x,6768.46 AS y
  UNION ALL SELECT 118299 AS g,2971.69 AS x,6865.27 AS y
  UNION ALL SELECT 118300 AS g,3009.42 AS x,6807.95 AS y
  UNION ALL SELECT 118301 AS g,3085.97 AS x,6735.3 AS y
  UNION ALL SELECT 118302 AS g,2395.37 AS x,6899.99 AS y
  UNION ALL SELECT 118303 AS g,2366.83 AS x,6772.9 AS y
  UNION ALL SELECT 118304 AS g,2356.44 AS x,6703.22 AS y
  UNION ALL SELECT 118305 AS g,2355.15 AS x,6738.72 AS y
  UNION ALL SELECT 118306 AS g,2434.25 AS x,6791.35 AS y
  UNION ALL SELECT 118308 AS g,2563.84 AS x,6883.57 AS y
  UNION ALL SELECT 95671 AS g,2019.21 AS x,6038.16 AS y
  UNION ALL SELECT 95680 AS g,2013.6 AS x,6088.66 AS y
  UNION ALL SELECT 95688 AS g,2063.41 AS x,6106.79 AS y
  UNION ALL SELECT 95689 AS g,2074.89 AS x,5870.81 AS y
  UNION ALL SELECT 95690 AS g,2088.01 AS x,5810.79 AS y
  UNION ALL SELECT 95691 AS g,2054.46 AS x,5748.39 AS y
  UNION ALL SELECT 95739 AS g,2017.05 AS x,6145.45 AS y
  UNION ALL SELECT 95743 AS g,3271.99 AS x,5908.85 AS y
  UNION ALL SELECT 95748 AS g,3232.06 AS x,6037.4 AS y
  UNION ALL SELECT 95751 AS g,3283.54 AS x,6040.26 AS y
  UNION ALL SELECT 95692 AS g,2052.88 AS x,5790.71 AS y
  UNION ALL SELECT 95741 AS g,2110.3 AS x,5739.95 AS y
  UNION ALL SELECT 95745 AS g,2058.24 AS x,5882.51 AS y
  UNION ALL SELECT 95750 AS g,3286.03 AS x,6040.2 AS y
  UNION ALL SELECT 95756 AS g,3303.78 AS x,5920.33 AS y
  UNION ALL SELECT 95993 AS g,2519.57 AS x,6293.15 AS y
  UNION ALL SELECT 103680 AS g,1397.61 AS x,5994.96 AS y
  UNION ALL SELECT 103681 AS g,1316.66 AS x,5970.99 AS y
  UNION ALL SELECT 103682 AS g,1305.91 AS x,5545.42 AS y
  UNION ALL SELECT 103683 AS g,1368.64 AS x,5597.19 AS y
  UNION ALL SELECT 103689 AS g,1360.28 AS x,5656.09 AS y
  UNION ALL SELECT 97617 AS g,4254.72 AS x,4229.21 AS y
  UNION ALL SELECT 97618 AS g,3909.28 AS x,4187.81 AS y
  UNION ALL SELECT 97619 AS g,3981.3 AS x,4186.23 AS y
  UNION ALL SELECT 97620 AS g,3956.78 AS x,4133.05 AS y
  UNION ALL SELECT 97621 AS g,4086.01 AS x,4225.22 AS y
  UNION ALL SELECT 97622 AS g,3912.27 AS x,4095.72 AS y
  UNION ALL SELECT 97624 AS g,3988.59 AS x,4082.36 AS y
  UNION ALL SELECT 97625 AS g,3896.95 AS x,3989.39 AS y
  UNION ALL SELECT 97626 AS g,3952.9 AS x,3970.77 AS y
  UNION ALL SELECT 97627 AS g,3903.5 AS x,4084.43 AS y
  UNION ALL SELECT 97628 AS g,4200.89 AS x,4209.7 AS y
  UNION ALL SELECT 99486 AS g,3873.27 AS x,4094.66 AS y
  UNION ALL SELECT 99488 AS g,3877.43 AS x,4186.51 AS y
  UNION ALL SELECT 97569 AS g,3476.69 AS x,4625.43 AS y
  UNION ALL SELECT 97573 AS g,3638.91 AS x,4590.85 AS y
  UNION ALL SELECT 97574 AS g,3668.7 AS x,4852.46 AS y
  UNION ALL SELECT 97575 AS g,3601.86 AS x,4804.11 AS y
  UNION ALL SELECT 97576 AS g,3653.62 AS x,4706.43 AS y
  UNION ALL SELECT 97578 AS g,3726.14 AS x,4638.59 AS y
  UNION ALL SELECT 97580 AS g,3540.32 AS x,4553.92 AS y
  UNION ALL SELECT 97571 AS g,3796.53 AS x,4664.67 AS y
  UNION ALL SELECT 97577 AS g,3612.27 AS x,4743.57 AS y
  UNION ALL SELECT 97591 AS g,3658.64 AS x,4718.36 AS y
  UNION ALL SELECT 97592 AS g,3514.68 AS x,4532.1 AS y
  UNION ALL SELECT 97593 AS g,3639.99 AS x,4587.53 AS y
  UNION ALL SELECT 97594 AS g,3589.46 AS x,4670.9 AS y
  UNION ALL SELECT 97595 AS g,3736.52 AS x,4655.63 AS y
  UNION ALL SELECT 96482 AS g,2719.05 AS x,5266.04 AS y
  UNION ALL SELECT 96483 AS g,2737.31 AS x,5260.85 AS y
  UNION ALL SELECT 96484 AS g,2941.12 AS x,5246.79 AS y
  UNION ALL SELECT 96486 AS g,2729.31 AS x,5282.22 AS y
  UNION ALL SELECT 96487 AS g,2715.93 AS x,5279.79 AS y
  UNION ALL SELECT 96490 AS g,2808.65 AS x,5416.67 AS y
  UNION ALL SELECT 96491 AS g,2923.65 AS x,5264.53 AS y
  UNION ALL SELECT 96493 AS g,2736.8 AS x,5276.03 AS y
  UNION ALL SELECT 96495 AS g,2961.88 AS x,5317.06 AS y
  UNION ALL SELECT 96496 AS g,3019.25 AS x,5371.27 AS y
  UNION ALL SELECT 96497 AS g,3053.15 AS x,5358.45 AS y
  UNION ALL SELECT 96498 AS g,3066.06 AS x,5184.97 AS y
  UNION ALL SELECT 96499 AS g,3012.03 AS x,5206.28 AS y
  UNION ALL SELECT 97312 AS g,3062.69 AS x,5290.82 AS y
  UNION ALL SELECT 97313 AS g,3115.05 AS x,5151.9 AS y
  UNION ALL SELECT 97314 AS g,3049.09 AS x,5146.68 AS y
  UNION ALL SELECT 97315 AS g,3085.04 AS x,5168.71 AS y
  UNION ALL SELECT 97316 AS g,3081.86 AS x,5115.2 AS y
  UNION ALL SELECT 97796 AS g,3050.52 AS x,5250.13 AS y
  UNION ALL SELECT 97797 AS g,3139.9 AS x,5239.93 AS y
  UNION ALL SELECT 97798 AS g,3160.51 AS x,5356.86 AS y
  UNION ALL SELECT 97799 AS g,3122.1 AS x,5331.68 AS y
  UNION ALL SELECT 97800 AS g,3073.19 AS x,5323.69 AS y
  UNION ALL SELECT 97683 AS g,3153.09 AS x,4425.46 AS y
  UNION ALL SELECT 97689 AS g,3308.2 AS x,4660.93 AS y
  UNION ALL SELECT 97697 AS g,3240.35 AS x,4403.38 AS y
  UNION ALL SELECT 97702 AS g,3134.68 AS x,4392.95 AS y
  UNION ALL SELECT 97722 AS g,3193.16 AS x,4450.5 AS y
  UNION ALL SELECT 97730 AS g,3344.59 AS x,4656.29 AS y
  UNION ALL SELECT 118324 AS g,3741.93 AS x,4131.78 AS y
  UNION ALL SELECT 118325 AS g,3759.44 AS x,4106.19 AS y
  UNION ALL SELECT 118326 AS g,3783.2 AS x,4098.9 AS y
  UNION ALL SELECT 118327 AS g,3833.2 AS x,4049.84 AS y
  UNION ALL SELECT 118328 AS g,3800.96 AS x,4008.38 AS y
  UNION ALL SELECT 118329 AS g,3754.36 AS x,3912.72 AS y
  UNION ALL SELECT 118330 AS g,3698.28 AS x,4028.69 AS y
  UNION ALL SELECT 118331 AS g,3246.97 AS x,3982.03 AS y
  UNION ALL SELECT 118332 AS g,3826.35 AS x,4020.9 AS y
  UNION ALL SELECT 118333 AS g,3691.53 AS x,4010.49 AS y
  UNION ALL SELECT 118335 AS g,3708.09 AS x,3921.93 AS y
  UNION ALL SELECT 118336 AS g,3523.82 AS x,3893.29 AS y
  UNION ALL SELECT 118337 AS g,3518.01 AS x,3980.56 AS y
  UNION ALL SELECT 118339 AS g,3485.33 AS x,3923.15 AS y
  UNION ALL SELECT 118340 AS g,3690.14 AS x,4114.28 AS y
  UNION ALL SELECT 118369 AS g,3911.38 AS x,6748.12 AS y
  UNION ALL SELECT 118370 AS g,3982.27 AS x,6751.65 AS y
  UNION ALL SELECT 118371 AS g,4128.49 AS x,6852.71 AS y
  UNION ALL SELECT 118372 AS g,4050.77 AS x,6916.48 AS y
  UNION ALL SELECT 118373 AS g,4077.92 AS x,7058.65 AS y
  UNION ALL SELECT 118374 AS g,4157.7 AS x,7114.29 AS y
  UNION ALL SELECT 118375 AS g,4082.31 AS x,7179.78 AS y
  UNION ALL SELECT 118376 AS g,3884.26 AS x,7187.17 AS y
  UNION ALL SELECT 118377 AS g,3854.03 AS x,7279.29 AS y
  UNION ALL SELECT 118378 AS g,3786.59 AS x,7345.53 AS y
  UNION ALL SELECT 118379 AS g,3726.07 AS x,7141.6 AS y
  UNION ALL SELECT 118380 AS g,4016.2 AS x,6675.25 AS y
  UNION ALL SELECT 118381 AS g,3982.16 AS x,6816.33 AS y
  UNION ALL SELECT 118382 AS g,3643.8 AS x,6857.33 AS y
  UNION ALL SELECT 118383 AS g,3711.85 AS x,6760.1 AS y
  UNION ALL SELECT 103806 AS g,4008.38 AS x,6776.67 AS y
  UNION ALL SELECT 103807 AS g,3492.84 AS x,7109.36 AS y
  UNION ALL SELECT 103857 AS g,4114.5 AS x,6919.72 AS y
  UNION ALL SELECT 103869 AS g,4056.56 AS x,6855.35 AS y
  UNION ALL SELECT 103870 AS g,3949.39 AS x,6782.82 AS y
  UNION ALL SELECT 103881 AS g,3583.83 AS x,6845.97 AS y
  UNION ALL SELECT 103883 AS g,4082.2 AS x,6888.15 AS y
  UNION ALL SELECT 96502 AS g,3832.01 AS x,5364.4 AS y
  UNION ALL SELECT 96508 AS g,3515.55 AS x,5206.24 AS y
  UNION ALL SELECT 96510 AS g,3770.17 AS x,5279.19 AS y
  UNION ALL SELECT 96516 AS g,3022.62 AS x,5441.75 AS y
  UNION ALL SELECT 96558 AS g,3685.7 AS x,5381.44 AS y
  UNION ALL SELECT 86651 AS g,3848.2 AS x,5047.92 AS y
  UNION ALL SELECT 96170 AS g,3943.7 AS x,5099 AS y
  UNION ALL SELECT 96171 AS g,3990.26 AS x,5137.1 AS y
  UNION ALL SELECT 96172 AS g,3949.54 AS x,5247.29 AS y
  UNION ALL SELECT 96173 AS g,3821.45 AS x,5116.07 AS y
  UNION ALL SELECT 96194 AS g,3886.09 AS x,5193.58 AS y
  UNION ALL SELECT 96215 AS g,3943.02 AS x,5096.89 AS y
  UNION ALL SELECT 96216 AS g,3864.21 AS x,5081.08 AS y
  UNION ALL SELECT 96217 AS g,3649.7 AS x,4960.54 AS y
  UNION ALL SELECT 96218 AS g,3611.27 AS x,5002.64 AS y
  UNION ALL SELECT 96251 AS g,3991.61 AS x,5132.13 AS y
  UNION ALL SELECT 96252 AS g,3952.71 AS x,5145.97 AS y
  UNION ALL SELECT 96167 AS g,3848.67 AS x,5116.86 AS y
  UNION ALL SELECT 96168 AS g,3786.21 AS x,5112.57 AS y
  UNION ALL SELECT 96169 AS g,3839.69 AS x,5019.47 AS y
  UNION ALL SELECT 96211 AS g,3610.94 AS x,4979.85 AS y
  UNION ALL SELECT 96212 AS g,3674.16 AS x,4990.56 AS y
  UNION ALL SELECT 96165 AS g,3773.99 AS x,5034.26 AS y
  UNION ALL SELECT 96166 AS g,3890.81 AS x,5275.84 AS y
  UNION ALL SELECT 96200 AS g,3746.4 AS x,5065.33 AS y
  UNION ALL SELECT 96174 AS g,3797.52 AS x,5031.39 AS y
  UNION ALL SELECT 96175 AS g,3796.74 AS x,5034.06 AS y
  UNION ALL SELECT 96176 AS g,3816.56 AS x,5115.27 AS y
  UNION ALL SELECT 96177 AS g,3802.34 AS x,5034.85 AS y
  UNION ALL SELECT 96178 AS g,3887.53 AS x,5190.3 AS y
  UNION ALL SELECT 96179 AS g,3884.91 AS x,5192.37 AS y
  UNION ALL SELECT 96180 AS g,3881.93 AS x,5194.53 AS y
  UNION ALL SELECT 96181 AS g,3943.2 AS x,5099.7 AS y
  UNION ALL SELECT 96182 AS g,3950.78 AS x,5243.84 AS y
  UNION ALL SELECT 96183 AS g,3951.54 AS x,5249.29 AS y
  UNION ALL SELECT 96184 AS g,3950.54 AS x,5248.29 AS y
  UNION ALL SELECT 96185 AS g,3949.55 AS x,5245.24 AS y
  UNION ALL SELECT 96186 AS g,3943.85 AS x,5096.15 AS y
  UNION ALL SELECT 96187 AS g,3949.19 AS x,5147.24 AS y
  UNION ALL SELECT 96188 AS g,3953.81 AS x,5148.39 AS y
  UNION ALL SELECT 96189 AS g,3952.98 AS x,5145.36 AS y
  UNION ALL SELECT 96190 AS g,3819.92 AS x,5115.04 AS y
  UNION ALL SELECT 96191 AS g,3823.47 AS x,5114.48 AS y
  UNION ALL SELECT 96192 AS g,3865.87 AS x,5085.59 AS y
  UNION ALL SELECT 96193 AS g,3818.58 AS x,5119.76 AS y
  UNION ALL SELECT 96219 AS g,3611.36 AS x,5004.71 AS y
  UNION ALL SELECT 96220 AS g,3604.72 AS x,5001.84 AS y
  UNION ALL SELECT 96221 AS g,3606.28 AS x,5000.22 AS y
  UNION ALL SELECT 96222 AS g,3602.63 AS x,4994.33 AS y
  UNION ALL SELECT 96223 AS g,3661.55 AS x,4966.44 AS y
  UNION ALL SELECT 96224 AS g,3658.18 AS x,4966.17 AS y
  UNION ALL SELECT 96225 AS g,3654.27 AS x,4968.56 AS y
  UNION ALL SELECT 96226 AS g,3653.33 AS x,4963.54 AS y
  UNION ALL SELECT 96227 AS g,3849.73 AS x,5055.68 AS y
  UNION ALL SELECT 96228 AS g,3853.73 AS x,5056.21 AS y
  UNION ALL SELECT 96229 AS g,3854.2 AS x,5057.17 AS y
  UNION ALL SELECT 96230 AS g,3855.52 AS x,5055.77 AS y
  UNION ALL SELECT 96231 AS g,3864.53 AS x,5081.62 AS y
  UNION ALL SELECT 96232 AS g,3937.95 AS x,5100.09 AS y
  UNION ALL SELECT 96233 AS g,3941.06 AS x,5097.72 AS y
  UNION ALL SELECT 96234 AS g,3866.62 AS x,5084.66 AS y
  UNION ALL SELECT 96243 AS g,3956.47 AS x,5141.98 AS y
  UNION ALL SELECT 96244 AS g,3989.56 AS x,5137.18 AS y
  UNION ALL SELECT 96245 AS g,3986.08 AS x,5133.88 AS y
  UNION ALL SELECT 96246 AS g,3954.76 AS x,5147.98 AS y
  UNION ALL SELECT 96247 AS g,3990.32 AS x,5134.46 AS y
  UNION ALL SELECT 96248 AS g,3987.61 AS x,5134.29 AS y
  UNION ALL SELECT 96249 AS g,3944.82 AS x,5100.7 AS y
  UNION ALL SELECT 96250 AS g,3991.68 AS x,5135.88 AS y
  UNION ALL SELECT 47656 AS g,3418.47 AS x,5076.99 AS y
  UNION ALL SELECT 47665 AS g,3591.06 AS x,5034.88 AS y
  UNION ALL SELECT 47702 AS g,3499.22 AS x,5079.69 AS y
  UNION ALL SELECT 117060 AS g,3525.88 AS x,5124.33 AS y
  UNION ALL SELECT 117061 AS g,3394.59 AS x,5143.99 AS y
  UNION ALL SELECT 117062 AS g,3493.85 AS x,5153.4 AS y
  UNION ALL SELECT 117063 AS g,3609.9 AS x,5059.68 AS y
  UNION ALL SELECT 117065 AS g,3669.97 AS x,5060.01 AS y
  UNION ALL SELECT 97530 AS g,4187.16 AS x,4639.78 AS y
  UNION ALL SELECT 97531 AS g,4256.28 AS x,4588.71 AS y
  UNION ALL SELECT 97532 AS g,4182.8 AS x,4647.51 AS y
  UNION ALL SELECT 97533 AS g,4110.37 AS x,4648.76 AS y
  UNION ALL SELECT 97534 AS g,4143.14 AS x,4550.1 AS y
  UNION ALL SELECT 97535 AS g,4142.42 AS x,4683.54 AS y
  UNION ALL SELECT 97536 AS g,4145.19 AS x,4546.82 AS y
  UNION ALL SELECT 97537 AS g,4095.05 AS x,4683.75 AS y
  UNION ALL SELECT 97538 AS g,4087.72 AS x,4610.66 AS y
  UNION ALL SELECT 103255 AS g,4176.25 AS x,7028.53 AS y
  UNION ALL SELECT 103256 AS g,3737.75 AS x,7349.19 AS y
  UNION ALL SELECT 103837 AS g,4203.81 AS x,7207.78 AS y
  UNION ALL SELECT 103838 AS g,3664.18 AS x,7341.13 AS y
  UNION ALL SELECT 103839 AS g,4107.46 AS x,6864.08 AS y
  UNION ALL SELECT 103840 AS g,4038.05 AS x,7165.02 AS y
  UNION ALL SELECT 103842 AS g,3853.83 AS x,7322.09 AS y
  UNION ALL SELECT 111559 AS g,3392.06 AS x,3630.6 AS y
  UNION ALL SELECT 114742 AS g,3389.83 AS x,3650.14 AS y
  UNION ALL SELECT 114743 AS g,3369.02 AS x,3644.44 AS y
  UNION ALL SELECT 15155 AS g,4033.07 AS x,4524.1 AS y
  UNION ALL SELECT 86581 AS g,3698.67 AS x,4904.56 AS y
  UNION ALL SELECT 86582 AS g,3452.67 AS x,4685.5 AS y
  UNION ALL SELECT 103187 AS g,4079.2 AS x,5089.02 AS y
) t ON c.`guid`=t.g AND ABS(c.`position_x`-t.x)<0.01 AND ABS(c.`position_y`-t.y)<0.01;
SELECT COUNT(*) AS `on_paths` FROM `creature_addon` a JOIN `waypoint_data` w ON w.`id`=a.`path_id` AND w.`point`=1 WHERE a.`guid` IN (118187,118188,118189,118190,118191,118192,118193,118194,118195,118196,118197,118198,103654,103655,103656,103657,103658,103846,103848,103849,103853,97445,97463,97466,97467,97471,97476,97478,97479,97491,97492,97507,97508,97509,97510,97511,103252,103253,103254,91007,91014,91015,91017,118399,118401,118402,118403,118404,118405,118407,118409,118411,118412,97361,97363,97367,97368,97370,97372,97373,97379,97393,97395,97396,97398,97400,97402,97403,95552,97352,97387,97388,97389,97390,97391,91097,91099,91100,91101,96426,96427,96428,96429,96430,96433,96434,96435,96437,96438,97286,97287,97288,97289,97290,97291,97292,97293,97295,97296,120031,120032,120034,120035,120037,120038,120039,120040,120042,120043,120044,120045,120047,20499924,20499927,120048,120049,120050,120051,120052,120053,96407,96408,96409,96410,96412,96413,96415,96416,96417,96418,96419,96421,96422,96423,96424,96425,118295,118296,118297,118299,118300,118301,118302,118303,118304,118305,118306,118308,95671,95680,95688,95689,95690,95691,95739,95743,95748,95751,95692,95741,95745,95750,95756,95993,103680,103681,103682,103683,103689,97617,97618,97619,97620,97621,97622,97624,97625,97626,97627,97628,99486,99488,97569,97573,97574,97575,97576,97578,97580,97571,97577,97591,97592,97593,97594,97595,96482,96483,96484,96486,96487,96490,96491,96493,96495,96496,96497,96498,96499,97312,97313,97314,97315,97316,97796,97797,97798,97799,97800,97683,97689,97697,97702,97722,97730,118324,118325,118326,118327,118328,118329,118330,118331,118332,118333,118335,118336,118337,118339,118340,118369,118370,118371,118372,118373,118374,118375,118376,118377,118378,118379,118380,118381,118382,118383,103806,103807,103857,103869,103870,103881,103883,96502,96508,96510,96516,96558,86651,96170,96171,96172,96173,96194,96215,96216,96217,96218,96251,96252,96167,96168,96169,96211,96212,96165,96166,96200,96174,96175,96176,96177,96178,96179,96180,96181,96182,96183,96184,96185,96186,96187,96188,96189,96190,96191,96192,96193,96219,96220,96221,96222,96223,96224,96225,96226,96227,96228,96229,96230,96231,96232,96233,96234,96243,96244,96245,96246,96247,96248,96249,96250,47656,47665,47702,117060,117061,117062,117063,117065,97530,97531,97532,97533,97534,97535,97536,97537,97538,103255,103256,103837,103838,103839,103840,103842,111559,114742,114743,15155,86581,86582,103187);
