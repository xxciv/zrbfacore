-- Open-water fishing loot for Cataclysm, Pandaria, two Kul Tiras zones and the Cataclysm/Pandaria starting zones
--
-- After 2026_12_06_50 these 28 zones still had no fishing_loot_template rows, so GameObject::getFishLoot fell
-- back to area 1 (Dun Morogh fish). No TDB (6.x to 12.1) has open-water rows for them, so they are written by hand
-- in upstream's style (2026_08_20_00_world_fishing_loot_restore: one group of the zone's fish, no junk; junk comes
-- from the junk path when skill is low):
--   * Cataclysm and Pandaria: each zone's open-water fish from warcraft.wiki.gg (fish pages, 2026-12-06). Pool-only
--     fish (Algaefin Rockfish, Giant Mantis Shrimp, Jade Lungfish, Spinefish, Reef Octopus) are left to the pools.
--     The split between fish is our own (wiki gives no rates); Golden Carp is "the most common catch in any body of
--     water in Pandaria".
--   * Stormsong Valley (9042) and zone 8717 (Kul Tiras, has Tiragarde pools): upstream gave Tiragarde Sound and
--     Drustvar the four Kul Tiras fish and wrote Stormsong Valley as 9424; these get the same four.
--   * Starting zones point at the reference of a Classic zone of the same level: Southern Barrens -> Dustwallow
--     (11006), Gilneas and Ruins of Gilneas -> Silverpine (11099), Kezan and the Lost Isles -> Durotar (11001), the
--     Wandering Isle -> Elwynn (11000).
-- Not done (no data or unclear zone): Legion Dalaran, the Argus zones. Safe to run twice.
--
-- Revert:
-- DELETE FROM `fishing_loot_template` WHERE `Entry` IN (616, 4922, 5146, 4815, 5144, 5145, 5042, 5095, 5389, 5785, 5805, 6134, 5841, 6006, 5842, 6138, 6757, 6507, 6661, 9042, 8717, 4709, 4714, 4755, 4706, 4737, 4720, 5736);

