-- Fire At Will! (10911): a second Death's Door Fel Cannon (51612, guid 307788, dump-only, TDB 8.3.7 has no 51612 spawn)
-- stood inside the south cannon 22443 (guid 92095, same x/y, 1 yd lower). Naturalized Ammunition (39219, charm)
-- only takes 22443 (condition 13 / 51 entry 22443), so after charming it the stacked copy kept attacking the player.
-- Remove the stacked copy. No script, condition, formation, pool, event or loot uses 51612 / guid 307788.
DELETE FROM creature_addon WHERE guid=307788;
DELETE FROM creature WHERE guid=307788 AND id=51612;

SELECT id, COUNT(*) AS spawns FROM creature WHERE id IN (22443,51612) GROUP BY id;
