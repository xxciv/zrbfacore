-- It's a Fel Reaver, But with Heart (10309): the Scrapped Fel Reaver 20243 was invisible. Its template model is the
-- invisible bunny 21072; TDB puts the reaver look on it with the aura Scrapped Fel Reaver Transform 39311 (a server-side
-- spell that turns it into creature 22509's model 19501), and that spell does not exist in the 8.3.7 client. So the
-- player only saw the wrecked-reaver doodad nearby, could not see the real target and could not loot its corpse.
-- Give it the Fel Reaver model directly (lying in its "dead" pose from the template addon, as TDB).
UPDATE `creature_template_model` SET `CreatureDisplayID`=19501 WHERE `CreatureID`=20243 AND `Idx`=0;
-- An earlier version of this file added a "stand up on death" script step; take it out again.
DELETE FROM `smart_scripts` WHERE `entryorguid`=20243 AND `source_type`=0 AND `id`=9;

SELECT 'scrapped_fel_reaver' AS `check`,
  (SELECT `CreatureDisplayID` FROM `creature_template_model` WHERE `CreatureID`=20243 AND `Idx`=0) AS `display`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=20243 AND `source_type`=0) AS `sai_rows`;
