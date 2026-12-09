-- zrbfacore: Darkmoon races, the Rocketeer racer (needs tools/bfa/darkmoon-race.patch)
--
-- 1. Malle Earnhard (74056) and Patti Earnhard (90473) keep their race quests
-- and get a gossip menu to pick the racer for your next race (Racing Strider
-- or Rocketeer). Walking over a pitstop pad at the start banners (Racing
-- Strider 90148, Rocketeer 89734) picks that racer too.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1, `ScriptName`='npc_darkmoon_race_official' WHERE `entry` IN (74056, 90473);

-- 2. Rocketeer button Boosters (316042): knock forward, parachute, cooldown shown.
DELETE FROM `spell_script_names` WHERE `ScriptName`='spell_darkmoon_rocketeer_boosters';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(316042, 'spell_darkmoon_rocketeer_boosters');
