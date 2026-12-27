-- What Came First, the Drake or the Egg? 10609 (Four, 2026-12-18, follow-up to _78): the hatched whelp is now the
-- modulator's target as intended, but once killed the drake it turned into vanished at once, with no corpse to loot.
-- _78 summoned it as type 2 (TEMPSUMMON_TIMED_OR_CORPSE_DESPAWN), which unsummons the moment it becomes a corpse
-- (TemporarySummon.cpp); the modulator changes the whelp's entry, so the drake keeps that summon type.
-- Type 4 (TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 5 minutes): the corpse stays for 5 minutes to loot, and an
-- untouched whelp still goes away 5 minutes after it leaves combat.
UPDATE `smart_scripts` SET `action_param2`=4 WHERE `entryorguid`=184867 AND `source_type`=1 AND `id`=0 AND `action_type`=12;
