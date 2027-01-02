-- Herald 2026-12-31: Borean Tundra quest pass, part 4. Standing copies of NPCs that a quest event summons
-- (none in TDB 8.3.7 or AzerothCore; Wayfarer's pass left them for the quest pass). Each one stood
-- there all the time, so the event brought a second one, or the quest could be done without the event.
-- Safe to run twice.
--   Alluvius 25742 (The Collapse: summoned by the Horn of Elemental Fury, event 16929), 289 yd off, hostile
--   Storm Tempest 26045 (Master the Storm: the Storm Totem summons it)
--   Orabus the Helmsman 32576 (Horn of the Ancient Mariner, event 16889), 5 yd from the summon spot
--   Vision of Farseer Grimwalker's Spirit 25458 (Vision of Air, event 16716), 3 yd from the summon spot
--   High Overlord Saurfang 25751 (Foolish Endeavors: the En'kilah Necrolord summons him)
--   Prince Valanar 28189 (Last Rites: Counselor Talbot turns into him)
--   Archmage Evanor 25784 (the Coldarra invisman's script summons her)
-- Kept (nothing in our data summons them yet, or the quest still needs the copy): the four Sub-Chieftains
-- (Twonky, ED-210, Max Blasto, The Grinder), Arcane Prisoner 25318, Nedar 25801, Warsong Peon 25270,
-- Lord Kryxix 25768, Farseer Grimwalker 25461, Kvaldir Crewmen, Civilian Recruits, Footman Mitch, Ariut.
DELETE FROM `creature` WHERE (`guid`,`id`) IN ((117115,25742),(118456,26045),(10656143,32576),(130775,25458),(78915,25751),(117311,28189),(127768,25784));
DELETE FROM `creature_addon` WHERE `guid` IN (117115,118456,10656143,130775,78915,117311,127768);
