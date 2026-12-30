-- World-wide: SmartAI "move to position" rows (action 69) that hold an absolute map position but target Self (1).
-- In HavenCore a Self target makes MOVE_TO_POS add target_x/y/z to the NPC's OWN position as an offset, so the
-- NPC walks to (its x + map x, its y + map y, ...) and wanders off through the terrain, further on every repeat.
-- Found on Grom'tor, Son of Oronok 21291 (Shadowmoon Valley): his talk with the Coilskar Commander sent him into
-- the mountains. These rows become target Position (8), which moves to target_x/y/z as written (TDB intent).
-- Only rows with a coordinate beyond 50 yd are touched (real small offsets stay). Safe to run twice.
UPDATE `smart_scripts` SET `target_type`=8 WHERE `action_type`=69 AND `target_type`=1 AND (ABS(`target_x`)>50 OR ABS(`target_y`)>50);
SELECT COUNT(*) AS `self_moves_with_map_coords` FROM `smart_scripts` WHERE `action_type`=69 AND `target_type`=1 AND (ABS(`target_x`)>50 OR ABS(`target_y`)>50);
SELECT `target_type` AS `gromtor_move_target` FROM `smart_scripts` WHERE `entryorguid`=2129100 AND `source_type`=9 AND `id`=1;
