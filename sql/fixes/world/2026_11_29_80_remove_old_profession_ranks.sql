-- Remove the old profession rank spells from trainer lists (Four, 2026-11-29). Run against bfa_world.
--
-- Battle for Azeroth removed the Apprentice to Zen Master ranks: learning an expansion's skill gives its
-- whole range at once (Classic 1-300, each later expansion 1-75 or more), and the 8.3.7 client has none of
-- these 80 rank spells as a profession ability any more. Blizzard's early 8.0 trainer lists in the dump
-- (VerifiedBuild 26124/26365) still list them, so trainers offered things like "Journeyman Cook, Requires
-- Cooking (50)". This deletes those 137 rows. Archaeology and First Aid ranks are left alone.
--
-- Safe to run more than once.

-- list 10: Journeyman Fishing 7734, Artisan Fishing 18249, Grand Master Fishing 51293, Illustrious Grand Master Fishing 88869, Zen Master Fishing 110412
DELETE FROM `trainer_spell` WHERE `TrainerId` = 10 AND `SpellId` IN (7734, 18249, 51293, 88869, 110412);
-- list 27: Journeyman Blacksmith 2021, Expert Blacksmith 3539, Artisan Blacksmith 9786, Master Blacksmith 29845, Grand Master Blacksmith 51298, Illustrious Grand Master Blacksmith 76667, Zen Master Blacksmith 110398
DELETE FROM `trainer_spell` WHERE `TrainerId` = 27 AND `SpellId` IN (2021, 3539, 9786, 29845, 51298, 76667, 110398);
-- list 29: Journeyman Jewelcrafter 25246, Expert Jewelcrafter 28896, Artisan Jewelcrafter 28899, Master Jewelcrafter 28901, Grand Master Jewelcrafter 51310, Illustrious Grand Master Jewelcrafter 73319, Zen Master Jewelcrafter 110421
DELETE FROM `trainer_spell` WHERE `TrainerId` = 29 AND `SpellId` IN (25246, 28896, 28899, 28901, 51310, 73319, 110421);
-- list 37: Journeyman Blacksmith 2021
DELETE FROM `trainer_spell` WHERE `TrainerId` = 37 AND `SpellId` IN (2021);
-- list 56: Journeyman Leatherworker 2154, Expert Leatherworker 3812, Artisan Leatherworker 10663, Master Leatherworker 32550, Grand Master Leatherworker 51301, Illustrious Grand Master Leatherworker 81200, Zen Master Leatherworker 110424
DELETE FROM `trainer_spell` WHERE `TrainerId` = 56 AND `SpellId` IN (2154, 3812, 10663, 32550, 51301, 81200, 110424);
-- list 59: Apprentice Alchemist 2275
DELETE FROM `trainer_spell` WHERE `TrainerId` = 59 AND `SpellId` IN (2275);
-- list 62: Journeyman Enchanter 7415, Expert Enchanter 7416, Artisan Enchanter 13921, Master Enchanter 28030, Grand Master Enchanter 51312, Illustrious Grand Master Enchanter 74259, Zen Master Enchanter 110401
DELETE FROM `trainer_spell` WHERE `TrainerId` = 62 AND `SpellId` IN (7415, 7416, 13921, 28030, 51312, 74259, 110401);
-- list 63: Journeyman Scribe 45376, Expert Scribe 45377, Artisan Scribe 45378, Master Scribe 45379, Grand Master Scribe 45380, Illustrious Grand Master Scribe 86009, Zen Master Scribe 110418
DELETE FROM `trainer_spell` WHERE `TrainerId` = 63 AND `SpellId` IN (45376, 45377, 45378, 45379, 45380, 86009, 110418);
-- list 91: Journeyman Miner 2582, Expert Miner 3568, Artisan Miner 10249, Master Miner 29355, Grand Master Miner 50309, Illustrious Grand Master Miner 74518, Zen Master Miner 102168
DELETE FROM `trainer_spell` WHERE `TrainerId` = 91 AND `SpellId` IN (2582, 3568, 10249, 29355, 50309, 74518, 102168);
-- list 102: Apprentice Engineer 4039
DELETE FROM `trainer_spell` WHERE `TrainerId` = 102 AND `SpellId` IN (4039);
-- list 105: Journeyman Alchemist 2280
DELETE FROM `trainer_spell` WHERE `TrainerId` = 105 AND `SpellId` IN (2280);
-- list 125: Journeyman Enchanter 7415
DELETE FROM `trainer_spell` WHERE `TrainerId` = 125 AND `SpellId` IN (7415);
-- list 136: Journeyman Cook 3412, Artisan Cook 18261, Grand Master Cook 51295, Illustrious Grand Master Cook 88054, Zen Master Cook 104382
DELETE FROM `trainer_spell` WHERE `TrainerId` = 136 AND `SpellId` IN (3412, 18261, 51295, 88054, 104382);
-- list 157: Journeyman Tailor 3912
DELETE FROM `trainer_spell` WHERE `TrainerId` = 157 AND `SpellId` IN (3912);
-- list 163: Journeyman Tailor 3912, Expert Tailor 3913, Artisan Tailor 12181, Master Tailor 26791, Grand Master Tailor 51308, Illustrious Grand Master Tailor 75157, Zen Master Tailor 110427
DELETE FROM `trainer_spell` WHERE `TrainerId` = 163 AND `SpellId` IN (3912, 3913, 12181, 26791, 51308, 75157, 110427);
-- list 196: Journeyman Skinner 8619, Expert Skinner 8620, Artisan Skinner 10769, Master Skinner 32679, Grand Master Skinner 50307, Illustrious Grand Master Skinner 74523, Zen Master Skinner 102220
DELETE FROM `trainer_spell` WHERE `TrainerId` = 196 AND `SpellId` IN (8619, 8620, 10769, 32679, 50307, 74523, 102220);
-- list 387: Apprentice Scribe 45375
DELETE FROM `trainer_spell` WHERE `TrainerId` = 387 AND `SpellId` IN (45375);
-- list 388: Apprentice Herbalist 2372
DELETE FROM `trainer_spell` WHERE `TrainerId` = 388 AND `SpellId` IN (2372);
-- list 390: Apprentice Skinner 8615
DELETE FROM `trainer_spell` WHERE `TrainerId` = 390 AND `SpellId` IN (8615);
-- list 407: Journeyman Engineer 4040, Expert Engineer 4041, Artisan Engineer 12657, Master Engineer 30351, Grand Master Engineer 51305, Illustrious Grand Master Engineer 82775, Zen Master Engineer 110404
DELETE FROM `trainer_spell` WHERE `TrainerId` = 407 AND `SpellId` IN (4040, 4041, 12657, 30351, 51305, 82775, 110404);
-- list 424: Journeyman Herbalist 2373
DELETE FROM `trainer_spell` WHERE `TrainerId` = 424 AND `SpellId` IN (2373);
-- list 426: Journeyman Skinner 8619
DELETE FROM `trainer_spell` WHERE `TrainerId` = 426 AND `SpellId` IN (8619);
-- list 582: Journeyman Cook 3412, Artisan Cook 18261, Grand Master Cook 51295, Illustrious Grand Master Cook 88054
DELETE FROM `trainer_spell` WHERE `TrainerId` = 582 AND `SpellId` IN (3412, 18261, 51295, 88054);
-- list 608: Journeyman Jewelcrafter 25246, Expert Jewelcrafter 28896, Artisan Jewelcrafter 28899, Master Jewelcrafter 28901, Grand Master Jewelcrafter 51310, Illustrious Grand Master Jewelcrafter 73319, Zen Master Jewelcrafter 110421
DELETE FROM `trainer_spell` WHERE `TrainerId` = 608 AND `SpellId` IN (25246, 28896, 28899, 28901, 51310, 73319, 110421);
-- list 695: Journeyman Blacksmith 2021, Expert Blacksmith 3539, Artisan Blacksmith 9786, Master Blacksmith 29845, Grand Master Blacksmith 51298, Illustrious Grand Master Blacksmith 76667, Zen Master Blacksmith 110398
DELETE FROM `trainer_spell` WHERE `TrainerId` = 695 AND `SpellId` IN (2021, 3539, 9786, 29845, 51298, 76667, 110398);
-- list 774: Journeyman Tailor 3912, Expert Tailor 3913, Artisan Tailor 12181, Master Tailor 26791, Grand Master Tailor 51308, Illustrious Grand Master Tailor 75157, Zen Master Tailor 110427
DELETE FROM `trainer_spell` WHERE `TrainerId` = 774 AND `SpellId` IN (3912, 3913, 12181, 26791, 51308, 75157, 110427);
-- list 786: Journeyman Scribe 45376, Expert Scribe 45377, Artisan Scribe 45378, Master Scribe 45379, Grand Master Scribe 45380, Illustrious Grand Master Scribe 86009, Zen Master Scribe 110418
DELETE FROM `trainer_spell` WHERE `TrainerId` = 786 AND `SpellId` IN (45376, 45377, 45378, 45379, 45380, 86009, 110418);
-- list 789: Journeyman Scribe 45376, Expert Scribe 45377, Artisan Scribe 45378, Master Scribe 45379, Grand Master Scribe 45380, Illustrious Grand Master Scribe 86009, Zen Master Scribe 110418
DELETE FROM `trainer_spell` WHERE `TrainerId` = 789 AND `SpellId` IN (45376, 45377, 45378, 45379, 45380, 86009, 110418);
-- list 790: Journeyman Scribe 45376, Expert Scribe 45377, Artisan Scribe 45378, Master Scribe 45379, Grand Master Scribe 45380, Illustrious Grand Master Scribe 86009, Zen Master Scribe 110418
DELETE FROM `trainer_spell` WHERE `TrainerId` = 790 AND `SpellId` IN (45376, 45377, 45378, 45379, 45380, 86009, 110418);
-- list 791: Journeyman Scribe 45376, Expert Scribe 45377, Artisan Scribe 45378, Master Scribe 45379, Grand Master Scribe 45380, Illustrious Grand Master Scribe 86009, Zen Master Scribe 110418
DELETE FROM `trainer_spell` WHERE `TrainerId` = 791 AND `SpellId` IN (45376, 45377, 45378, 45379, 45380, 86009, 110418);
