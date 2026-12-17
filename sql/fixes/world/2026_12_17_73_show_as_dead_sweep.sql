-- "Show as dead" sweep (Four, 2026-12-17, after Aged Clefthoof 2026_12_17_71/72 was confirmed).
-- The dump gives 140 more creature templates unit_flags3 0x2000 UNIT_FLAG3_FAKE_DEAD (client shows "Dead",
-- 0 health, the unit can't be killed). Neither TDB 8.3.7 nor TDB 12.1 has that bit on any of them.
--
-- 1) TDB 8.3.7 has a live mob (no feign death, not stunned) for 48 templates where the dump has the sniffed
--    corpse state (stunned, immune, feign death, show as dead): copy TDB's unit_flags/unit_flags2/unit_flags3.
--    Auctioneers Epitwee/Yarly/Cain/Rhyker, Sister Solena (Waycrest Manor boss), Irontide Cutthroat/Pillager,
--    Midland Stag, Rivermarsh Snapjaw, Silvertail Mountain Goat, ... (list below). Per-spawn overrides kept.

UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=8721; -- Auctioneer Epitwee (1 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=15676; -- Auctioneer Yarly (1 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=15682; -- Auctioneer Cain (1 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=15686; -- Auctioneer Rhyker (1 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=20294; -- Bogstrok Razorclaw (5 spawns)
UPDATE `creature_template` SET `unit_flags`=33280, `unit_flags2`=0, `unit_flags3`=0 WHERE `entry`=66300; -- Skyfire Marine (32 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=66460; -- Skyfire Gyrocopter Pilot (3 spawns)
UPDATE `creature_template` SET `unit_flags`=0, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=67131; -- Hellscream's Vanguard (0 spawns)
UPDATE `creature_template` SET `unit_flags`=32832, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=89891; -- Dragon Turtle (13 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=91288; -- Smolderhide Warrior (36 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=91414; -- Skyfire Gryphon Rider (7 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=94351; -- Highmountain Defender (20 spawns)
UPDATE `creature_template` SET `unit_flags`=33024, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=95253; -- Stonedark Drogbar (12 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=97828; -- Silvertail Mountain Goat (61 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=107803; -- Wild Plains Runehorn (20 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=110042; -- Heartwood Stag (28 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=119884; -- Ancient Jumper (22 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=120588; -- Rivermarsh Snapjaw (69 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=122239; -- Bloodhunter Stalker (20 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=122240; -- Bloodhunter Cursecarver (10 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=123450; -- Vilescale Fathom-Hunter (42 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=124917; -- Natha'vor Sacrifice (82 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=125213; -- Juvenile Jawbreaker (6 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=126045; -- Illuminated Punisher (3 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=126046; -- Illuminated - War Mage (2 spawns)
UPDATE `creature_template` SET `unit_flags`=32832, `unit_flags2`=2099200, `unit_flags3`=0 WHERE `entry`=126714; -- Juvenile Brutosaur (6 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=126719; -- Irontide Cutthroat (49 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=126967; -- Midland Stag (77 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=127030; -- Pa'kura Priest (24 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=128838; -- Pack Mule (8 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=129627; -- Algerson Lumberjack (32 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=129906; -- Briarback Tunneler (45 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=130006; -- Stormsong Loyalist (44 spawns)
UPDATE `creature_template` SET `unit_flags`=33536, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=130451; -- Bladeguard Elite (11 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=130452; -- Faithful Watchdog (7 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=130568; -- Razorwing Hatchling (13 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=130878; -- Trained Seahawk (19 spawns)
UPDATE `creature_template` SET `unit_flags`=33536, `unit_flags2`=0, `unit_flags3`=0 WHERE `entry`=130879; -- Vigil Hill Refugee (22 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=131161; -- Zandalari Villager (8 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=131302; -- Irontide Pillager (59 spawns)
UPDATE `creature_template` SET `unit_flags`=32784, `unit_flags2`=33556480, `unit_flags3`=0 WHERE `entry`=131530; -- Hexthralled Guardsman (48 spawns)
UPDATE `creature_template` SET `unit_flags`=32832, `unit_flags2`=2097152, `unit_flags3`=0 WHERE `entry`=131824; -- Sister Solena (1 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=133735; -- Shadra Betrayer (13 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=135391; -- Deadwash Worker (26 spawns)
UPDATE `creature_template` SET `unit_flags`=32768, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=135743; -- Risen Ravasaur (0 spawns)
UPDATE `creature_template` SET `unit_flags`=33536, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=136720; -- Sethrak Ambusher (11 spawns)
UPDATE `creature_template` SET `unit_flags`=33280, `unit_flags2`=4196352, `unit_flags3`=0 WHERE `entry`=138259; -- Storm's Wake Invader (0 spawns)
UPDATE `creature_template` SET `unit_flags`=64, `unit_flags2`=2048, `unit_flags3`=0 WHERE `entry`=139709; -- Rotting Monstrosity (2 spawns)

-- 2) Real corpses (TDB 8.3.7 has the same corpse state: 44 templates, e.g. Sedai's Corpse, Broken Corpse,
--    Fallen Druid, Sunspring Villager) and templates TDB has no data for (48, Legion/BfA: Broken slave,
--    Tormented Slave, Lightforged soldiers, ...): only the "show as dead" bit goes. Corpses keep feign death
--    and still lie dead; NPCs that stand up from events can be killed / talked to normally.
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~8192 WHERE `entry` IN (
16852, 17062, 18035, 18240, 18480, 18490, 19760, 20148, 20158, 20561, 20922, 21307,
21846, 21859, 23287, 30673, 30674, 34863, 35837, 35928, 35929, 36205, 36342, 36348,
36354, 38614, 39015, 39016, 39017, 39095, 39449, 44105, 49115, 66280, 66290, 66457,
66647, 66648, 66649, 66650, 66651, 66915, 66942, 67011, 91881, 94660, 95272, 95403,
97539, 97848, 97901, 98722, 99559, 99590, 99637, 99783, 100953, 100962, 100963, 103216,
103219, 103239, 103474, 104600, 104685, 108385, 108386, 108387, 108388, 108810, 108811, 111204,
113514, 113516, 121024, 121260, 122950, 122974, 123488, 124799, 125026, 125048, 125049, 125051,
125052, 125851, 126175, 127122, 128357, 139261, 139332, 140611);
