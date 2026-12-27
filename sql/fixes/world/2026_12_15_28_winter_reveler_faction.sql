-- World fixes: Winter Revelers could be attacked (2026-12-15)
-- Found (Four, 2026-12-15, screenshot): Winter Reveler (15760), the inn NPCs you /kiss for Mistletoe, Fresh Holly
-- and Handfuls of Snowflakes, showed a yellow name and an attack cursor. Our dump has faction 775 (neutral,
-- attackable); TDB 8.3.7 has 35 (friendly to everyone), like every other Winter Reveler entry.
-- Safe to run twice.

UPDATE `creature_template` SET `faction`=35 WHERE `entry`=15760;
