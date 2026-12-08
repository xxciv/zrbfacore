-- Darkmoon races: Race MiniZeps are racer-only flying hazards (zrbfacore)
--
-- From Four, 2026-12-08 (retail Big Race video): the Race MiniZeps (76016) fly around the course
-- and fire at racers who come too close; they are not there outside a race. Ours stood around all
-- the time as friendly (faction 35) zeppelins with an empty SmartAI and fell to the ground.
--
-- The hit itself is in darkmoon-race.patch (shot visual + 1.5 s stun, Jump To Banner protects).
-- Here:
--   * Event - AO - Invis to Non-Racers (179303), as the other course bunnies: only racers see them
--   * faction 7 (neutral, yellow name as in the video), not attackable (IMMUNE_TO_PC|IMMUNE_TO_NPC)
--   * InhabitType 4 (air) so they stay at their spawn height, AIName '' (no script rows)
--   * all 19 spawns drift around their spot (random movement, 6 yd)

UPDATE `creature_template` SET `faction`=7, `unit_flags`=`unit_flags`|0x300, `InhabitType`=4, `AIName`=''
WHERE `entry`=76016;

DELETE FROM `creature_template_addon` WHERE `entry`=76016;
INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(76016, 0, 0, 0, 1, 0, 0, 0, 0, 0, '179303');

UPDATE `creature` SET `MovementType`=1, `spawndist`=6 WHERE `id`=76016;
