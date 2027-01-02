-- Herald 2027-01-02: The Emissary 11626 (Borean Tundra). Leviroth died the moment the harpoon hit him, so nobody
-- got the kill. The harpoon makes him cast Leviroth Self-Impale 49882 on himself. Two scripts were bound to it:
-- spell_gen_leviroth_self_impale sets the damage to 93% of his current health, then
-- spell_gen_default_count_pct_from_max_hp (TDB's) reads that damage as a PERCENT of max health and kills him.
-- In 8.3.7 data the spell's own value is 0.9, so TDB's script alone would only take ~1%. Keep the 93% one.
-- Safe to run twice.
DELETE FROM `spell_script_names` WHERE `spell_id`=49882 AND `ScriptName`='spell_gen_default_count_pct_from_max_hp';
