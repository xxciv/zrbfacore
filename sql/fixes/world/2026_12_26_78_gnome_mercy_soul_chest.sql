-- Herald 2026-12-26: Show Them Gnome Mercy! (10675). Collection of Souls (185033), dropped by
-- Nexus-Prince Razaan 21057, could only be opened with GM mode on. TDB summons it with spell 37957
-- (summon object wild, no owner), which is not in the 8.3.7 client; our replacement SAI row summons it
-- with Razaan as owner, and players can't open an object a creature owns.
-- Needs sai-summon-go-wild.patch: action_param3 1 = summon without owner (ignored by an unpatched core).
UPDATE `smart_scripts` SET `action_param3`=1 WHERE `entryorguid`=21057 AND `source_type`=0 AND `id`=9 AND `action_type`=50 AND `action_param1`=185033;
SELECT 'razaan_chest_wild' AS `check`, COUNT(*) AS n FROM `smart_scripts` WHERE `entryorguid`=21057 AND `source_type`=0 AND `action_type`=50 AND `action_param3`=1;
