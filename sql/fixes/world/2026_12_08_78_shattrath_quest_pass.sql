-- Shattrath City quest pass (Four, 2026-12-11), started from What Book? I Don't See Any Book. (10231).
--
-- 1) Gossip options that can never show. The core only lists a creature gossip option when its
--    OptionNpcFlag matches the NPC's npcflag; our dump has OptionNpcFlag 0 (and OptionType 0) on these,
--    so the line is missing in game. TDB 8.3.7 has real values for the same menu/option; copied from TDB.
--    Includes "Dirty" Larry 19720 (menu 8033 "Ezekiel said that you might have a certain book...": without
--    it What Book? can't be started), Sal'salabim (Patience and Understanding), Ravandwyr (Vargoth's
--    Staff), Oronok Torn-heart (story + vendor), Cenarion Emissary Blackhoof, Danath Trollbane.
--    Windbellow 8096 was already fixed in 2026_11_25_74 and is left out.
UPDATE `gossip_menu_option` SET `OptionType`=5, `OptionNpcFlag`=16, `OptionBroadcastTextId`=3266 WHERE `MenuId`=8521 AND `OptionIndex`=0; -- Taryel Firestrike: Train me.
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1 WHERE `MenuId`=13390 AND `OptionIndex`=0; -- Lord Itharius: Show me, dragon.
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1 WHERE `MenuId`=8259 AND `OptionIndex`=1; -- Oronok Torn-heart: I am ready to hear your story, Oronok.
UPDATE `gossip_menu_option` SET `OptionType`=3, `OptionNpcFlag`=128, `OptionBroadcastTextId`=18834 WHERE `MenuId`=8259 AND `OptionIndex`=0; -- Oronok Torn-heart: What do you have for sale, Oronok?
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1 WHERE `MenuId`=12125 AND `OptionIndex`=0; -- Cenarion Emissary Blackhoof: Could you please send me to Moonglade, Emissary?
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1, `OptionBroadcastTextId`=15552 WHERE `MenuId`=7725 AND `OptionIndex`=0; -- Sal'salabim: Altruis sent me. He said that you could help me.
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1, `OptionBroadcastTextId`=17365 WHERE `MenuId`=8033 AND `OptionIndex`=0; -- "Dirty" Larry: Ezekiel said that you might have a certain book...
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1, `OptionBroadcastTextId`=18546 WHERE `MenuId`=7981 AND `OptionIndex`=0; -- Ravandwyr: I've lost Archmage Vargoth's Staff. Can you replac
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1, `OptionBroadcastTextId`=17525 WHERE `MenuId`=7352 AND `OptionIndex`=2; -- Force Commander Danath Trollbane: Tell me of your homeland.
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1, `OptionBroadcastTextId`=27614 WHERE `MenuId`=9669 AND `OptionIndex`=0; -- : Brann, it would be our honor!
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1, `OptionBroadcastTextId`=37728 WHERE `MenuId`=11017 AND `OptionIndex`=6; -- Johnny: Teleport to Sindragosa's Lair.

-- 2) A Cure for Zahlia 10020: Stonegazer's Blood 25815 only drops from Stonegazer 18648 (one spawn), 53% -> 100% (TDB 100).
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=18648 AND `Item`=25815;

-- 3) Shattrath quests farmed elsewhere, drops under 50% -> 50% (Four's rule 2026-12-11):
--    Maintaining the Sunwell Portal 11514: Bash'ir Phasing Device 34248, Bash'ir mobs ~3% (TDB 22%)
--    Sunfury Attack Plans 11877: Sunfury Attack Plans 35231, Netherstorm Sunfury mobs 1-3% (TDB 5%)
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item` IN (34248,35231) AND `Chance`>=0.5 AND `Chance`<50;

-- 4) City of Light 10211: Archmage Khadgar 18166 had SmartAI but no rows; TDB line on accepting the quest.
DELETE FROM `smart_scripts` WHERE `entryorguid`=18166 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18166,0,0,0,19,0,100,0,10211,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archmage Khadgar - On Quest Accept (City of Light) - Say Line 1');

SELECT `MenuId`,`OptionIndex`,`OptionType`,`OptionNpcFlag`,LEFT(`OptionText`,40) FROM `gossip_menu_option` WHERE `MenuId`=8033;
