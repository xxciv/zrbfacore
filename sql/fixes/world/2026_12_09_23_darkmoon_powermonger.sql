-- zrbfacore: Darkmoon races, the Powermonger racer (needs tools/bfa/darkmoon-race.patch)
--
-- Picked at Malle Earnhard or Patti Earnhard (2026_12_09_20 gives them the menu).
-- Its button bar (563, from the Powermonger aura 179251): Jump To Powerup 152725,
-- Battery 153026, Overwrite 152985 and Summon Aggrobots 153503 go through the racer
-- button script.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (152725, 153026, 152985, 153503);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(152725, 'spell_darkmoon_racer_button'),
(153026, 'spell_darkmoon_racer_button'),
(152985, 'spell_darkmoon_racer_button'),
(153503, 'spell_darkmoon_racer_button');
