-- Blade's Edge: Daggertail Lizards (22255) show themselves when they attack.
-- Their script keeps Phasing Invisibility (32942) up out of combat and nothing ever removed it,
-- so the 7 lizards around Hemathion's second spot (2700, 7237) fought players while invisible.
-- TDB 8.3.7 has no Daggertail Lizard spawns; the dump's 7 stay (no quest uses them), and they now
-- drop the aura on aggro like the Warp Stalkers (18464) do in TDB. The out-of-combat recast puts
-- it back after the fight. Safe to run twice.

DELETE FROM smart_scripts WHERE entryorguid = 22255 AND source_type = 0 AND id = 4;
INSERT INTO smart_scripts (entryorguid, source_type, id, link, event_type, event_phase_mask, event_chance, event_flags,
  event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string,
  action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6,
  target_type, target_param1, target_param2, target_param3, target_x, target_y, target_z, target_o, comment)
VALUES (22255, 0, 4, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, '', 28, 32942, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
  'Daggertail Lizard - On Aggro - Remove Aura Phasing Invisibility');

SELECT COUNT(*) AS lizard_aggro_unhide FROM smart_scripts
WHERE entryorguid = 22255 AND source_type = 0 AND event_type = 4 AND action_type = 28 AND action_param1 = 32942;
