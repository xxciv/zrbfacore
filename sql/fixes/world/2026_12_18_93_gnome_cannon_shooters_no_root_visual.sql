-- Follow-up to _92 (Four 2026-12-18: with GM off the markers are gone, but a "dizzy" swirl still
-- floats where #Ruuan stands). Dump SAI on #Shattrath 21935, #Singing Ridge 21942 and #Ruuan 21944
-- casts Self Root Forever 33356 on respawn, which has a visible root effect. The dump template addon
-- already roots all five with 42716 'Self Root Forever (No Visual)', so the SAI cast is not needed.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (21935,21942,21944) AND `source_type`=0 AND `action_type`=11 AND `action_param1`=33356;
UPDATE `creature_template` SET `AIName`='' WHERE `entry` IN (21935,21942,21944) AND `AIName`='SmartAI'
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` WHERE `entryorguid` IN (21935,21942,21944) AND `source_type`=0);
