-- Ammen Vale Training Dummy 44703: Frost Nova 26968 / Your First Lesson 26958 never gave
-- Spell Practice Credit 44175. The template used the generic npc_training_dummy script,
-- which gives no credit (TDB 8.3.7 has the same gap). Use the start-zone dummy script that
-- the Northshire dummy 44548 already uses: its SpellHit credits 44175 for Frost Nova 122,
-- Charge 100, Shadow Word: Pain, Eviscerate, Corruption and others.
-- Immunity mask back to TDB 8.3.7 (32) so the root part of Frost Nova cannot make the
-- whole spell miss as immune.
UPDATE `creature_template` SET `ScriptName`='npc_training_dummy_start_zones', `mechanic_immune_mask`=32 WHERE `entry`=44703;
