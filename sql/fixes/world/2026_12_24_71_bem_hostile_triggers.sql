-- Blade's Edge Mountains: invisible trigger NPCs that attacked players (Four, 2026-12-24: Blade's Legion Target
-- at Forge Camp: Wrath, like the Simon Unit at the Apexis Monument). TDB 8.3.7 marks them as triggers
-- (flags_extra 128) and civilians (2); our dump left the flags off, so the hostile ones (faction 14/114) fought
-- whoever came close. Values as TDB; AIName cleared where TDB has none and we have no SmartAI rows.
--   22436 Blade's Legion Target (Forge Camp: Wrath, 3 spawns): also unit_flags IMMUNE_TO_NPC instead of
--         IMMUNE_TO_PC (as TDB) and dynamicflags 0 (dump 8).
--   22474 Unstable Fel-Imp and 22502 Death's Door Warp-Gate Explosion Bunny (Death's Door warp gates).
--   23262 / 23424 / 23445 Ethereal Ring bunnies at the Forge (friendly, trigger flag only).
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=33555200, `dynamicflags`=0, `AIName`='' WHERE `entry`=22436;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `AIName`='' WHERE `entry` IN (22474,22502);
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|128, `AIName`='' WHERE `entry` IN (23262,23424,23445);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (22436,22474,22502,23262,23424,23445) AND `source_type`=0;
SELECT `entry`, `name`, `flags_extra`, `unit_flags`, `AIName` FROM `creature_template` WHERE `entry` IN (22436,22474,22502,23262,23424,23445);
