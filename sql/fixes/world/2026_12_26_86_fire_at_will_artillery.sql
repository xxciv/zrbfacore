-- Fire At Will! (10911): the Death's Door Fel Cannon's "Artillery on the Warp-Gate" (39221, dummy) could not be used.
-- Its target condition named Warp-Gate Shield 23116, which has no spawn near either gate (TDB 8.3.7 has none at all).
-- AzerothCore targets Death's Door Fel Cannon Target Bunny 22495 and scripts the bunny in C++
-- (npc_deaths_door_fell_cannon_target_bunny); TDB 8.3.7 has the bunnies but no script, so nothing gave the gate credit.
-- Done here in SmartAI after the AzerothCore script:
--  * spell 39221 targets 22495 (AC condition);
--  * the north bunny was missing (TDB guid 78947 at 2207.53, 5481.67, 153.661): spawned as guid 735499001;
--  * each bunny counts Artillery hits: hit 1 starts Unstable Fel-Imp / Void Hound waves every 3 s (80/20, they attack
--    the cannon), fire at hits 3 and 5, at hit 7 the gate credit (north 22503 / south 22504) for players within 80 yd,
--    big fire, explosion bunny 22502 casts Explosion 30934, the cannon despawns after 5 s (respawns as normal).
--    The count resets after 90 s without finishing.
--  * the cannon is rooted, so the charmed cannon stays in place (AC: UNIT_FLAG_DISABLE_MOVE) and does not follow like a pet.
--  * template 22495 unit_flags NOT_SELECTABLE as TDB.
UPDATE conditions SET ConditionValue2=22495, Comment='Artillery on the Warp-Gate - target Death''s Door Fel Cannon Target Bunny'
  WHERE SourceTypeOrReferenceId=13 AND SourceEntry=39221 AND ConditionTypeOrReference=51 AND ConditionValue2=23116;
UPDATE creature_template SET unit_flags=unit_flags|33554432, AIName='SmartAI' WHERE entry=22495;
UPDATE creature_template SET AIName='SmartAI' WHERE entry IN (22443,22474,22500);

DELETE FROM creature WHERE guid=735499001;
INSERT INTO creature (guid,id,map,zoneId,areaId,spawnDifficulties,phaseUseFlags,PhaseId,PhaseGroup,terrainSwapMap,modelid,equipment_id,
  position_x,position_y,position_z,orientation,spawntimesecs,spawndist,currentwaypoint,curhealth,curmana,MovementType,npcflag,
  unit_flags,unit_flags2,unit_flags3,dynamicflags,ScriptName,VerifiedBuild) VALUES
(735499001,22495,530,3522,3831,'0',0,0,0,-1,0,0,2207.53,5481.67,153.661,3.05433,300,0,0,1,0,0,0,0,0,0,0,'',0);

