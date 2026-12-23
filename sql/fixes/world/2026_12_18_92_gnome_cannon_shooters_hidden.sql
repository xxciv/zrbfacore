-- Toshley's Station Gnome Cannon Shooter markers (#1 21413, #0 21930, #Shattrath 21935,
-- #Singing Ridge 21942, #Ruuan 21944): invisible aim markers, but players could mouse over them
-- (nameplate + tooltip "Not specified", Four 2026-12-18). Dump flags_extra 0; TDB 8.3.7 has 130
-- on #1 and 2 (civilian) on the rest. Use 130 on all five: 0x80 TRIGGER makes the core send the
-- invisible model 11686 to players (GMs still see them), 0x2 civilian as TDB. SmartAI (self root) unaffected.
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130 WHERE `entry` IN (21413,21930,21935,21942,21944);
