-- The Truth Unorbed (10825), Tree Warden Chawn 22007 at Evergrove: the orb's memory event.
-- Found by Four 2026-12-26: Grishna Arakkoa 22232, Evil Koi-Koi 22235 and Unsuspecting Leafbeard 22233 stood
-- next to Chawn all the time (dump statics, attackable). On retail they only appear after the turn-in
-- (warcraft.wiki.gg, The Truth Unorbed, Notes): the Grishna walks up to the Leafbeard and channels,
-- Chawn says "Oh no!", the Evil Koi-Koi comes out and slowly walks to the Leafbeard and possesses it,
-- Chawn says "I can watch no longer...", the Leafbeard creaks in pain, the memory disappears.
-- TDB 8.3.7 has no script for it (static figures 50 yd away); TDB 12.1 has no spawns at all.
-- Positions are the dump's (they match the event: Chawn, the Grishna 9 yd from the koi-koi spot, the
-- Leafbeard 9 yd past it). The Grishna starts 5 yd back and walks in. Texts from the wiki, no
-- BroadcastTextId (not in our data). Channel visual: Arcane Channeling 32783 (guess, the retail one is
-- not known). The "totem" is the Grishnath Orb 185185 (Four found it, static at the koi-koi spot; TDB
-- has no spawn): now summoned when the Grishna starts channeling.

-- statics out (they are summoned now)
-- plus the two event helper bunnies left standing on the orb (Leafbeard Flavor Event Channel / Particle Bunny
-- 22240 / 22246; TDB has no spawns). Four 2026-12-26: they give the orb the same ghostly glow during the
-- event, so they are summoned with the orb now. Triggers: players get their invisible model (GMs see imps).
DELETE FROM `creature_addon` WHERE `guid` IN (367198, 367199, 367200, 367201, 367202);
DELETE FROM `creature` WHERE `guid` IN (367198, 367199, 367200) AND `id` IN (22232, 22233, 22235);
DELETE FROM `creature` WHERE `guid` IN (367201, 367202) AND `id` IN (22240, 22246);
UPDATE `creature_template` SET `AIName` = '' WHERE `entry` IN (22240, 22246) AND `AIName` = 'SmartAI';
DELETE FROM `game_event_gameobject` WHERE `guid` = 212460;
DELETE FROM `gameobject_addon` WHERE `guid` = 212460;
DELETE FROM `gameobject` WHERE `guid` = 212460 AND `id` = 185185;

-- ghostly look the statics had (Spirit Particles), now on the templates
DELETE FROM `creature_template_addon` WHERE `entry` IN (22232, 22233, 22235, 22240, 22246);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(22232, 0, 0, 0, 1, 0, 0, 0, 0, 0, '37119'),
(22233, 0, 0, 0, 1, 0, 0, 0, 0, 0, '37119'),
(22235, 0, 0, 0, 1, 0, 0, 0, 0, 0, '37119'),
(22240, 0, 0, 0, 1, 0, 0, 0, 0, 0, '37119'),
(22246, 0, 0, 0, 1, 0, 0, 0, 0, 0, '37119');

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (22007, 22232, 22233, 22235);

