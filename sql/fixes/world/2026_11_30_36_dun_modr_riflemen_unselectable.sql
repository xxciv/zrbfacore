-- World fixes: the dead Twilight Riflemen at Dun Modr can no longer be selected or attacked (2026-11-30)
-- Four (after 2026_11_27_32): "Dun Modr bodies are dead, but still selectable and attackable."
-- Found: Permanent Feign Death (29266) only changes the look. The template still had unit_flags 512 and its
--   SmartAI (Shoot 6660, flee at 15%), so the bodies could be targeted and fought. TDB 8.3.7 gives the template the
--   feign-death flag (unit_flags2 0x1) and no AI. All 15 spawns are the bodies at the camp; no quest, summon or
--   script uses 42155 (checked 2026-11-27 and again 2026-11-30).
-- Changed: unit_flags 0x100 + 0x200 (immune to players and NPCs) + 0x2000000 (not selectable) = 33555200,
--   unit_flags2 2049 (TDB, feign death), AI and its two rows removed. The aura from 2026_11_27_32 stays.
-- Safe to run twice.

DELETE FROM `smart_scripts` WHERE `entryorguid`=42155 AND `source_type`=0;
UPDATE `creature_template` SET `unit_flags`=33555200, `unit_flags2`=2049, `AIName`='' WHERE `entry`=42155;

-- Summary: expect 0 33555200 2049
SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=42155 AND `source_type`=0) AS `sai_rows`,
       `unit_flags`, `unit_flags2` FROM `creature_template` WHERE `entry`=42155;
