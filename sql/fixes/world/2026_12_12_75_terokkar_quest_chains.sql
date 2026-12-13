-- Terokkar Forest / Shattrath quest chains as TDB 8.3.7 (Four, 2026-12-12: "nothing should ever come out
-- of order"). Every quest with QuestSortID 3519/3703 was compared with TDB (PrevQuestID, NextQuestID,
-- ExclusiveGroup). Only rows where TDB is stricter are changed; where ours already chains more
-- (extra NextQuestID links), it stays.

-- Missing prerequisites.
UPDATE `quest_template_addon` SET `PrevQuestID`=9998  WHERE `ID` IN (10002,10007) AND `PrevQuestID`=0;  -- Firewing Liaison / Thinning the Ranks after Unruly Neighbors
UPDATE `quest_template_addon` SET `PrevQuestID`=10000 WHERE `ID` IN (10003,10008) AND `PrevQuestID`=0;  -- Firewing Liaison / What Happens in Terokkar... after An Unwelcome Presence
UPDATE `quest_template_addon` SET `PrevQuestID`=10849 WHERE `ID` IN (10840,10842,10852) AND `PrevQuestID`=0; -- Tomb of Lights, Vengeful Souls, Missing Friends after Seek Out Kirrik
UPDATE `quest_template_addon` SET `PrevQuestID`=10889 WHERE `ID`=10879 AND `PrevQuestID`=0;            -- The Skettis Offensive after Return to Shattrath
UPDATE `quest_template_addon` SET `PrevQuestID`=11029 WHERE `ID`=11072 AND `PrevQuestID`=0;            -- old Adversarial Blood (no giver) after A Shabby Disguise
UPDATE `quest_template_addon` SET `PrevQuestID`=11098 WHERE `ID` IN (11085,11093) AND `PrevQuestID`=0;  -- Escape from Skettis, Hungry Nether Rays after To Skettis!

-- Exclusive groups (only one of the set; repeatables only block while the other is in the log).
UPDATE `quest_template_addon` SET `ExclusiveGroup`=9793  WHERE `ID` IN (9793,10104) AND `ExclusiveGroup`=0;   -- The Fate of Tuurem / Concerns About Tuurem
UPDATE `quest_template_addon` SET `ExclusiveGroup`=9796  WHERE `ID` IN (9796,10105) AND `ExclusiveGroup`=0;   -- News from Zangarmarsh / News for Rakoria
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10326 WHERE `ID` IN (10326,10327) AND `ExclusiveGroup`=0;  -- More / Single Marks of Kil'jaeden
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10415 WHERE `ID` IN (10414,10415) AND `ExclusiveGroup`=0;  -- Single / More Firewing Signets
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10551 WHERE `ID`=10552 AND `ExclusiveGroup`=0;             -- Allegiance to the Scryers vs Allegiance to the Aldor
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10654 WHERE `ID` IN (10654,10655) AND `ExclusiveGroup`=0;  -- More / Single Marks of Sargeras
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10658 WHERE `ID` IN (10658,10659) AND `ExclusiveGroup`=0;  -- More / Single Sunfury Signets
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10823 WHERE `ID`=10822 AND `ExclusiveGroup`=0;             -- Single Sunfury Signet (Scryer side)
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10862 WHERE `ID` IN (10862,10863,10908) AND `ExclusiveGroup`=0; -- the three ways into The Eyes of Skettis

-- Trials of the Naaru: all three (Mercy, Strength, Tenacity) lead to Trial of the Naaru: Magtheridon 13430,
-- as TDB. Ours pointed them at the old copy 10888, which A'dal offered next to 13430 (two identical quests).
UPDATE `quest_template_addon` SET `NextQuestID`=13430, `ExclusiveGroup`=-10884 WHERE `ID` IN (10884,10885,10886) AND `NextQuestID`=10888;
DELETE FROM `creature_queststarter` WHERE `id`=18481 AND `quest`=10888;  -- TDB has no giver for 10888; its turn-in stays

-- Ishaal's Almanac 32523 starts the Skyguard chain (Ishaal's Almanac 11021 -> ... -> Terokk's Downfall).
-- Only real source is Talonpriest Ishaal 23066 (single named mob): 15% -> 100% (TDB 100%).
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=23066 AND `Item`=32523 AND `Chance`<100;
