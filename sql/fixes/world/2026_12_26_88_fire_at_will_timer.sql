-- Fire At Will! (10911): Artillery on the Warp-Gate has a 15 s cooldown, so 7 shots take at least 90 s,
-- but 2026_12_26_86 reset the hit count after 90 s ("give up" timer), just before the 7th shot.
-- Give-up timer now 5 minutes.
UPDATE smart_scripts SET action_param2=300000, action_param3=300000,
  comment=REPLACE(comment,'Give up after 90 s','Give up after 5 min')
  WHERE source_type=0 AND entryorguid IN (-735499001,-102221) AND id=2 AND action_type=67 AND action_param1=3;

SELECT entryorguid, id, action_param2 AS give_up_ms FROM smart_scripts
  WHERE source_type=0 AND entryorguid IN (-735499001,-102221) AND id=2;
