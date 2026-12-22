-- Our Boy Wants To Be A Skyguard Ranger 11030 (Ogri'la): the Fel Crystalforge never sold an
-- Unstable Flask of the Beast. The forge is a quest-giver object behind lock 1690: the client
-- casts the opening spell (animation and sound), and the core then sent loot for an object that
-- has none, so the forge's purchase menu never opened. Fixed in core by
-- tools/bfa/questgiver-open-lock.patch. Data clean-up to match TDB 8.3.7:
-- a second, unscripted Fel Crystalforge (dump only, TDB has none) stood 4 yd from the real one
-- (guid 26322); clicking it could never sell anything.
DELETE FROM `gameobject` WHERE `guid`=183125 AND `id`=185920;
-- The forges run their C++ scripts (go_fel_crystalforge / go_bashir_crystalforge); the dump's extra
-- SmartAI rows (hand out a flask on menu 8672/8677) are not in TDB and never ran.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (185919,185921) AND `source_type`=1;
UPDATE `gameobject_template` SET `AIName`='' WHERE `entry` IN (185919,185920,185921);
