-- NPCs sitting, kneeling or sleeping on nothing (stand states from TDB 8.3.7)
--
-- Found (Four, 2026-12-11): Scryer Retainers (18593) on the Scryer terrace in Shattrath sit in the air
-- (guids 65842, 66070, 66072). The dump's creature_template_addon gives the whole entry stand state 6
-- (sit on a high chair); TDB 8.3.7 has the entry standing and only the one Retainer that has a seat
-- sitting (per-spawn addon). The same mismatch exists on other templates.
--
-- For each template below the stand state (low byte of bytes1) becomes TDB 8.3.7's. Each of our spawns
-- is matched to the TDB spawn of the same entry within 3 yards; where that TDB spawn has its own stand
-- state, our spawn gets it too (an update of its creature_addon, or a new creature_addon row built
-- from the template's). Unmatched spawns that have their own creature_addon keep it.
-- Left alone: dead/feign-death states (quest corpses), C++ scripted NPCs, NPCs whose SmartAI sets the
-- stand state, critters, and Stone Sleepers 3869/3870 and Cromush 47294 (earlier dungeon fixes).
-- Revert: re-import creature_template_addon/creature_addon rows for these entries from the dump.

-- Templates: entry, name, dump state -> TDB state, spawns
-- 3329 Kor'jus: stand -> kneel (1 spawns)
-- 3671 Lady Anacondra: kneel -> stand (1 spawns)
-- 4730 Lelanai: kneel -> stand (1 spawns)
-- 4753 Jartsam: kneel -> stand (1 spawns)
-- 8219 Zul'arek Hatefowler: kneel -> stand (3 spawns)
-- 17146 Kil'sorrow Spellbinder: kneel -> stand (16 spawns)
-- 17520 Gurrag: kneel -> stand (1 spawns)
-- 18207 Murkblood Scavenger: stand -> kneel (26 spawns)
-- 18593 Scryer Retainer: sit (high chair) -> stand (12 spawns)
-- 18853 Sunfury Bloodwarder: sit -> stand (44 spawns)
-- 19027 Stabled Kurenai Lion: sleep -> stand (1 spawns)
-- 19030 Stabled Kurenai Panther: sleep -> stand (1 spawns)
-- 19170 Peasant Refugee: sleep -> stand (15 spawns)
-- 19411 Shattered Hand Warlock: sleep -> stand (13 spawns)
-- 19413 Shattered Hand Mage: sleep -> stand (7 spawns)
-- 19422 Bleeding Hollow Necrolyte: stand -> kneel (18 spawns)
-- 19651 Seasoned Vindicator: sit (high chair) -> stand (4 spawns)
-- 19737 Engineering Crewmember: sit (chair) -> stand (7 spawns)
-- 19792 Eclipsion Centurion: stand -> kneel (33 spawns)
-- 19944 Lashh'an Wing Guard: stand -> sit (chair) (12 spawns)
-- 19948 Bloodmaul Skirmisher: sit -> stand (29 spawns)
-- 19979 Deathforge Technician: sit (chair) -> stand (15 spawns)
-- 19984 Vekh'nir Dreadhawk: stand -> sit (chair) (22 spawns)
-- 19985 Ruuan'ok Cloudgazer: sit (chair) -> stand (4 spawns)
-- 19994 Bloodmaul Warlock: sit -> stand (13 spawns)
-- 20136 Sunfury Researcher: kneel -> stand (22 spawns)
-- 20238 Honor Hold Scout: stand -> kneel (11 spawns)
-- 20330 Bloodmaul Battle Worg: stand -> sleep (11 spawns)
-- 20512 Tormented Soul: kneel -> stand (30 spawns)
-- 20877 Shattrath Refugee: stand -> sit (4 spawns)
-- 21103 Spiritcaller Grakosh: sit -> stand (1 spawns)
-- 21105 Spiritcaller Roxnak: sit -> stand (1 spawns)
-- 21106 Spiritcaller Skrash: sit -> stand (1 spawns)
-- 22112 Karynaku: stand -> sleep (1 spawns)
-- 24477 Syndicate Thief: sleep -> stand (63 spawns)
-- 24929 Crewman Crosswire: stand -> sit (1 spawns)
-- 32973 Dentaria Silverglade: sit (medium chair) -> stand (1 spawns)
-- 39427 Jadi Falaryn: stand -> kneel (1 spawns)
-- 39640 Kristoff Manheim: sit -> stand (3 spawns)
-- 39646 Gar'gol: sit -> stand (1 spawns)
-- 39974 Twilight Inferno Lord: kneel -> stand (14 spawns)
-- 40891 Dranosh'ar Laborer: stand -> kneel (50 spawns)
-- 41122 Frostmane Snowstrider: kneel -> stand (24 spawns)
-- 41181 Kharanos Mountaineer: sit -> stand (19 spawns)
-- 43224 Wounded Mountaineer: kneel -> sit (2 spawns)
-- 46447 Injured Gnome: stand -> sleep (10 spawns)
-- 47395 Injured Miner: sleep -> sit (11 spawns)
-- 68868 Meng Meng: sit -> stand (1 spawns)
-- 68869 Luo Luo: stand -> sit (1 spawns)
-- 133271 Highmountain Pathfinder: sit -> stand (1 spawns)

UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `entry` = 3329 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 3671 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 4730 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 4753 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 8219 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 17146 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 17520 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `entry` = 18207 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 18593 AND (`bytes1` & 255) = 6;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 18853 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19027 AND (`bytes1` & 255) = 3;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19030 AND (`bytes1` & 255) = 3;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19170 AND (`bytes1` & 255) = 3;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19411 AND (`bytes1` & 255) = 3;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19413 AND (`bytes1` & 255) = 3;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `entry` = 19422 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19651 AND (`bytes1` & 255) = 6;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19737 AND (`bytes1` & 255) = 2;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `entry` = 19792 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 2 WHERE `entry` = 19944 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19948 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19979 AND (`bytes1` & 255) = 2;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 2 WHERE `entry` = 19984 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19985 AND (`bytes1` & 255) = 2;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 19994 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 20136 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `entry` = 20238 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `entry` = 20330 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 20512 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `entry` = 20877 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 21103 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 21105 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 21106 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `entry` = 22112 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 24477 AND (`bytes1` & 255) = 3;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `entry` = 24929 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 32973 AND (`bytes1` & 255) = 5;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `entry` = 39427 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 39640 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 39646 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 39974 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `entry` = 40891 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 41122 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 41181 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `entry` = 43224 AND (`bytes1` & 255) = 8;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `entry` = 46447 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `entry` = 47395 AND (`bytes1` & 255) = 3;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 68868 AND (`bytes1` & 255) = 1;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `entry` = 68869 AND (`bytes1` & 255) = 0;
UPDATE `creature_template_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `entry` = 133271 AND (`bytes1` & 255) = 1;

-- Spawns with their own creature_addon that TDB has in another stand state
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 58968; -- Bleeding Hollow Necrolyte
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 69768; -- Murkblood Scavenger
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 69834; -- Murkblood Scavenger
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 74489; -- Gurrag
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 161236; -- Syndicate Thief
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 167814; -- Kharanos Mountaineer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 167955; -- Kharanos Mountaineer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 168292; -- Frostmane Snowstrider
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 168621; -- Frostmane Snowstrider
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `guid` = 168967; -- Injured Gnome
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `guid` = 168985; -- Injured Gnome
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `guid` = 169019; -- Injured Gnome
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `guid` = 169020; -- Injured Gnome
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 3 WHERE `guid` = 169021; -- Injured Gnome
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `guid` = 169492; -- Injured Miner
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `guid` = 169588; -- Injured Miner
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 1 WHERE `guid` = 169590; -- Injured Miner
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 204632; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 250685; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 250686; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 250738; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 250739; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 250744; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 250760; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 250768; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 250770; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 250773; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 8 WHERE `guid` = 250821; -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 285088; -- Twilight Inferno Lord
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 326279; -- Lady Anacondra
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 280007808; -- Syndicate Thief
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 280007812; -- Syndicate Thief
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 280007825; -- Syndicate Thief
UPDATE `creature_addon` SET `bytes1` = (`bytes1` & ~255) | 0 WHERE `guid` = 280007827; -- Syndicate Thief

-- Spawns TDB has in a stand state other than the (new) template's
INSERT IGNORE INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
-- Sunfury Researcher
(57785, 0, 0, 8, 1, 0, 0, 0, 0, 0, NULL),
-- Tormented Soul
(57806, 0, 0, 3, 1, 0, 0, 0, 0, 0, NULL),
-- Tormented Soul
(57828, 0, 0, 8, 1, 0, 0, 0, 0, 0, NULL),
-- Tormented Soul
(57831, 0, 0, 8, 1, 0, 0, 0, 0, 0, NULL),
-- Tormented Soul
(57832, 0, 0, 8, 1, 0, 0, 0, 0, 0, NULL),
-- Tormented Soul
(57866, 0, 0, 3, 1, 0, 0, 0, 0, 0, NULL),
-- Honor Hold Scout
(58689, 0, 0, 0, 257, 0, 0, 0, 0, 0, NULL),
-- Honor Hold Scout
(58692, 0, 0, 0, 257, 0, 0, 0, 0, 0, NULL),
-- Bleeding Hollow Necrolyte
(58970, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Bleeding Hollow Necrolyte
(58978, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Bleeding Hollow Necrolyte
(58993, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Bleeding Hollow Necrolyte
(58999, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Bleeding Hollow Necrolyte
(59008, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Bleeding Hollow Necrolyte
(59020, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Bleeding Hollow Necrolyte
(59023, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Shattered Hand Warlock
(59311, 0, 0, 1, 1, 0, 0, 0, 0, 0, '13787'),
-- Honor Hold Scout
(59481, 0, 0, 0, 257, 0, 0, 0, 0, 0, NULL),
-- Honor Hold Scout
(59483, 0, 0, 0, 257, 0, 0, 0, 0, 0, NULL),
-- Honor Hold Scout
(59485, 0, 0, 0, 257, 0, 0, 0, 0, 0, NULL),
-- Honor Hold Scout
(59494, 0, 0, 0, 257, 0, 0, 0, 0, 0, NULL),
-- Shattered Hand Mage
(59608, 0, 0, 8, 1, 0, 0, 0, 0, 0, NULL),
-- Ruuan'ok Cloudgazer
(60657, 0, 0, 2, 1, 0, 0, 0, 0, 0, '12550'),
-- Deathforge Technician
(61048, 0, 0, 2, 1, 0, 0, 0, 0, 0, NULL),
-- Deathforge Technician
(61061, 0, 0, 2, 1, 0, 0, 0, 0, 0, NULL),
-- Ruuan'ok Cloudgazer
(61838, 0, 0, 2, 1, 0, 0, 0, 0, 0, '12550'),
-- Shattrath Refugee
(76640, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Shattrath Refugee
(76643, 0, 0, 0, 1, 0, 0, 0, 0, 0, NULL),
-- Sunfury Bloodwarder
(83930, 0, 0, 1, 1, 0, 0, 0, 0, 0, NULL),
-- Sunfury Bloodwarder
(83936, 0, 0, 1, 1, 0, 0, 0, 0, 0, NULL),
-- Sunfury Bloodwarder
(83945, 0, 0, 1, 1, 0, 0, 0, 0, 0, NULL),
-- Sunfury Bloodwarder
(83964, 0, 0, 1, 1, 0, 0, 0, 0, 0, NULL),
-- Sunfury Bloodwarder
(83971, 0, 0, 1, 1, 0, 0, 0, 0, 0, NULL),
-- Sunfury Bloodwarder
(83972, 0, 0, 1, 1, 0, 0, 0, 0, 0, NULL),
-- Dranosh'ar Laborer
(250690, 0, 0, 0, 257, 0, 0, 0, 0, 0, NULL);

SELECT COUNT(*) AS `templates_not_tdb` FROM `creature_template_addon` WHERE (`entry` = 3329 AND (`bytes1` & 255) <> 8) OR (`entry` = 3671 AND (`bytes1` & 255) <> 0) OR (`entry` = 4730 AND (`bytes1` & 255) <> 0) OR (`entry` = 4753 AND (`bytes1` & 255) <> 0) OR (`entry` = 8219 AND (`bytes1` & 255) <> 0) OR (`entry` = 17146 AND (`bytes1` & 255) <> 0) OR (`entry` = 17520 AND (`bytes1` & 255) <> 0) OR (`entry` = 18207 AND (`bytes1` & 255) <> 8) OR (`entry` = 18593 AND (`bytes1` & 255) <> 0) OR (`entry` = 18853 AND (`bytes1` & 255) <> 0) OR (`entry` = 19027 AND (`bytes1` & 255) <> 0) OR (`entry` = 19030 AND (`bytes1` & 255) <> 0) OR (`entry` = 19170 AND (`bytes1` & 255) <> 0) OR (`entry` = 19411 AND (`bytes1` & 255) <> 0) OR (`entry` = 19413 AND (`bytes1` & 255) <> 0) OR (`entry` = 19422 AND (`bytes1` & 255) <> 8) OR (`entry` = 19651 AND (`bytes1` & 255) <> 0) OR (`entry` = 19737 AND (`bytes1` & 255) <> 0) OR (`entry` = 19792 AND (`bytes1` & 255) <> 8) OR (`entry` = 19944 AND (`bytes1` & 255) <> 2) OR (`entry` = 19948 AND (`bytes1` & 255) <> 0) OR (`entry` = 19979 AND (`bytes1` & 255) <> 0) OR (`entry` = 19984 AND (`bytes1` & 255) <> 2) OR (`entry` = 19985 AND (`bytes1` & 255) <> 0) OR (`entry` = 19994 AND (`bytes1` & 255) <> 0) OR (`entry` = 20136 AND (`bytes1` & 255) <> 0) OR (`entry` = 20238 AND (`bytes1` & 255) <> 8) OR (`entry` = 20330 AND (`bytes1` & 255) <> 3) OR (`entry` = 20512 AND (`bytes1` & 255) <> 0) OR (`entry` = 20877 AND (`bytes1` & 255) <> 1) OR (`entry` = 21103 AND (`bytes1` & 255) <> 0) OR (`entry` = 21105 AND (`bytes1` & 255) <> 0) OR (`entry` = 21106 AND (`bytes1` & 255) <> 0) OR (`entry` = 22112 AND (`bytes1` & 255) <> 3) OR (`entry` = 24477 AND (`bytes1` & 255) <> 0) OR (`entry` = 24929 AND (`bytes1` & 255) <> 1) OR (`entry` = 32973 AND (`bytes1` & 255) <> 0) OR (`entry` = 39427 AND (`bytes1` & 255) <> 8) OR (`entry` = 39640 AND (`bytes1` & 255) <> 0) OR (`entry` = 39646 AND (`bytes1` & 255) <> 0) OR (`entry` = 39974 AND (`bytes1` & 255) <> 0) OR (`entry` = 40891 AND (`bytes1` & 255) <> 8) OR (`entry` = 41122 AND (`bytes1` & 255) <> 0) OR (`entry` = 41181 AND (`bytes1` & 255) <> 0) OR (`entry` = 43224 AND (`bytes1` & 255) <> 1) OR (`entry` = 46447 AND (`bytes1` & 255) <> 3) OR (`entry` = 47395 AND (`bytes1` & 255) <> 1) OR (`entry` = 68868 AND (`bytes1` & 255) <> 0) OR (`entry` = 68869 AND (`bytes1` & 255) <> 1) OR (`entry` = 133271 AND (`bytes1` & 255) <> 0);
SELECT `guid`, `bytes1` & 255 AS `retainer_state` FROM `creature_addon` WHERE `guid` IN (65842, 66070, 66072, 57267);
SELECT `bytes1` & 255 AS `retainer_template_state` FROM `creature_template_addon` WHERE `entry` = 18593;