DELETE FROM smart_scripts WHERE source_type=0 AND entryorguid IN (-735499001,-102221,22443);
DELETE FROM smart_scripts WHERE source_type=0 AND entryorguid=22474 AND id IN (0,1);
DELETE FROM smart_scripts WHERE source_type=0 AND entryorguid=22500 AND id IN (1,2);
INSERT INTO smart_scripts (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-735499001,0,0,0,8,0,100,0,39221,0,0,0,0,'',63,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Spellhit Artillery on the Warp-Gate - Add 1 to Counter 1'),
(-735499001,0,1,2,77,0,100,0,1,1,0,0,0,'',67,2,1000,1000,3000,3000,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 1 - Start Fel Imp / Void Hound waves every 3 s'),
(-735499001,0,2,0,61,0,100,512,0,0,0,0,0,'',67,3,90000,90000,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 1 - Give up after 90 s'),
(-735499001,0,3,0,77,0,100,0,1,3,0,0,0,'',50,185317,130,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 3 - Summon Fire'),
(-735499001,0,4,0,77,0,100,0,1,5,0,0,0,'',50,185317,130,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 5 - Summon Fire'),
(-735499001,0,5,6,77,0,100,0,1,7,0,0,0,'',33,22503,0,0,0,0,0,18,80,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 7 - Kill Credit North Warp-Gate (players within 80 yd)'),
(-735499001,0,6,7,61,0,100,512,0,0,0,0,0,'',50,185319,60,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 7 - Summon Big Fire'),
(-735499001,0,7,8,61,0,100,512,0,0,0,0,0,'',86,30934,2,19,22502,80,0,19,22502,80,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 7 - Explosion Bunny casts Explosion'),
(-735499001,0,8,9,61,0,100,512,0,0,0,0,0,'',41,5000,0,0,0,0,0,19,22443,80,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 7 - Despawn Death''s Door Fel Cannon in 5 s'),
(-735499001,0,9,10,61,0,100,512,0,0,0,0,0,'',63,1,0,1,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 7 - Reset Counter 1'),
(-735499001,0,10,11,61,0,100,512,0,0,0,0,0,'',74,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 7 - Stop waves'),
(-735499001,0,11,0,61,0,100,512,0,0,0,0,0,'',74,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Counter 1 = 7 - Remove give-up timer'),
(-735499001,0,12,0,59,0,80,0,2,0,0,0,0,'',12,22474,4,10000,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Timed Event 2 - Summon Unstable Fel-Imp (80%)'),
(-735499001,0,13,0,59,0,20,0,2,0,0,0,0,'',12,22500,4,10000,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Timed Event 2 - Summon Void Hound (20%)'),
(-735499001,0,14,15,59,0,100,0,3,0,0,0,0,'',63,1,0,1,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Timed Event 3 - Reset Counter 1 (gave up)'),
(-735499001,0,15,0,61,0,100,512,0,0,0,0,0,'',74,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (North Warp-Gate) - On Timed Event 3 - Stop waves'),
(-102221,0,0,0,8,0,100,0,39221,0,0,0,0,'',63,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Spellhit Artillery on the Warp-Gate - Add 1 to Counter 1'),
(-102221,0,1,2,77,0,100,0,1,1,0,0,0,'',67,2,1000,1000,3000,3000,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 1 - Start Fel Imp / Void Hound waves every 3 s'),
(-102221,0,2,0,61,0,100,512,0,0,0,0,0,'',67,3,90000,90000,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 1 - Give up after 90 s'),
(-102221,0,3,0,77,0,100,0,1,3,0,0,0,'',50,185317,130,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 3 - Summon Fire'),
(-102221,0,4,0,77,0,100,0,1,5,0,0,0,'',50,185317,130,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 5 - Summon Fire'),
(-102221,0,5,6,77,0,100,0,1,7,0,0,0,'',33,22504,0,0,0,0,0,18,80,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 7 - Kill Credit South Warp-Gate (players within 80 yd)'),
(-102221,0,6,7,61,0,100,512,0,0,0,0,0,'',50,185319,60,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 7 - Summon Big Fire'),
(-102221,0,7,8,61,0,100,512,0,0,0,0,0,'',86,30934,2,19,22502,80,0,19,22502,80,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 7 - Explosion Bunny casts Explosion'),
(-102221,0,8,9,61,0,100,512,0,0,0,0,0,'',41,5000,0,0,0,0,0,19,22443,80,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 7 - Despawn Death''s Door Fel Cannon in 5 s'),
(-102221,0,9,10,61,0,100,512,0,0,0,0,0,'',63,1,0,1,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 7 - Reset Counter 1'),
(-102221,0,10,11,61,0,100,512,0,0,0,0,0,'',74,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 7 - Stop waves'),
(-102221,0,11,0,61,0,100,512,0,0,0,0,0,'',74,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Counter 1 = 7 - Remove give-up timer'),
(-102221,0,12,0,59,0,80,0,2,0,0,0,0,'',12,22474,4,10000,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Timed Event 2 - Summon Unstable Fel-Imp (80%)'),
(-102221,0,13,0,59,0,20,0,2,0,0,0,0,'',12,22500,4,10000,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Timed Event 2 - Summon Void Hound (20%)'),
(-102221,0,14,15,59,0,100,0,3,0,0,0,0,'',63,1,0,1,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Timed Event 3 - Reset Counter 1 (gave up)'),
(-102221,0,15,0,61,0,100,512,0,0,0,0,0,'',74,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon Target Bunny (South Warp-Gate) - On Timed Event 3 - Stop waves'),
(22474,0,0,1,54,0,100,512,0,0,0,0,0,'',11,39227,2,0,0,0,0,1,0,0,0,0,0,0,0,'Unstable Fel-Imp - On Just Summoned - Cast Unstable Fel-Imp Transform'),
(22474,0,1,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,22443,80,0,0,0,0,0,'Unstable Fel-Imp - On Just Summoned - Attack Death''s Door Fel Cannon'),
(22500,0,1,2,54,0,100,512,0,0,0,0,0,'',11,39275,2,0,0,0,0,1,0,0,0,0,0,0,0,'Void Hound - On Just Summoned - Cast Void Hound Transform'),
(22500,0,2,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,22443,80,0,0,0,0,0,'Void Hound - On Just Summoned - Attack Death''s Door Fel Cannon'),
(22443,0,0,0,37,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon - On AI Init - Root (stays in place while charmed)'),
(22443,0,1,0,25,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death''s Door Fel Cannon - On Reset - Root');

SELECT 'fire_at_will_rows' AS `check`,
  (SELECT COUNT(*) FROM smart_scripts WHERE source_type=0 AND entryorguid IN (-735499001,-102221)) AS bunny_rows,
  (SELECT COUNT(*) FROM creature WHERE id=22495) AS bunnies,
  (SELECT ConditionValue2 FROM conditions WHERE SourceTypeOrReferenceId=13 AND SourceEntry=39221 AND ConditionTypeOrReference=51) AS artillery_target;
