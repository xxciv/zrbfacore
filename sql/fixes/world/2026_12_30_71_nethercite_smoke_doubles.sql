-- Netherwing Ledge / Netherwing Mines, Shadowmoon Valley: Nethercite Deposit 185877 and Netherdust Bush 185881 (gathering
-- nodes for the Netherwing dailies Nethercite Ore 11018 and Netherdust Pollen 11017). Our templates are 8.x retail
-- (type 50 gathering node, linkedTrap 185878 "Nethercite Smoke Effect"), and the core spawns that linked glow with
-- every node by itself (GameObject::Create). The dump ALSO has 147 static 185878 spawns, one on every node, so each
-- glow was doubled and stayed behind when the node was gathered or despawned. TDB 8.3.7 and AzerothCore spawn no 185878.
-- Removed. Nodes themselves untouched: in 8.3.7 they are only shown to players with Herbalism / Mining, so a player
-- without the profession sees just the node's own glow (retail behaviour). Safe to run twice.

DELETE FROM `gameobject_addon` WHERE `guid` IN (SELECT `guid` FROM `gameobject` WHERE `id`=185878);
DELETE FROM `gameobject` WHERE `id`=185878;

SELECT 'smoke' AS `check`,
 (SELECT COUNT(*) FROM `gameobject` WHERE `id`=185878) AS `static_smoke_0`,
 (SELECT COUNT(*) FROM `gameobject` WHERE `id` IN (185877,185881)) AS `nodes_kept`;
