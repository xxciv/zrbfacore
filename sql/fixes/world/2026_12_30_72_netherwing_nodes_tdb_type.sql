-- Netherwing Ledge, Shadowmoon Valley: Nethercite Deposit 185877 and Netherdust Bush 185881 (Four's choice 2026-12-30:
-- node and glow always visible together). Ours were 8.x type 50 gathering nodes, which the 8.3.7 client fades out for
-- players without the profession while their glow (linked trap 185878) stays. TDB 8.3.7 has both as type 3 chests
-- (consumable, restock 1/1, linkedTrap 185878), which every client shows, with "Requires Mining / Herbalism".
-- Now TDB's layout; our 8.x locks (2864 / 2856, Outland Mining / Herbalism) and loot kept. Safe to run twice.

UPDATE `gameobject_template` SET `type`=3, `Data2`=0, `Data3`=1, `Data4`=1, `Data5`=1, `Data6`=0, `Data7`=185878, `Data8`=0, `Data9`=0, `Data10`=0, `Data11`=0, `Data12`=0, `Data13`=0, `Data14`=0, `Data15`=0, `Data16`=0, `Data17`=0, `Data18`=0, `Data19`=0, `Data20`=0, `Data21`=0, `Data22`=0, `Data23`=0, `Data24`=0, `Data25`=0, `Data26`=0, `Data27`=0, `Data28`=0, `Data29`=0, `Data30`=0, `Data31`=0, `Data32`=0, `Data33`=0 WHERE `entry` IN (185877,185881);

SELECT 'nodes' AS `check`,
 (SELECT COUNT(*) FROM `gameobject_template` WHERE `entry` IN (185877,185881) AND `type`=3 AND `Data7`=185878 AND `Data3`=1) AS `chest_nodes_2`;
