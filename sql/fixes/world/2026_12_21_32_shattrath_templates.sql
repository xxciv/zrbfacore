-- World fixes: Shattrath City NPC templates set to TDB 8.3.7 (zone 3703), 2026-12-21
-- Template-wide, so every spawn of these NPCs changes ("fix one fixes all"). Safe to run twice.
-- 1. friendly NPCs players could attack: IMMUNE_TO_PC (0x100) as TDB has it (76 templates: Shattrath vendors, trainers, battleground envoys and emissaries, Shattered Sun Offensive, Sha'tar and holiday NPCs).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (14990,15105,15106,15303,15350,15351,16817,16818,18481,18484,18525,18940,19715,20269,20271,20272,20273,20274,20276,20339,20362,20384,20395,21235,21434,22013,22015,22234,22497,23131,23433,23619,23623,23624,23625,23626,23699,24369,24370,24437,24727,24728,24938,25115,25138,25140,25141,25153,25155,25167,25661,25991,26221,27666,27667,30567,34948,34949,34950,34951,34999,35000,35001,35002,35022,35026,35596,35597,40437,50127,50128,50130,50136,50137,54334,55382);
-- 2. the Horde auctioneers Auctioneer Lyrsara (Scryer's Tier) and Auctioneer Braku (Aldor Rise) had no auctioneer flag, so right-click did nothing; their Alliance partners Kalaren and Itoran have it. Both pairs open the same neutral (Scryer/Aldor faction) auction house, so either works for either faction now.
UPDATE `creature_template` SET `npcflag`=`npcflag`|2097152 WHERE `entry` IN (50140,50145);
-- 3. dynamic flags that TDB 8.3.7 does not have (0): LOOTABLE (0x4) on Midsummer Celebrant and Eye of the Storm Envoy (the client offers loot instead of talk), TRACK_UNIT (0x8) on Veteran Vindicator, Thunderbrew "Apprentice", Bishop Lazaril, Arcanist Iramhir, Magistrix Aldessia and Sinnea Starsong.
UPDATE `creature_template` SET `dynamicflags`=0 WHERE `entry` IN (16781,22015,19165,24545,29087,35596,35597,22234);
-- 4. gossip menus TDB 8.3.7 has where ours had none (generic greeting); each menu keeps the trainer/vendor options these NPCs need: Mildred Fletcher 8522, Thunderbrew "Apprentice" 8771, Alchemist Kanhu 10359, Jijia 10350, Weaver Aoa 10364.
UPDATE `creature_template` SET `gossip_menu_id`=8522 WHERE `entry`=19184 AND `gossip_menu_id`=0;
UPDATE `creature_template` SET `gossip_menu_id`=8771 WHERE `entry`=24545 AND `gossip_menu_id`=0;
UPDATE `creature_template` SET `gossip_menu_id`=10359 WHERE `entry`=33674 AND `gossip_menu_id`=0;
UPDATE `creature_template` SET `gossip_menu_id`=10350 WHERE `entry`=33678 AND `gossip_menu_id`=0;
UPDATE `creature_template` SET `gossip_menu_id`=10364 WHERE `entry`=33684 AND `gossip_menu_id`=0;
-- check
SELECT COUNT(*) AS `attackable_friendlies` FROM `creature_template` WHERE `entry` IN (14990,15105,15106,15303,15350,15351,16817,16818,18481,18484,18525,18940,19715,20269,20271,20272,20273,20274,20276,20339,20362,20384,20395,21235,21434,22013,22015,22234,22497,23131,23433,23619,23623,23624,23625,23626,23699,24369,24370,24437,24727,24728,24938,25115,25138,25140,25141,25153,25155,25167,25661,25991,26221,27666,27667,30567,34948,34949,34950,34951,34999,35000,35001,35002,35022,35026,35596,35597,40437,50127,50128,50130,50136,50137,54334,55382) AND (`unit_flags`&256)=0;
