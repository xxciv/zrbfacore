-- Planting the Banner 10518 (Four, 2026-12-18): using the Bladespire Clan Banner (spell 36532, event 13666) on the
-- Northmaul Tower showed no banner. The event's "respawn gameobject" step points at TDB's guid 28288, which in our
-- dump is a Northrend Goldclover; our Bladespire Clan Banner 184713 on the tower is guid 70179 (same spot, hidden
-- until the event shows it). The ogre waves and Gurn Grubnosh (helm, at about 3 minutes) were summoned either way.
UPDATE `event_scripts` SET `datalong`=70179 WHERE `id`=13666 AND `command`=9 AND `datalong`=28288;
-- Same mismatch elsewhere (scan of event_scripts respawn steps vs TDB 8.3.7, matched by entry and spot):
-- event 21076 (Icecrown, Sword in the Back 194352): TDB guid 67923 is a Karazhan chair here; ours is 16031.
UPDATE `event_scripts` SET `datalong`=16031 WHERE `id`=21076 AND `command`=9 AND `datalong`=67923;
