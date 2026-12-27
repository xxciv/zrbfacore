-- Fire At Will! (10911): the fires from the Artillery hits (2026_12_26_86, placed like AzerothCore at the target bunny)
-- burned on the ground about 30 yd short of the warp-gate. Place them at the gate's Explosion Bunny 22502 instead
-- (it stands at the gate): small fires 3 yd to either side, the big fire in the middle.
UPDATE smart_scripts SET target_type=19, target_param1=22502, target_param2=80, target_param3=0, target_x=0, target_y=3
  WHERE source_type=0 AND entryorguid IN (-735499001,-102221) AND id=3 AND action_type=50;
UPDATE smart_scripts SET target_type=19, target_param1=22502, target_param2=80, target_param3=0, target_x=0, target_y=-3
  WHERE source_type=0 AND entryorguid IN (-735499001,-102221) AND id=4 AND action_type=50;
UPDATE smart_scripts SET target_type=19, target_param1=22502, target_param2=80, target_param3=0, target_x=0, target_y=0
  WHERE source_type=0 AND entryorguid IN (-735499001,-102221) AND id=6 AND action_type=50;

SELECT entryorguid, id, action_param1 AS fire_go, target_type, target_param1 FROM smart_scripts
  WHERE source_type=0 AND entryorguid IN (-735499001,-102221) AND action_type=50 ORDER BY entryorguid, id;
