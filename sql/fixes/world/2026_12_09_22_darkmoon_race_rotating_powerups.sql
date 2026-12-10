-- zrbfacore: Darkmoon races, rotating powerups (needs tools/bfa/darkmoon-race.patch)
--
-- Powerup Bunny (Rotating) BlinkRocketJump (75063, 26 spawns) showed an empty pad: its
-- visual (151031) has no model. The script cycles it through the Blink, Rocket and Jump
-- visuals every 2 s and gives the one it shows. SmartAI had no rows for it.
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_darkmoon_race_rotating_powerup' WHERE `entry`=75063;
