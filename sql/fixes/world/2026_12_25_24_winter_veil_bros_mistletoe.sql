-- Feast of Winter Veil: Bros. Before Ho Ho Ho's. Mistletoe (21519, spell 26004, "target ally") failed on
-- Brother Kristoff with "Invalid target" / "Out of Range" (Four, 2026-12-25), but worked on a Stormwind guard.
-- Cause: Unit::_IsValidAssistTarget lets a player assist a creature that is not PvP-flagged only when the
-- creature's type_flags carry CAN_ASSIST (0x1000) or TREAT_AS_RAID_UNIT. Guards are PvP-flagged by their
-- faction; the Brothers are not, and only Brother Keltan (31261) has CAN_ASSIST (TDB 8.3.7 is the same), so
-- every other Brother refused the Mistletoe. The achievement criteria (type 110, cast 26004 on the Brother)
-- were fine. Now every Brother the achievements ask for gets CAN_ASSIST (both factions' versions).
--   739 Nimetz, 927 Wilhelm, 1351 Cassius, 1444 Kristoff, 5484 Benjamin, 5489 Joshua, 8140 Karman,
--   12336 Crowley (Alliance); 5661 Malach, 26044 Durkot Wolfbrother (Horde). 31261 Keltan already has it.
UPDATE `creature_template` SET `type_flags` = `type_flags` | 0x1000
WHERE `entry` IN (739, 927, 1351, 1444, 5484, 5489, 5661, 8140, 12336, 26044);
