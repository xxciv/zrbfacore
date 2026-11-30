-- World fixes: the Wandering Isle, endless Shus and frogs on the balance poles (2026-11-30)
-- Four, on a Pandaren at the Singing Pools: "Getting chased around by Shu's. They continue to spawn by the dozens.
-- They're slowing down the game" ("after i touched a lake/water curse"; .unaura all didn't stop it), and "Able to jump
-- from pole to pole as a frog. Able to fight Tushui Monks as a frog."
-- Found:
--   * Old Man Liang (55020, three spawns: Singing Pools, Pool of Reflection, Liang's Retreat) had a dump SmartAI that every
--     second, for every player near him, casts Summon Spirit of Water (103538, a new Shu 55213 each time) and adds and
--     at once removes Blessing of the Water Strider (116571). Its rows say "(condition)" but no condition exists, so it
--     ran for everyone all the time. TDB 8.3.7 and 12.1 give Liang no script at all: the Shu quests work from Shu's own
--     gossip (55556) and the playing Shu at the Pool of Reflection (65493, C++), and the Water Strider comes from
--     spell_area at the Pool of Reflection.
--   * Two more copies of that script were keyed on guids 244755 and 244788 from another database: in ours 244755 is a
--     creature in Kalimdor, which ran it there.
--   * Balance poles have two click spells: Ride Vehicle (102717) is refused while you have Curse of the Frog (102938),
--     but Stand On Balance Pole (130074) had no such condition, so a frog could board and fight from the poles.
--   * The Singing Pools / Pool of Reflection spell_area rows lacked the auto-remove flag TDB has (flags 1, TDB 3).
-- Changed: Liang's script removed (AIName as TDB), the two guid copies removed, 130074 refused to frogs like 102717,
-- spell_area flags 3 as TDB. Summoned Shus already following you go away when you log out or after the restart.
-- Not changed: the pole and curse C++ (npc_balance_pole, at_singing_pools_transform), the Shu quest scripts.
-- Safe to run twice.

DELETE FROM `smart_scripts` WHERE `entryorguid`=55020 AND `source_type`=0;
UPDATE `creature_template` SET `AIName`='' WHERE `entry`=55020;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-244755,-244788) AND `source_type`=0;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup` IN (54993,57431,55083) AND `SourceEntry`=130074;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(18,54993,130074,0,0,1,0,102938,0,0,1,0,0,'','Stand On Balance Pole only without Curse of the Frog'),
(18,57431,130074,0,0,1,0,102938,0,0,1,0,0,'','Stand On Balance Pole only without Curse of the Frog'),
(18,55083,130074,0,0,1,0,102938,0,0,1,0,0,'','Stand On Balance Pole only without Curse of the Frog');

UPDATE `spell_area` SET `flags`=3 WHERE `spell` IN (102871,102875,116571,128574) AND `area` IN (5826,5862);

-- Summary: expect 0 Liang rows, 0 guid rows, 3 frog conditions on 130074, 0 spell_area rows without auto-remove
SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (55020,-244755,-244788) AND `source_type`=0) AS `liang_rows`,
       (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceEntry`=130074 AND `ConditionValue1`=102938) AS `pole_frog_conditions`,
       (SELECT COUNT(*) FROM `spell_area` WHERE `spell` IN (102871,102875,116571,128574) AND `area` IN (5826,5862) AND `flags`<>3) AS `spell_area_left`;
