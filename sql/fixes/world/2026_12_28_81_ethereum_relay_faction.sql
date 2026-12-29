-- Ethereum Relay 20619 (Potential for Brain Damage = High 10385, Netherstorm): our dump gave the invisible relays
-- faction 7, the same as Void Waste 20778, so fighting Void Waste (Electro-Shock Goodness!) pulled nearby relays in
-- to assist, and players without Ethereum Essence could not see or hit them. TDB faction 1821 (neutral, its own
-- faction), as the wiki's neutral "Combat" relay: no longer helps the slimes, still attackable once seen.
UPDATE `creature_template` SET `faction`=1821 WHERE `entry`=20619;

SELECT 'ethereum_relay' AS `check`, `faction` FROM `creature_template` WHERE `entry`=20619;
