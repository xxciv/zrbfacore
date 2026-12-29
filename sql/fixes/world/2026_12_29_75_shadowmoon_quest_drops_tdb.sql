-- Shadowmoon Valley quest drops below TDB 8.3.7 (Four 2026-12-29: raise any quest drop below TDB to TDB, never lower).
-- Covers every creature drop of a Shadowmoon quest objective or quest-starter item that TDB has higher:
-- Shadowmoon Shuffle, Summoning Chamber, Karabor Training Grounds, Tabards of the Illidari, Rod of Lianthe,
-- Diemetradon quests, Ata'mal Armaments, Kindness; single named sources Overseer Ripsaw (Illidari-Bane Shard),
-- Val'zareq (journal), Arvoar (Partially Digested Hand) to 100; Netherwing eggs / flayer hide trace drops to TDB.
-- Aldor/Scryer turn-in items (Marks, Signets, Arcane Tomes, Fel Armaments) are left as they are.
-- Murkblood Escape Plans 32726 (starts The Great Murkblood Revolt) had no drop at all: TDB 15% from
-- Crazed Murkblood Miner 23324 and Black Blood of Draenor 23286 added.
UPDATE `creature_loot_template` SET `Chance`=68 WHERE `Entry`=21455 AND `Item`=30596 AND `Reference`=0 AND `Chance`<68; -- Ashtongue Worker (Tablets of Baari)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=19796 AND `Item`=30640 AND `Reference`=0 AND `Chance`<80; -- Eclipsion Archmage (The Shadowmoon Shuffle)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=19795 AND `Item`=30640 AND `Reference`=0 AND `Chance`<80; -- Eclipsion Blood Knight (The Shadowmoon Shuffle)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=19792 AND `Item`=30640 AND `Reference`=0 AND `Chance`<80; -- Eclipsion Centurion (The Shadowmoon Shuffle)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=19806 AND `Item`=30640 AND `Reference`=0 AND `Chance`<80; -- Eclipsion Bloodwarder (The Shadowmoon Shuffle)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=19756 AND `Item`=30672 AND `Reference`=0 AND `Chance`<100; -- Deathforge Smith (The Summoning Chamber)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=19754 AND `Item`=30672 AND `Reference`=0 AND `Chance`<100; -- Deathforge Tinkerer (The Summoning Chamber)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=21180 AND `Item`=30679 AND `Reference`=0 AND `Chance`<80; -- Demon Hunter Initiate (Karabor Training Grounds)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=21179 AND `Item`=30679 AND `Reference`=0 AND `Chance`<80; -- Demon Hunter Supplicant (Karabor Training Grounds)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=21779 AND `Item`=30712 AND `Reference`=0 AND `Chance`<100; -- Doctor Maleficus (The Art of Fel Reaver Maintenance)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=21499 AND `Item`=30756 AND `Reference`=0 AND `Chance`<100; -- Overseer Ripsaw (Illidari-Bane Shard)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=21499 AND `Item`=30579 AND `Reference`=0 AND `Chance`<100; -- Overseer Ripsaw (Illidari-Bane Shard)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=21408 AND `Item`=30819 AND `Reference`=0 AND `Chance`<80; -- Felfire Diemetradon (What Strange Creatures...)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=21462 AND `Item`=30867 AND `Reference`=0 AND `Chance`<100; -- Greater Felfire Diemetradon (The Second Course...)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=21979 AND `Item`=31278 AND `Reference`=0 AND `Chance`<80; -- Val'zareq the Conqueror (Tabards of the Illidari)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=22018 AND `Item`=31278 AND `Reference`=0 AND `Chance`<80; -- Eclipsion Cavalier (Tabards of the Illidari)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=22016 AND `Item`=31278 AND `Reference`=0 AND `Chance`<80; -- Eclipsion Soldier (Tabards of the Illidari)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=22017 AND `Item`=31278 AND `Reference`=0 AND `Chance`<80; -- Eclipsion Spellbinder (Tabards of the Illidari)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=22076 AND `Item`=31278 AND `Reference`=0 AND `Chance`<80; -- Torloth the Magnificent (Tabards of the Illidari)
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=22093 AND `Item`=31278 AND `Reference`=0 AND `Chance`<80; -- Illidari Watcher (Tabards of the Illidari)
UPDATE `creature_loot_template` SET `Chance`=65 WHERE `Entry`=19796 AND `Item`=31316 AND `Reference`=0 AND `Chance`<65; -- Eclipsion Archmage (The Rod of Lianthe)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=19792 AND `Item`=31316 AND `Reference`=0 AND `Chance`<100; -- Eclipsion Centurion (The Rod of Lianthe)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=19806 AND `Item`=31316 AND `Reference`=0 AND `Chance`<100; -- Eclipsion Bloodwarder (The Rod of Lianthe)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=21979 AND `Item`=31345 AND `Reference`=0 AND `Chance`<100; -- Val'zareq the Conqueror (The Journal of Valzareq: Portends of War)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=21477 AND `Item`=31372 AND `Reference`=0 AND `Chance`<100; -- Rocknail Flayer (Kindness)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=21478 AND `Item`=31373 AND `Reference`=0 AND `Chance`<100; -- Rocknail Ripper (Kindness)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=23188 AND `Item`=32509 AND `Reference`=0 AND `Chance`<100; -- Dragonmaw Transporter (The Not-So-Friendly Skies...)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=23267 AND `Item`=32621 AND `Reference`=0 AND `Chance`<100; -- Arvoar the Rapacious (A Job Unfinished...)
UPDATE `creature_loot_template` SET `Chance`=1.2 WHERE `Entry`=23290 AND `Item`=32506 AND `Reference`=0 AND `Chance`<1.2; -- Draenor Blood Terror (The Great Netherwing Egg Hunt)
UPDATE `creature_loot_template` SET `Chance`=1.1 WHERE `Entry`=23264 AND `Item`=32506 AND `Reference`=0 AND `Chance`<1.1; -- Overmine Flayer (The Great Netherwing Egg Hunt)
UPDATE `creature_loot_template` SET `Chance`=1.3 WHERE `Entry`=23305 AND `Item`=32506 AND `Reference`=0 AND `Chance`<1.3; -- Crazed Murkblood Foreman (The Great Netherwing Egg Hunt)
UPDATE `creature_loot_template` SET `Chance`=1.1 WHERE `Entry`=23286 AND `Item`=32506 AND `Reference`=0 AND `Chance`<1.1; -- Black Blood of Draenor (The Great Netherwing Egg Hunt)
UPDATE `creature_loot_template` SET `Chance`=1 WHERE `Entry`=23324 AND `Item`=32506 AND `Reference`=0 AND `Chance`<1; -- Crazed Murkblood Miner (The Great Netherwing Egg Hunt)
UPDATE `creature_loot_template` SET `Chance`=1 WHERE `Entry`=23169 AND `Item`=32723 AND `Reference`=0 AND `Chance`<1; -- Nethermine Flayer (Picking Up The Pieces...)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=23100 AND `Item`=32822 AND `Reference`=0 AND `Chance`<100; -- Flawless Arcane Elemental (The Soul Cannon of Rethhedron)
UPDATE `creature_loot_template` SET `Chance`=70 WHERE `Entry`=22082 AND `Item`=34500 AND `Reference`=0 AND `Chance`<70; -- Shadowmoon Slayer (Atamal Armaments)
UPDATE `creature_loot_template` SET `Chance`=70 WHERE `Entry`=22081 AND `Item`=34500 AND `Reference`=0 AND `Chance`<70; -- Shadowmoon Darkweaver (Atamal Armaments)
UPDATE `creature_loot_template` SET `Chance`=70 WHERE `Entry`=22084 AND `Item`=34500 AND `Reference`=0 AND `Chance`<70; -- Shadowmoon Chosen (Atamal Armaments)
DELETE FROM `creature_loot_template` WHERE `Item`=32726 AND `Entry` IN (23324,23286);
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(23324,32726,0,15,0,1,0,1,1,'Crazed Murkblood Miner - Murkblood Escape Plans'),
(23286,32726,0,15,0,1,0,1,1,'Black Blood of Draenor - Murkblood Escape Plans');
