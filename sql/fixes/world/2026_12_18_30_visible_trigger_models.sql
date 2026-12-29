-- Invisible triggers that showed as imps / boxes (Four, Sylvanaar in Blade's Edge Mountains).
-- The dump pins these trigger spawns to their template's visible fallback model (Probability 0:
-- imp 17035 or box 1126) instead of letting the core pick the invisible trigger model 11686.
-- TDB 8.3.7 spawns them with modelid 0. The triggers keep their scripts and quest roles; only
-- the model changes.
--   Living Grove Defender Trigger 21074 x18 (Protecting Our Own, on the Grove Seedlings, Sylvanaar)
--   Ogre Building Bunny Summoner 21352 x4, Death's Door Fel Cannon Target Bunny 22495 x1 (Blade's Edge)
--   Feknut's Firecrackers Bunny 24230 x1 (Arathi Highlands)
UPDATE `creature` SET `modelid`=0 WHERE `guid` IN (11658,102221,102231,102232,102233,102234,102235,102236,102237,102238,102239,102240,102241,102242,102243,102244,102245,102246,102247,102248,102249,102250,102251,102252)
  AND `id` IN (21074,21352,22495,24230);
SELECT COUNT(*) AS `visible_triggers` FROM `creature` c JOIN `creature_template` t ON t.`entry`=c.`id`
  JOIN `creature_template_model` m ON m.`CreatureID`=c.`id` AND m.`CreatureDisplayID`=c.`modelid` AND m.`Probability`=0
  WHERE c.`modelid`<>0 AND (t.`flags_extra`&128)
  AND EXISTS (SELECT 1 FROM `creature_template_model` m1 WHERE m1.`CreatureID`=c.`id` AND m1.`Probability`>0);
