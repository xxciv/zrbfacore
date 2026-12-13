-- The Big Bone Worm 10930: bind the Big Bone Worm Fumper spell 39246 to the core script added by
-- tools/bfa/big-bone-worm-fumping.patch (1 in 3 Hai'shulud, else two Sand Gnomes or two Mature
-- Bone Sifters, summoned at the dead Decrepit Clefthoof the Fumper is used on).
-- The permanent Hai'shulud and the 10 permanent Mature Bone Sifters stay until Four confirms the
-- summons in game.
DELETE FROM `spell_script_names` WHERE `spell_id`=39246 AND `ScriptName`='spell_q10930_big_bone_worm_fumping';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(39246,'spell_q10930_big_bone_worm_fumping');
