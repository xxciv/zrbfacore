-- Stopping the Spread 9874 (Nagrand), Herald 2026-12-13.
-- Found (Four): one Sunspring Villager corpse gave 2 credits.
-- Liquid Fire 32146 already has the C++ spell script spell_q9874_liquid_fire: it gives the credit,
-- sets the corpse on fire (Flames 39199) and despawns it after 60 s, and skips corpses already
-- burning. The dump added a SmartAI spellhit row on the corpse that gave a second credit (and
-- could be repeated on a burning corpse). TDB 8.3.7 has no AI on 18240: remove the SmartAI.
DELETE FROM `smart_scripts` WHERE `entryorguid`=18240 AND `source_type`=0;
UPDATE `creature_template` SET `AIName`='' WHERE `entry`=18240;
