-- Vision of the Dead 10252 (Four, 2026-12-17): every Aged Clefthoof (17133) lies dead, so the quest's
-- Aged Clefthoof Blubber 28668 can't be farmed.
-- The template carries the sniffed corpse state (unit_flags STUNNED 0x40000 + 0x20000000, unit_flags2 feign
-- death 0x1; TDB 8.3.7 the same), so every spawn copies it. Wowhead (TBC and retail): Aged Clefthoof are live
-- mobs that share spawns with Living Cyclones around Oshu'gun and drop the blubber; only a few north of
-- there, circled by Greater Windrocs, are corpses.
-- Template back to a live mob; the 9 northern spawns (x > -1300, the windroc spots) keep the corpse state
-- per spawn (creature.unit_flags/unit_flags2 override the template when non-zero) and stay still; the 10
-- Oshu'gun spawns wander 5 yards as in TDB (Wayfarer's 2026_12_17_30 made all 19 still for the corpses).
UPDATE `creature_template` SET `unit_flags`=0, `unit_flags2`=2048 WHERE `entry`=17133;
UPDATE `creature` SET `unit_flags`=537133824, `unit_flags2`=2049, `MovementType`=0, `spawndist`=0
  WHERE `id`=17133 AND `map`=530 AND `position_x` > -1300;
UPDATE `creature` SET `unit_flags`=0, `unit_flags2`=0, `MovementType`=1, `spawndist`=5
  WHERE `id`=17133 AND `map`=530 AND `position_x` <= -1300;
