-- Outland final sweep: standing NPCs sunk into the ground (same method as 2026_12_29_30_smv_sunken_spawns.sql).
-- The zone reviews took TDB 8.3.7's height, which for these spawns is 0.4-1.1 yd lower than the raw dump and AzerothCore.
-- Scope: standing spawns (MovementType 0, not fly-only, not triggers) in Hellfire, Zangarmarsh, Nagrand, Terokkar,
-- Shattrath, Blade's Edge, Netherstorm and Shadowmoon whose AzerothCore copy (same entry within 2 yd) is higher; each
-- takes AzerothCore's height. Shadowmoon was done on 12-29; Hellfire, Zangarmarsh, Terokkar and Shattrath had none.
-- Safe to run twice (plain UPDATE by guid + entry).

UPDATE `creature` SET `position_z`=51.8509 WHERE `guid`=92059 AND `id`=21233; -- Legion Fel Cannon, Nagrand, +0.94 yd
UPDATE `creature` SET `position_z`=50.7381 WHERE `guid`=92060 AND `id`=21233; -- Legion Fel Cannon, Nagrand, +0.8 yd
UPDATE `creature` SET `position_z`=71.3261 WHERE `guid`=92061 AND `id`=21233; -- Legion Fel Cannon, Nagrand, +0.82 yd
UPDATE `creature` SET `position_z`=73.8603 WHERE `guid`=92062 AND `id`=21233; -- Legion Fel Cannon, Nagrand, +0.44 yd
UPDATE `creature` SET `position_z`=72.6992 WHERE `guid`=92063 AND `id`=21233; -- Legion Fel Cannon, Nagrand, +0.53 yd
UPDATE `creature` SET `position_z`=170.851 WHERE `guid`=83719 AND `id`=22311; -- Raging Fire-Soul, Nagrand, +0.47 yd
UPDATE `creature` SET `position_z`=366.841 WHERE `guid`=82764 AND `id`=19973; -- Abyssal Flamebringer, Blade's Edge, +1.04 yd
UPDATE `creature` SET `position_z`=267.222 WHERE `guid`=82906 AND `id`=22282; -- Witness of Doom, Blade's Edge, +0.77 yd
UPDATE `creature` SET `position_z`=267.648 WHERE `guid`=82922 AND `id`=22282; -- Witness of Doom, Blade's Edge, +0.64 yd
UPDATE `creature` SET `position_z`=366.684 WHERE `guid`=82692 AND `id`=22254; -- Wrath Corruptor, Blade's Edge, +1.02 yd
UPDATE `creature` SET `position_z`=171.872 WHERE `guid`=92043 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.91 yd
UPDATE `creature` SET `position_z`=169.057 WHERE `guid`=92044 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.98 yd
UPDATE `creature` SET `position_z`=158.319 WHERE `guid`=92045 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.94 yd
UPDATE `creature` SET `position_z`=155.445 WHERE `guid`=92047 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.59 yd
UPDATE `creature` SET `position_z`=155.323 WHERE `guid`=92048 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.83 yd
UPDATE `creature` SET `position_z`=154.737 WHERE `guid`=92049 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.92 yd
UPDATE `creature` SET `position_z`=168.857 WHERE `guid`=92050 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.94 yd
UPDATE `creature` SET `position_z`=193.491 WHERE `guid`=92051 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +1.09 yd
UPDATE `creature` SET `position_z`=155.863 WHERE `guid`=92052 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +1.03 yd
UPDATE `creature` SET `position_z`=166.52 WHERE `guid`=92053 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.48 yd
UPDATE `creature` SET `position_z`=168.731 WHERE `guid`=92054 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.88 yd
UPDATE `creature` SET `position_z`=152.303 WHERE `guid`=92055 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.99 yd
UPDATE `creature` SET `position_z`=154.908 WHERE `guid`=92056 AND `id`=21233; -- Legion Fel Cannon, Netherstorm, +0.89 yd
UPDATE `creature` SET `position_z`=89.9267 WHERE `guid`=735404156 AND `id`=18866; -- Mageslayer, Netherstorm, +0.83 yd
UPDATE `creature` SET `position_z`=146.137 WHERE `guid`=83779 AND `id`=18852; -- Sunfury Warp-Engineer, Netherstorm, +0.43 yd

SELECT COUNT(*) AS `raised` FROM `creature` c JOIN (
  SELECT 92059 AS g, 51.8509 AS z
  UNION ALL SELECT 92060 AS g, 50.7381 AS z
  UNION ALL SELECT 92061 AS g, 71.3261 AS z
  UNION ALL SELECT 92062 AS g, 73.8603 AS z
  UNION ALL SELECT 92063 AS g, 72.6992 AS z
  UNION ALL SELECT 83719 AS g, 170.851 AS z
  UNION ALL SELECT 82764 AS g, 366.841 AS z
  UNION ALL SELECT 82906 AS g, 267.222 AS z
  UNION ALL SELECT 82922 AS g, 267.648 AS z
  UNION ALL SELECT 82692 AS g, 366.684 AS z
  UNION ALL SELECT 92043 AS g, 171.872 AS z
  UNION ALL SELECT 92044 AS g, 169.057 AS z
  UNION ALL SELECT 92045 AS g, 158.319 AS z
  UNION ALL SELECT 92047 AS g, 155.445 AS z
  UNION ALL SELECT 92048 AS g, 155.323 AS z
  UNION ALL SELECT 92049 AS g, 154.737 AS z
  UNION ALL SELECT 92050 AS g, 168.857 AS z
  UNION ALL SELECT 92051 AS g, 193.491 AS z
  UNION ALL SELECT 92052 AS g, 155.863 AS z
  UNION ALL SELECT 92053 AS g, 166.52 AS z
  UNION ALL SELECT 92054 AS g, 168.731 AS z
  UNION ALL SELECT 92055 AS g, 152.303 AS z
  UNION ALL SELECT 92056 AS g, 154.908 AS z
  UNION ALL SELECT 735404156 AS g, 89.9267 AS z
  UNION ALL SELECT 83779 AS g, 146.137 AS z
) t ON c.`guid`=t.g AND ABS(c.`position_z`-t.z)<0.01;
