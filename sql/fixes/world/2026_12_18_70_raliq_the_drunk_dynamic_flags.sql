-- Crackin' Some Skulls 10009 (Four, 2026-12-17): Raliq the Drunk 18585 in the World's End Tavern showed the
-- attack cursor and right-click did nothing, though he is friendly with the gossip flag (.npc info: faction 35,
-- npcFlags 1, script npc_raliq_the_drunk). His data matches TDB 8.3.7 except the dump's sniffed dynamicflags
-- 132 (0x80 + 0x4); TDB has 0. Sal'salabim 18584 next to him (same faction, flags, quest-boss type flag,
-- dynamicflags 0) can be talked to, and no other gossip NPC in the old world or Outland carries 0x80.
UPDATE `creature_template` SET `dynamicflags`=0 WHERE `entry`=18585;
