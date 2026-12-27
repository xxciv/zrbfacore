-- Fhwoor Smash! 9729 (Four, 2026-12-13): needed Sporeggar Honored (RequiredMinRepValue 9000, same in
-- TDB 8.3.7). The quest's own data in the client (ATT) and the wiki both say Friendly
-- ("only obtainable after reaching friendly with Sporeggar"). Friendly = 3000.
UPDATE `quest_template_addon` SET `RequiredMinRepValue`=3000 WHERE `ID`=9729 AND `RequiredMinRepFaction`=970 AND `RequiredMinRepValue`=9000;
