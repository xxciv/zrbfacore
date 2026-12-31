-- Netherstorm quest drops below TDB (Four, Recipe for Destruction 10437: Fragment of Dimensius felt under 50%).
-- My 2026-12-15 NS pass lifted every quest drop under 50% to 50%, but TDB 8.3.7 has many of them HIGHER (80% / 100%).
-- Every creature drop of a Netherstorm quest objective item that is below TDB is raised to TDB (raise only, never lowered):
-- Fragment of Dimensius 50 -> 80, Sunfury disguise pieces / briefings 50 -> 100, S-A-B-O-T-A-G-E parts 50 -> 100,
-- Damning Evidence, Rebuilding the Staff, Essence for the Engines 50 -> 80, plus the rare quest-starter drops
-- (A Thousand Worlds 3%, A Mission of Mercy 8%, Sunfury Attack Plans 5%) back to TDB.
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18880 AND `Item`=28417 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18864 AND `Item`=28527 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20134 AND `Item`=28635 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20136 AND `Item`=28636 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=18850 AND `Item`=28637 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20135 AND `Item`=28637 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18885 AND `Item`=29163 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18872 AND `Item`=29216 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18873 AND `Item`=29216 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=21058 AND `Item`=29216 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=20512 AND `Item`=29338 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=20409 AND `Item`=29365 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20619 AND `Item`=29459 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=18875 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=19641 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=19642 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20452 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20453 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20456 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20459 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20601 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20609 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20614 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20727 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20770 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=20854 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=22242 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=22243 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=22244 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=23008 AND `Item`=29460 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=23153 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=3 WHERE `Entry`=23154 AND `Item`=29460 AND `Reference`=0 AND `Chance`<3;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20140 AND `Item`=29545 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20207 AND `Item`=29545 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20139 AND `Item`=29546 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20458 AND `Item`=29591 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=20459 AND `Item`=29591 AND `Reference`=0 AND `Chance`<100;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18860 AND `Item`=29797 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=20285 AND `Item`=29797 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=20326 AND `Item`=29797 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=20671 AND `Item`=29801 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18869 AND `Item`=29822 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18870 AND `Item`=29822 AND `Reference`=0 AND `Chance`<80;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20452 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20453 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20456 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20458 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20459 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20474 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20727 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20770 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=20854 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=8 WHERE `Entry`=23008 AND `Item`=31956 AND `Reference`=0 AND `Chance`<8;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=18850 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=19593 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=19707 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=20134 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=20135 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=20136 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=20140 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=20207 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=20221 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;
UPDATE `creature_loot_template` SET `Chance`=5 WHERE `Entry`=20416 AND `Item`=35231 AND `Reference`=0 AND `Chance`<5;

SELECT 'ns_quest_drops_tdb' AS `check`, COUNT(*) AS `rows`, MIN(`Chance`) AS `min_chance` FROM `creature_loot_template` WHERE `Reference`=0 AND (`Entry`,`Item`) IN ((20285,29797),(20416,35231),(20854,31956),(20727,31956),(23153,29460),(19593,35231),(20854,29460),(20770,29460),(20135,35231),(23008,31956),(20727,29460),(23008,29460),(18850,28637),(18850,35231),(18860,29797),(18864,28527),(18869,29822),(18870,29822),(18880,28417),(18872,29216),(18873,29216),(18885,29163),(18875,29460),(19642,29460),(19641,29460),(19707,35231),(20136,28636),(20136,35231),(20140,29545),(20140,35231),(20134,28635),(20134,35231),(20139,29546),(20207,29545),(20207,35231),(20221,35231),(20326,29797),(20409,29365),(20453,29460),(20453,31956),(20456,29460),(20456,31956),(20452,29460),(20452,31956),(20458,29591),(20458,31956),(20474,31956),(20459,29460),(20459,29591),(20459,31956),(20512,29338),(20614,29460),(20609,29460),(20601,29460),(20619,29459),(20671,29801),(20770,31956),(21058,29216),(22244,29460),(22242,29460),(22243,29460),(23154,29460),(20135,28637));
SELECT 'fragment_of_dimensius' AS `check`, `Entry`, `Chance` FROM `creature_loot_template` WHERE `Item`=29822 AND `Reference`=0;
