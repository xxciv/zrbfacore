-- Zangarmarsh second quest pass with the current zone checklist (Herald, 2026-12-13; Four asked).
-- The first pass (2026_11_30_70) predates the 50% / 100% drop rule, the ItemDrop helper scan and the
-- quest chain / quest giver checks. Compared with TDB 8.3.7.

-- ---------------------------------------------------------------------------------------------
-- 1) Drop rates: quest items from common mobs to 50% where lower (higher rows stay); single named
--    source to 100%. Only the creatures TDB also lists as sources (stray 0.0x% rows left alone).
-- ---------------------------------------------------------------------------------------------
-- Familiar Fungi 9708: Mushroom Sample (Ango'rosh Shaman 48%, Sentry 13%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24238 AND `Entry` IN (18118,20443) AND `Reference`=0 AND `Chance`<50;
-- Stealing Back the Mushrooms 9709: Box of Mushrooms (Ango'rosh 27-29%, Overlord Gorefist 10%, Captain Krosh 2%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24240 AND `Entry` IN (18120,18121,20444,18160,18992) AND `Reference`=0 AND `Chance`<50;
-- A Warm Welcome 9728 (x30): Naga Claws (Bloodscale Enchantress 10%, Slavedriver 7%, Rajis Fyashe 43%, Steam Pump Overseer 42%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24280 AND `Entry` IN (18044,18088,18089,18340) AND `Reference`=0 AND `Chance`<50;
-- Natural Enemies 9743 / More Tendrils! 9744: Bog Lord Tendril 19-34%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24291 AND `Entry` IN (18124,18125,18127,19402,19519) AND `Reference`=0 AND `Chance`<50;
-- There's No Explanation for Fashion 9769 / Diaphanous Wings 9790: Diaphanous Wing (Umbraglow Stinger 37%, other stingers and Blacksting 3-7%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24372 AND `Entry` IN (18132,18133,18283,20197,20198) AND `Reference`=0 AND `Chance`<50;
-- Jyoba's Report 9772: Scout Jyoba's Report 3% on Withered Giant.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24373 AND `Entry`=18124 AND `Reference`=0 AND `Chance`<50;
-- No More Mushrooms! 9773 / Umbrafen Eel Filets 9780: Eel Filet 42%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24374 AND `Entry`=18138 AND `Reference`=0 AND `Chance`<50;
-- Thick Hydra Scales 9774: Thick Hydra Scale (Parched Hydra 20%, Mire Hydra 41%, Fenclaw Thrasher 11%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24375 AND `Entry` IN (18213,18214,20324) AND `Reference`=0 AND `Chance`<50;
-- Fertile Spores 9806 / More Fertile Spores 9807: Fertile Spores 33-37%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24449 AND `Entry` IN (18128,18129,18134,18135,18280,18281) AND `Reference`=0 AND `Chance`<50;
-- Stinger Venom 9830: Marshlight Bleeder Venom (22%, 30%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24485 AND `Entry` IN (18133,20198) AND `Reference`=0 AND `Chance`<50;
-- Natural Armor 9834: Fenclaw Hide 42%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24486 AND `Entry`=18214 AND `Reference`=0 AND `Chance`<50;
-- The Sharpest Blades 9842: Marshfang Slicer Blade (Slicer 35%, "Count" Ungula 13%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24493 AND `Entry` IN (18131,18285) AND `Reference`=0 AND `Chance`<50;
-- Spirits of the Feralfen 9846: Feralfen Protection Totem 39-45%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24497 AND `Entry` IN (18113,18114,20270) AND `Reference`=0 AND `Chance`<50;
-- Drain Schematics (starts quest 9731): 11% on Steam Pump Overseer (TDB 40%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24330 AND `Entry`=18340 AND `Reference`=0 AND `Chance`<50;
-- "Count" Ungula's Mandible (starts The Count of the Marshes 9911): only source "Count" Ungula, 88%.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=25459 AND `Entry`=18285 AND `Reference`=0;

-- ---------------------------------------------------------------------------------------------
-- 2) Quest chains (TDB).
-- ---------------------------------------------------------------------------------------------
-- A Job Undone 9899 (Horde, Magasha): needs Nothin' Says Lovin' Like a Big Stinger 9898 (TDB), not
-- No More Mushrooms! 9773.
UPDATE `quest_template_addon` SET `PrevQuestID`=9898 WHERE `ID`=9899 AND `PrevQuestID`=9773;

-- Quest givers the dump added on the quest's own ender, or on an NPC for quests that start from an
-- item (Drain Schematics, Count Ungula's Mandible). TDB has only the real giver; that one stays.
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN (
(16885,9724),   -- Amythiel Mistwalker: Warning the Cenarion Circle (giver: Ysiel Windsinger)
(17831,9697),   -- Watcher Leesa'oh: Watcher Leesa'oh (giver: Lethyn Moonfire)
(17831,9911),   -- Watcher Leesa'oh: The Count of the Marshes (starts from the Count's mandible)
(17841,9731),   -- Ysiel Windsinger: Drain Schematics (starts from the Drain Schematics item)
(17841,9732),   -- Ysiel Windsinger: Return to the Marsh (giver: Amythiel Mistwalker)
(17841,9912),   -- Ysiel Windsinger: The Cenarion Expedition (giver: Amythiel Mistwalker)
(17858,9778),   -- Warden Hamoot: Warden Hamoot (giver: Ysiel Windsinger)
(18008,9776),   -- Ikuti: The Orebor Harborage (giver: Anchorite Ahuurn)
(18098,9794),   -- Kialon Nightblade: No Time for Curiosity (giver: Timothy Daniels)
(18252,9793),   -- Andarl: The Fate of Tuurem (giver: Vindicator Idaar)
(18446,9957),   -- Earthbinder Tavgren: What's Wrong at Cenarion Thicket? (giver: Lethyn Moonfire)
(54848,29616)); -- Watcher Jhang: Storming the Steamvault (giver: Ysiel Windsinger)