DELETE FROM `fishing_loot_template` WHERE `Entry` IN (616, 4922, 5146, 4815, 5144, 5145, 5042, 5095, 5389, 5785, 5805, 6134, 5841, 6006, 5842, 6138, 6757, 6507, 6661, 9042, 8717, 4709, 4714, 4755, 4706, 4737, 4720, 5736);
INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(616, 53063, 0, 50, 0, 1, 1, 1, 1, 'Mountain Trout - Mount Hyjal open water'),
(616, 53067, 0, 30, 0, 1, 1, 1, 1, 'Striped Lurker - Mount Hyjal open water'),
(616, 53062, 0, 20, 0, 1, 1, 1, 1, 'Sharptooth - Mount Hyjal open water'),
(4922, 53072, 0, 25, 0, 1, 1, 1, 1, 'Deepsea Sagefish - Twilight Highlands open water'),
(4922, 53064, 0, 20, 0, 1, 1, 1, 1, 'Highland Guppy - Twilight Highlands open water'),
(4922, 53067, 0, 20, 0, 1, 1, 1, 1, 'Striped Lurker - Twilight Highlands open water'),
(4922, 53069, 0, 20, 0, 1, 1, 1, 1, 'Murglesnout - Twilight Highlands open water'),
(4922, 53062, 0, 10, 0, 1, 1, 1, 1, 'Sharptooth - Twilight Highlands open water'),
(4922, 53070, 0, 5, 0, 1, 1, 1, 1, 'Fathom Eel - Twilight Highlands open water'),
(5146, 53072, 0, 50, 0, 1, 1, 1, 1, 'Deepsea Sagefish - Vashj''ir open water'),
(5146, 53069, 0, 30, 0, 1, 1, 1, 1, 'Murglesnout - Vashj''ir open water'),
(5146, 53070, 0, 20, 0, 1, 1, 1, 1, 'Fathom Eel - Vashj''ir open water'),
(4815, 53072, 0, 50, 0, 1, 1, 1, 1, 'Deepsea Sagefish - Kelp''thar Forest open water'),
(4815, 53069, 0, 30, 0, 1, 1, 1, 1, 'Murglesnout - Kelp''thar Forest open water'),
(4815, 53070, 0, 20, 0, 1, 1, 1, 1, 'Fathom Eel - Kelp''thar Forest open water'),
(5144, 53072, 0, 50, 0, 1, 1, 1, 1, 'Deepsea Sagefish - Shimmering Expanse open water'),
(5144, 53069, 0, 30, 0, 1, 1, 1, 1, 'Murglesnout - Shimmering Expanse open water'),
(5144, 53070, 0, 20, 0, 1, 1, 1, 1, 'Fathom Eel - Shimmering Expanse open water'),
(5145, 53072, 0, 50, 0, 1, 1, 1, 1, 'Deepsea Sagefish - Abyssal Depths open water'),
(5145, 53069, 0, 30, 0, 1, 1, 1, 1, 'Murglesnout - Abyssal Depths open water'),
(5145, 53070, 0, 20, 0, 1, 1, 1, 1, 'Fathom Eel - Abyssal Depths open water'),
(5042, 53065, 0, 60, 0, 1, 1, 1, 1, 'Albino Cavefish - Deepholm open water'),
(5042, 53068, 0, 30, 0, 1, 1, 1, 1, 'Lavascale Catfish - Deepholm open water'),
(5042, 53062, 0, 10, 0, 1, 1, 1, 1, 'Sharptooth - Deepholm open water'),
(5095, 53072, 0, 70, 0, 1, 1, 1, 1, 'Deepsea Sagefish - Tol Barad open water'),
(5095, 53070, 0, 30, 0, 1, 1, 1, 1, 'Fathom Eel - Tol Barad open water'),
(5389, 53072, 0, 70, 0, 1, 1, 1, 1, 'Deepsea Sagefish - Tol Barad Peninsula open water'),
(5389, 53070, 0, 30, 0, 1, 1, 1, 1, 'Fathom Eel - Tol Barad Peninsula open water'),
(5785, 74866, 0, 70, 0, 1, 1, 1, 1, 'Golden Carp - The Jade Forest open water'),
(5785, 74860, 0, 30, 0, 1, 1, 1, 1, 'Redbelly Mandarin - The Jade Forest open water'),
(5805, 74866, 0, 50, 0, 1, 1, 1, 1, 'Golden Carp - Valley of the Four Winds open water'),
(5805, 74859, 0, 25, 0, 1, 1, 1, 1, 'Emperor Salmon - Valley of the Four Winds open water'),
(5805, 74865, 0, 25, 0, 1, 1, 1, 1, 'Krasarang Paddlefish - Valley of the Four Winds open water'),
(6134, 74866, 0, 50, 0, 1, 1, 1, 1, 'Golden Carp - Krasarang Wilds open water'),
(6134, 74859, 0, 25, 0, 1, 1, 1, 1, 'Emperor Salmon - Krasarang Wilds open water'),
(6134, 74865, 0, 25, 0, 1, 1, 1, 1, 'Krasarang Paddlefish - Krasarang Wilds open water'),
(5841, 74866, 0, 70, 0, 1, 1, 1, 1, 'Golden Carp - Kun-Lai Summit open water'),
(5841, 74861, 0, 30, 0, 1, 1, 1, 1, 'Tiger Gourami - Kun-Lai Summit open water'),
(6006, 74866, 0, 70, 0, 1, 1, 1, 1, 'Golden Carp - The Veiled Stair open water'),
(6006, 74861, 0, 30, 0, 1, 1, 1, 1, 'Tiger Gourami - The Veiled Stair open water'),
(5842, 74866, 0, 50, 0, 1, 1, 1, 1, 'Golden Carp - Townlong Steppes open water'),
(5842, 74859, 0, 25, 0, 1, 1, 1, 1, 'Emperor Salmon - Townlong Steppes open water'),
(5842, 74860, 0, 25, 0, 1, 1, 1, 1, 'Redbelly Mandarin - Townlong Steppes open water'),
(6138, 74866, 0, 100, 0, 1, 1, 1, 1, 'Golden Carp - Dread Wastes open water'),
(6757, 74866, 0, 100, 0, 1, 1, 1, 1, 'Golden Carp - Timeless Isle open water'),
(6507, 74866, 0, 100, 0, 1, 1, 1, 1, 'Golden Carp - Isle of Thunder open water'),
(6661, 74866, 0, 100, 0, 1, 1, 1, 1, 'Golden Carp - Isle of Giants open water'),
(9042, 152547, 0, 0, 0, 1, 1, 1, 1, 'Great Sea Catfish - Stormsong Valley open water'),
(9042, 152548, 0, 0, 0, 1, 1, 1, 1, 'Tiragarde Perch - Stormsong Valley open water'),
(9042, 152546, 0, 0, 0, 1, 1, 1, 1, 'Lane Snapper - Stormsong Valley open water'),
(9042, 152545, 0, 0, 0, 1, 1, 1, 1, 'Frenzied Fangtooth - Stormsong Valley open water'),
(8717, 152547, 0, 0, 0, 1, 1, 1, 1, 'Great Sea Catfish - Kul Tiras zone 8717 open water'),
(8717, 152548, 0, 0, 0, 1, 1, 1, 1, 'Tiragarde Perch - Kul Tiras zone 8717 open water'),
(8717, 152546, 0, 0, 0, 1, 1, 1, 1, 'Lane Snapper - Kul Tiras zone 8717 open water'),
(8717, 152545, 0, 0, 0, 1, 1, 1, 1, 'Frenzied Fangtooth - Kul Tiras zone 8717 open water'),
(4709, 11006, 11006, 100, 0, 1, 1, 1, 1, 'Southern Barrens - Dustwallow Marsh fish'),
(4714, 11099, 11099, 100, 0, 1, 1, 1, 1, 'Gilneas - Silverpine Forest fish'),
(4755, 11099, 11099, 100, 0, 1, 1, 1, 1, 'Gilneas City - Silverpine Forest fish'),
(4706, 11099, 11099, 100, 0, 1, 1, 1, 1, 'Ruins of Gilneas - Silverpine Forest fish'),
(4737, 11001, 11001, 100, 0, 1, 1, 1, 1, 'Kezan - Durotar fish'),
(4720, 11001, 11001, 100, 0, 1, 1, 1, 1, 'The Lost Isles - Durotar fish'),
(5736, 11000, 11000, 100, 0, 1, 1, 1, 1, 'The Wandering Isle - Elwynn Forest fish');

-- Check: expect 62 rows
SELECT COUNT(*) AS `rows` FROM `fishing_loot_template` WHERE `Entry` IN (616, 4922, 5146, 4815, 5144, 5145, 5042, 5095, 5389, 5785, 5805, 6134, 5841, 6006, 5842, 6138, 6757, 6507, 6661, 9042, 8717, 4709, 4714, 4755, 4706, 4737, 4720, 5736);
