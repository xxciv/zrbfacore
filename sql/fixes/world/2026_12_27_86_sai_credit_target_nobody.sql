-- Game-wide: SAI quest credit rows (action 33 kill credit) that give the credit to target type 0, which is nobody,
-- so the quest step never counts. TDB 8.3.7 has the same rows with target 7 (the player who triggered it).
-- Found from Surveying the Ruins (Netherstorm; its three rows are fixed in 2026_12_27_85 on PR #161).
-- Destroying the Altars (13119): our altar rows also listened for the wrong spell (57853 Master Summoner's Staff);
-- TDB listens for Destroy Altar 57852.
-- Left alone: Innkeeper Gryshka 6929 and Eye of Dominion 193058 (a working TDB copy of the row already exists next
-- to the blank one), and 14 scripts with no TDB row to compare.
UPDATE `smart_scripts` SET `target_type`=7 WHERE `source_type`=0 AND `action_type`=33 AND `target_type`=0 AND `entryorguid` IN
  (40188,16847,18161,18162,18305,18306,18307,23957,23972,26468,26469,26470,30742,30744,30745,30950,25882);
UPDATE `smart_scripts` SET `event_param1`=57852 WHERE `source_type`=0 AND `event_type`=8 AND `event_param1`=57853 AND `action_type`=33 AND `entryorguid` IN (30742,30744,30745,30950);

SELECT 'credit_target_nobody' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `action_type`=33 AND `target_type`=0 AND `entryorguid` IN
    (40188,16847,18161,18162,18305,18306,18307,23957,23972,26468,26469,26470,30742,30744,30745,30950,25882)) AS `rows_left`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `event_param1`=57852 AND `entryorguid` IN (30742,30744,30745,30950)) AS `altar_rows_on_destroy_altar`;
