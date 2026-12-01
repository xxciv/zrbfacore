-- Wandering Isle, Singing Pools: the invisible Exit Poles (57626) set a player down on the shore.
-- Needs tools/bfa/wandering-isle-exit-poles.patch (npc_singing_pools_exit_pole). Leaving a balance pole
-- next to the shore puts you on the nearest Exit Pole, which drops you on the bank 1.5 s later,
-- instead of in the frog pool. The template had AIName SmartAI with no smart_scripts rows.
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_singing_pools_exit_pole' WHERE `entry`=57626;

SELECT `entry`, `ScriptName` FROM `creature_template` WHERE `entry`=57626;
