-- Herald 2026-12-31: Borean Tundra quest pass, part 1 (quest chains, drop rates, Gearmaster's Manual).
-- Safe to run twice.

-- Quest chains: prerequisites TDB 8.3.7 has that ours lacked (breadcrumbs included).
-- Left as ours on purpose: Karuk's Oath 11613 (ours: either Seek Out Karuk! 11662 or 12141; TDB only the
-- Alliance one) and Harold Lane 11892 (wiki: all four hunts are needed, as in our group -11868).
UPDATE `quest_template_addon` SET `PrevQuestID`=11571 WHERE `ID`=11559; -- Winterfin Commerce <- Learning to Communicate
UPDATE `quest_template_addon` SET `PrevQuestID`=11656 WHERE `ID`=11662; -- Seek Out Karuk! <- Burn in Effigy
UPDATE `quest_template_addon` SET `PrevQuestID`=28711 WHERE `ID`=11585; -- Hellscream's Vigil <- Warchief's Command: Borean Tundra!
UPDATE `quest_template_addon` SET `PrevQuestID`=28709 WHERE `ID`=11672; -- Enlistment Day <- Hero's Call: Borean Tundra!
UPDATE `quest_template_addon` SET `PrevQuestID`=11642 WHERE `ID` IN (11643,11644); -- tank pair <- Tank Ain't Gonna Fix Itself
UPDATE `quest_template_addon` SET `PrevQuestID`=11899 WHERE `ID`=11909; -- Defeat the Gearmaster <- Souls of the Decursed
UPDATE `quest_template_addon` SET `PrevQuestID`=11902 WHERE `ID`=11913; -- Take No Chances <- Pernicious Evidence
UPDATE `quest_template_addon` SET `PrevQuestID`=11712 WHERE `ID`=11725; -- Finding Pilot Tailspin <- Re-Cursive
UPDATE `quest_template_addon` SET `PrevQuestID`=11618 WHERE `ID`=11676; -- Merciful Freedom <- Reinforcements Incoming...
UPDATE `quest_template_addon` SET `PrevQuestID`=11677 WHERE `ID`=11683; -- Fallen Necropolis <- Stop the Plague
UPDATE `quest_template_addon` SET `PrevQuestID`=11699 WHERE `ID`=11700; -- Let Bixie Know <- I'm Stuck in this Damned Cage...
UPDATE `quest_template_addon` SET `PrevQuestID`=11700 WHERE `ID`=11701; -- Back to the Airstrip <- Let Bixie Know
UPDATE `quest_template_addon` SET `PrevQuestID`=11864 WHERE `ID`=11884; -- Nedar, Lord of Rhinos... <- A Mission Statement (was 11866; wiki agrees)

