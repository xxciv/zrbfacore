-- The Cipher of Damnation (10588), follow-up to 2026_12_29_95 / _96 (Four's video, 2026-12-30).
-- My _95 made Oronok and his sons attack Cyrukh the moment each reached his spot on the ledge. At that moment Cyrukh
-- is still walking to his fight spot and immune to NPCs, so the attack fails, the helper evades, and his evade script
-- (TDB: walk "path 2" back to the north end of the altar) sends him away: Oronok stood at -3600.32, 1898.60 when
-- Cyrukh was released, Cyrukh crossed the whole altar to kill him alone, and the sons passed Cyrukh going the other way.
-- Now the three wait on the ledge as in TDB; Cyrukh (with _96) walks up to them, attacks Oronok and calls the sons in.
-- The heal signal and strike-target fixes from _95 stay. Safe to run twice.

UPDATE `smart_scripts` SET `link`=0 WHERE `entryorguid`=21685 AND `source_type`=0 AND `id`=10;
UPDATE `smart_scripts` SET `link`=0 WHERE `entryorguid`=21686 AND `source_type`=0 AND `id`=4;
UPDATE `smart_scripts` SET `link`=0 WHERE `entryorguid`=21687 AND `source_type`=0 AND `id`=4;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=21685 AND `id`=19) OR (`entryorguid`=21686 AND `id`=11) OR (`entryorguid`=21687 AND `id`=15));

SELECT 'oronok' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (21685,21686,21687) AND `action_type`=49 AND `target_param1`=21181) AS `attack_rows_2`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=21685 AND `id`=14 AND `event_param1`=4) AS `heal_on_4_1`;
