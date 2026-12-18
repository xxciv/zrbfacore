-- Follow-up to _70 (Raliq the Drunk CONFIRMED by Four 2026-12-17): the dump's sniffed dynamic flag 0x80 stops
-- the client from talking to / clicking an NPC. 30 more interactable templates (gossip, quest giver or
-- spellclick) carry it where TDB 8.3.7 has dynamicflags 0; they get TDB's 0. The 62 interactable templates
-- that TDB 8.3.7 also gives 0x80 are left as they are.
UPDATE `creature_template` SET `dynamicflags`=0 WHERE `entry` IN
(27881,35229,35627,38306,45344,52383,52399,52649,52749,52766,107962,107964,99784,99783,97130,95272,95259,95403,
99436,99433,99434,133951,139615,132629,133941,123116,127246,141860,134756,131752)
AND `dynamicflags` & 128;
