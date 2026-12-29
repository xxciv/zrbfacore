-- From the Ashes (10771): the three Fertile Volcanic Soil mounds (185124 / 185147 / 185148)
-- sat at dump positions 30-40 yd north of the TDB 8.3.7 spots, away from where the quest map shows them.
-- Move them to the TDB positions and rotations, TDB respawn 181 s.
UPDATE gameobject SET position_x=3599.83, position_y=4958.24, position_z=267.815, orientation=0.226893,
  rotation0=0, rotation1=0, rotation2=0.113203, rotation3=0.993572, spawntimesecs=181
  WHERE guid=39505 AND id=185124;
UPDATE gameobject SET position_x=3672.17, position_y=4962.03, position_z=266.285, orientation=2.6529,
  rotation0=0, rotation1=0, rotation2=0.970296, rotation3=0.241922, spawntimesecs=181
  WHERE guid=39506 AND id=185147;
UPDATE gameobject SET position_x=3740.23, position_y=4962.22, position_z=276.698, orientation=0.349066,
  rotation0=0, rotation1=0, rotation2=0.173648, rotation3=0.984808, spawntimesecs=181
  WHERE guid=39507 AND id=185148;

SELECT guid, id, position_x, position_y, position_z FROM gameobject WHERE id IN (185124,185147,185148);
