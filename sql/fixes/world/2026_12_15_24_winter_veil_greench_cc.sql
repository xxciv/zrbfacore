-- World fixes: The Abominable Greench can be crowd-controlled (Winter Veil, You're a Mean One... 7043) (2026-12-15)
-- Found (Four, 2026-12-15): Gouge and Blind did nothing and he hit hard (Cleave and melee 500-650 on a level 68
-- rogue). His mechanic_immune_mask 617299839 made him immune to stun, incapacitate (Gouge), disorient (Blind),
-- fear, sleep, horror, root, snare, silence, disarm, freeze, distract and daze as well as the usual boss set.
-- Now he keeps only charm, grip, polymorph, banish, shackle, turn and sap (mask bit n-1 = mechanic n:
-- 1,6,17,18,20,23,30). Stuns still diminish on him as on any NPC (stun returns are shared by all targets).
-- DamageModifier 3.25 -> 2.75 (about 15% less). Health unchanged (HealthModifier 10).
-- Safe to run twice.

UPDATE `creature_template` SET `mechanic_immune_mask`=541786145, `DamageModifier`=2.75 WHERE `entry`=54499;