-- Drop rates: quest items from common mobs at least 50%, single named sources 100%, never below TDB.
-- Quest-starter items raised to TDB (Vial of Fresh Blood, Scintillating Fragment, Ultrasonic Screwdriver).
-- Winterfin Clam: Winterfin Oracle 24.2351 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25216 AND `Item`=34597 AND `Chance`<50;
-- Winterfin Clam: Winterfin Warrior 24.8016 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25217 AND `Item`=34597 AND `Chance`<50;
-- Winterfin Clam: Winterfin Shorestriker 24.5454 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25215 AND `Item`=34597 AND `Chance`<50;
-- Urmgrgl's Key: Keymaster Urmgrgl 97.1019 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25210 AND `Item`=34600 AND `Chance`<100;
-- Glrggl's Head: Glrggl 91.3453 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25203 AND `Item`=34617 AND `Chance`<100;
-- Beryl Prison Key: Beryl Mage Hunter 45.1021 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25585 AND `Item`=34688 AND `Chance`<50;
-- Gnomish Grenade: Beryl Reclaimer 38.669 -> 90
UPDATE `creature_loot_template` SET `Chance`=90 WHERE `Entry`=25449 AND `Item`=34772 AND `Chance`<90;
-- Scourged Mammoth Pelt: Scourged Mammoth 42.7026 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25452 AND `Item`=34775 AND `Chance`<50;
-- Kaganishu's Fetish: Kaganishu 77.449 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25427 AND `Item`=34781 AND `Chance`<100;
-- Tempest Mote: Enraged Tempest 39.6155 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25415 AND `Item`=34800 AND `Chance`<50;
-- A Handful of Rocknar's Grit: Rocknar 88 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25514 AND `Item`=34804 AND `Chance`<100;
-- Horn of the Ancient Mariner: Kvaldir Mistweaver 16 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25479 AND `Item`=34813 AND `Chance`<50;
-- Tuskarr Relic: Kvaldir Mistweaver 37.3368 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25479 AND `Item`=34814 AND `Chance`<50;
-- Tuskarr Relic: Kvaldir Mist Lord 45 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25496 AND `Item`=34814 AND `Chance`<50;
-- Scourge Cage Key: Warsong Aberration 48 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25611 AND `Item`=34908 AND `Chance`<50;
-- Elemental Heart: Frozen Elemental 38.6233 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25715 AND `Item`=34956 AND `Chance`<50;
-- Engine-Core Crystal: Festering Ghoul 10.5963 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25660 AND `Item`=34957 AND `Chance`<50;
-- Magical Gyroscope: Doctor Razorgrin 88.3109 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25678 AND `Item`=34958 AND `Chance`<100;
-- Burblegobble's Key: Chieftain Burblegobble 76.1649 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25726 AND `Item`=34961 AND `Chance`<100;
-- Gurgleboggle's Key: Chieftain Gurgleboggle 87.8139 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25725 AND `Item`=34962 AND `Chance`<100;
-- Bloodspore Moth Pollen: Bloodspore Moth 40 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25464 AND `Item`=34976 AND `Chance`<50;
-- Thick Mammoth Hide: Mammoth Calf 17.2656 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=24613 AND `Item`=34977 AND `Chance`<50;
-- Thick Mammoth Hide: Wooly Mammoth 19.7249 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=24614 AND `Item`=34977 AND `Chance`<50;
-- Thick Mammoth Hide: Wooly Mammoth Bull 17.3658 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25743 AND `Item`=34977 AND `Chance`<50;
-- Gorloc Spice Pouch: Gorloc Waddler 32.2605 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25685 AND `Item`=34983 AND `Chance`<50;
-- Gorloc Spice Pouch: Gorloc Gibberer 22.574 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25686 AND `Item`=34983 AND `Chance`<50;
-- Gorloc Spice Pouch: Gorloc Steam Belcher 37.1146 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25687 AND `Item`=34983 AND `Chance`<50;
-- Cultist Communique: Cultist Necrolyte 39.4734 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25651 AND `Item`=35122 AND `Chance`<50;
-- Uncured Caribou Hide: Marsh Caribou 23.7525 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25680 AND `Item`=35288 AND `Chance`<50;
-- Uncured Caribou Hide: Oil-soaked Caribou 22.1443 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25750 AND `Item`=35288 AND `Chance`<50;
-- Azure Codex: Inquisitor Caleras 97.1891 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25720 AND `Item`=35628 AND `Chance`<100;
-- Shimmering Rune: Coldarra Spellbinder 43.1015 -> 50
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=25719 AND `Item`=35629 AND `Chance`<50;
-- Energy Core: Warbringer Goredrak 99.6479 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25712 AND `Item`=35669 AND `Chance`<100;
-- Cart Release Key: Captain Jacobs 89.8723 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=26252 AND `Item`=35705 AND `Chance`<100;
-- Trident of Naz'jan: Ragnar Drakkarlund 99.458 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=26451 AND `Item`=35774 AND `Chance`<100;
-- Vial of Fresh Blood: Darkfallen Bloodbearer 28.7679 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=26115 AND `Item`=34815 AND `Chance`<100;
-- Scintillating Fragment: Coldarra Spellbinder 19.6665 -> 100
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=25719 AND `Item`=35648 AND `Chance`<100;
-- The Ultrasonic Screwdriver: Scavenge-bot 004-A8 2.22276 -> 38
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `Entry`=25752 AND `Item`=34984 AND `Chance`<38;
-- The Ultrasonic Screwdriver: Sentry-bot 57-K 2.71074 -> 38
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `Entry`=25753 AND `Item`=34984 AND `Chance`<38;
-- The Ultrasonic Screwdriver: Defendo-tank 66D 1.54301 -> 38
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `Entry`=25758 AND `Item`=34984 AND `Chance`<38;
-- The Ultrasonic Screwdriver: Scavenge-bot 005-B6 0.614061 -> 38
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `Entry`=25792 AND `Item`=34984 AND `Chance`<38;
-- The Ultrasonic Screwdriver: 55-D Collect-A-Tron 1 -> 38
UPDATE `creature_loot_template` SET `Chance`=38 WHERE `Entry`=25793 AND `Item`=34984 AND `Chance`<38;

-- The Gearmaster's Manual (11798 Alliance / 11909 Horde): reading it summons Gearmaster Mechazod.
-- The book stayed usable, so every read summoned another Mechazod. Quest objects are single use.
UPDATE `gameobject_template` SET `Data5`=1 WHERE `entry` IN (190334,190335);