DELETE FROM `creature_text` WHERE (`CreatureID` = 22007 AND `GroupID` IN (1, 2)) OR (`CreatureID` = 22233 AND `GroupID` = 0);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(22007, 1, 0, 'Oh no!', 12, 0, 100, 0, 0, 0, 0, 0, 'Tree Warden Chawn - The Truth Unorbed memory'),
(22007, 2, 0, 'I can watch no longer. We MUST undo this evil that the arakkoa are perpetrating upon the protectors of Raven''s Wood!', 12, 0, 100, 0, 0, 0, 0, 0, 'Tree Warden Chawn - The Truth Unorbed memory'),
(22233, 0, 0, '%s creaks in pain as it is possessed by the koi-koi.', 16, 0, 100, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - The Truth Unorbed memory');

DELETE FROM `smart_scripts` WHERE `entryorguid` = 22007 AND `source_type` = 0 AND `id` = 2;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (22232, 22233, 22235) AND `source_type` = 0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (2200700, 2223300) AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
-- Chawn: on turn-in run the memory
(22007, 0, 2, 0, 20, 0, 100, 0, 10825, 0, 0, 0, 80, 2200700, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Tree Warden Chawn - On Quest The Truth Unorbed Rewarded - Run Memory'),
(2200700, 9, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 12, 22233, 3, 40000, 0, 0, 0, 8, 0, 0, 0, 2976.34, 5476.45, 143.226, 1.5, 'Tree Warden Chawn - Memory - Summon Unsuspecting Leafbeard'),
(2200700, 9, 1, 0, 0, 0, 100, 0, 0, 0, 0, 0, 12, 22232, 3, 40000, 0, 0, 0, 8, 0, 0, 0, 2979.4, 5498.4, 143.5, 4.45, 'Tree Warden Chawn - Memory - Summon Grishna Arakkoa'),
(2200700, 9, 2, 0, 0, 0, 100, 0, 4000, 4000, 0, 0, 50, 185185, 40, 0, 0, 0, 0, 8, 0, 0, 0, 2975.68, 5485.08, 143.234, 1.69297, 'Tree Warden Chawn - Memory - Summon Grishnath Orb'),
(2200700, 9, 3, 0, 0, 0, 100, 0, 0, 0, 0, 0, 12, 22246, 3, 40000, 0, 0, 0, 8, 0, 0, 0, 2975.68, 5485.08, 143.318, 0, 'Tree Warden Chawn - Memory - Summon Leafbeard Flavor Event Particle Bunny on the orb'),
(2200700, 9, 4, 0, 0, 0, 100, 0, 0, 0, 0, 0, 12, 22240, 3, 40000, 0, 0, 0, 8, 0, 0, 0, 2975.77, 5484.84, 145.373, 4.7822, 'Tree Warden Chawn - Memory - Summon Leafbeard Flavor Event Channel Bunny above the orb'),
(2200700, 9, 5, 0, 0, 0, 100, 0, 3000, 3000, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Tree Warden Chawn - Memory - Say Oh no!'),
(2200700, 9, 6, 0, 0, 0, 100, 0, 1000, 1000, 0, 0, 12, 22235, 3, 35000, 0, 0, 0, 8, 0, 0, 0, 2975.68, 5485.07, 143.317, 4.79, 'Tree Warden Chawn - Memory - Summon Evil Koi-Koi'),
(2200700, 9, 7, 0, 0, 0, 100, 0, 8000, 8000, 0, 0, 1, 2, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Tree Warden Chawn - Memory - Say I can watch no longer'),
-- Grishna Arakkoa: walk up, face the Leafbeard, channel; leave with the memory
(22232, 0, 0, 1, 54, 0, 100, 0, 0, 0, 0, 0, 59, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Grishna Arakkoa - On Just Summoned - Set Walk'),
(22232, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 69, 1, 0, 0, 0, 0, 0, 8, 0, 0, 0, 2978.09, 5493.56, 143.236, 0, 'Grishna Arakkoa - On Just Summoned - Move To Channel Spot'),
(22232, 0, 2, 3, 34, 0, 100, 0, 8, 1, 0, 0, 66, 0, 0, 0, 0, 0, 0, 19, 22233, 30, 0, 0, 0, 0, 0, 'Grishna Arakkoa - On Reached Channel Spot - Face Unsuspecting Leafbeard'),
(22232, 0, 3, 0, 61, 0, 100, 0, 0, 0, 0, 0, 11, 32783, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Grishna Arakkoa - On Reached Channel Spot - Cast Arcane Channeling'),
(22232, 0, 4, 0, 38, 0, 100, 0, 1, 1, 0, 0, 41, 4000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Grishna Arakkoa - On Data Set 1 1 - Despawn In 4 s'),
-- Evil Koi-Koi: slowly walk to the Leafbeard (speed_walk 0.2), possess it
(22235, 0, 0, 1, 54, 0, 100, 0, 0, 0, 0, 0, 59, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Evil Koi-Koi - On Just Summoned - Set Walk'),
(22235, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 69, 1, 0, 0, 0, 0, 0, 8, 0, 0, 0, 2976.2, 5479.0, 143.25, 0, 'Evil Koi-Koi - On Just Summoned - Move To Unsuspecting Leafbeard'),
(22235, 0, 2, 3, 34, 0, 100, 0, 8, 1, 0, 0, 45, 1, 1, 0, 0, 0, 0, 19, 22233, 15, 0, 0, 0, 0, 0, 'Evil Koi-Koi - On Reached Leafbeard - Set Data 1 1 Unsuspecting Leafbeard'),
(22235, 0, 3, 0, 61, 0, 100, 0, 0, 0, 0, 0, 41, 500, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Evil Koi-Koi - On Reached Leafbeard - Despawn (possessed it)'),
-- Unsuspecting Leafbeard: creak, then the whole memory disappears together 4 s later (orb, its two
-- bunnies, the Grishna, the Leafbeard). The orb was summoned by Chawn, so loot state 3 deletes it.
(22233, 0, 0, 0, 38, 0, 100, 0, 1, 1, 0, 0, 80, 2223300, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - On Data Set 1 1 - Run Possessed'),
(2223300, 9, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - Possessed - Emote creaks in pain'),
(2223300, 9, 1, 0, 0, 0, 100, 0, 0, 0, 0, 0, 45, 1, 1, 0, 0, 0, 0, 19, 22232, 40, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - Possessed - Set Data 1 1 Grishna Arakkoa (despawns in 4 s)'),
(2223300, 9, 2, 0, 0, 0, 100, 0, 4000, 4000, 0, 0, 99, 3, 0, 0, 0, 0, 0, 20, 185185, 20, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - Possessed - Grishnath Orb Despawn'),
(2223300, 9, 3, 0, 0, 0, 100, 0, 0, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 19, 22246, 20, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - Possessed - Despawn Particle Bunny'),
(2223300, 9, 4, 0, 0, 0, 100, 0, 0, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 19, 22240, 20, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - Possessed - Despawn Channel Bunny'),
(2223300, 9, 5, 0, 0, 0, 100, 0, 0, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Unsuspecting Leafbeard - Possessed - Despawn');

SELECT 'memory_statics_left' AS `check`, (SELECT COUNT(*) FROM `creature` WHERE `id` IN (22232, 22233, 22235, 22240, 22246)) + (SELECT COUNT(*) FROM `gameobject` WHERE `id` = 185185) AS `n`;
