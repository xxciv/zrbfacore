-- Surveying the Ruins (10335): placing the Surveying Marker hits the right bunny, but no credit. The dump's spellhit
-- rows on the three survey points give the kill credit to target type 0 (nobody); TDB 8.3.7 gives it to the
-- invoker (7). Also TDB's trigger flags on the three bunnies (two of them were plain targetable NPCs).
UPDATE `smart_scripts` SET `target_type`=7 WHERE `entryorguid` IN (20473,20475,20476) AND `source_type`=0 AND `id`=0 AND `event_type`=8 AND `action_type`=33;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=33555200 WHERE `entry` IN (20473,20475,20476);

SELECT 'surveying_the_ruins' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (20473,20475,20476) AND `source_type`=0 AND `action_type`=33 AND `target_type`=7) AS `credit_to_player_rows`;
