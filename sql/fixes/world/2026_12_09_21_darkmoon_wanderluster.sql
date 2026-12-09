-- zrbfacore: Darkmoon races, the Wanderluster racer (needs tools/bfa/darkmoon-race.patch)
--
-- Picked at Malle Earnhard or Patti Earnhard (2026_12_09_20 gives them the menu).
-- Its button bar (565, from the Wanderluster aura 179256): Jump To Hazard 153397
-- and Lasso Powerup 152943 go through the racer button script, Danger Zone 152875
-- gets its own script; Cancel Glider 179740 needs none.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (153397, 152943, 152875);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(153397, 'spell_darkmoon_racer_button'),
(152943, 'spell_darkmoon_racer_button'),
(152875, 'spell_darkmoon_wanderluster_danger_zone');
