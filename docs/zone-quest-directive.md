<!-- Backup of the Claude Doc "Zone quest pass directive" (https://claude.ai/artifact/Ey2kvVYjmva8ZascCBSBzv). The doc is the working copy. -->

# Zone quest pass directive

As of 2026-12-27 · Four

## Purpose and ground rules

Run this on every zone before Four quests through it, so that every quest in the zone can be picked up, done and turned in, by both factions, in the intended order. The world database is a BfA dump with many holes; TDB 8.3.7 (TrinityCore) is the reference, AzerothCore the second opinion.

- **Blizzlike first.** Copy TDB 8.3.7. When TDB and AzerothCore agree, follow them. Pandaria data weighs less. No convenience tweaks when behaviour already matches retail.
- **Never drop quest content.** Anything tied to a quest (starter, ender, objective, kill credit, quest loot) is moved, phased or fixed, never deleted outright. Before removing any static spawn, check its loot and scripts for quest use.
- **Remove dump-only statics of summoned NPCs** (things TDB summons by script that the dump spawned permanently), after checking they hold no quest role.
- **Template-wide sweeps are fine** when one fix fixes all; put game-wide sweeps on their own PR.
- **TDB shares some bugs.** A TDB compare alone misses them: walk the event chain and check each link actually exists in our data.
- **Anything the data can’t prove:** flag it to Four with what you checked; don’t guess.
- Scope = quests with QuestSortID = the zone, plus hub quests (e.g. Shattrath) whose targets or mobs are in the zone.

## Before you start: data and setup

Order (Four, 2026-12-28): Wayfarer’s zone world pass runs first; this quest pass runs on top of its result, so position and drop checks see the zone as it will be played.

Build a working copy of the world DB that includes every fix already on the zone’s branch; never scan the raw dump, or you will re-fix things.

- **Overlay DB:** raw dump + all `sql/fixes/world` files on the branch, loaded into a local MariaDB (`ov`), plus an sqlite export for scripts.
- **Reference data:** TDB 8.3.7 (public repo xxciv/zrbfa\_wdbdumps, also 9.2.7 to 12.1.0), AzerothCore base SQL and C++ scripts (raw.githubusercontent.com, azerothcore-wotlk master), 8.3.7 client spell/item data (db2 export; nether.wowhead.com tooltips for item spells and cooldowns), 10.0.2 client CSVs (maxdekrieger/wow-csv-from-db2s) for achievements, criteria, GameObject display info.
- **Core source:** the HavenCore tree with the full docs patch chain applied, to read how SAI actions, conditions and quest status really behave here (event and action numbers differ from TrinityCore above 74).
- **Validate every SQL file:** on an empty schema (it must not error) and twice on the overlay (it must be repeatable). Four’s server is MySQL, not MariaDB: no `VALUES` table constructor.
- **Permissions:** warcraft.wiki.gg may be used for quest and event research (its api.php works; wowhead pages don’t, only nether tooltips).

## Drop rates

Every item a zone quest needs must drop often enough that the player doesn’t out-level the zone farming it.

| Source of the item | Rule |
| --- | --- |
| Common mobs, collect quests (objective items, keys, codes, helpers) | Raise to 50% if lower |
| Common mobs, already above 50% | Leave as is |
| One unique named NPC (single spawn or summoned) | 100% |
| Quest-starting items (ItemSparse StartQuestID) | Compare with TDB like objectives; raise to TDB |
| Aldor/Scryer tokens, generic items (Runecloth) | Leave unless Four says otherwise |

- **Which items:** quest\_objectives Type 1, quest\_template ItemDrop1-4, and quest-starting items.
- **Which mobs:** scan by quest zone AND by where the source mobs spawn, so hub quests are caught.
- **QuestRequired:** a QuestRequired=1 item only drops if it is an objective or ItemDrop of a quest in the log. Turn-in-only repeatables (QuestType 0, “More X”) never enter the log, so their items need QuestRequired 0 (as TDB). Quest-starting items need QuestRequired 0.
- **Loot conditions** on a row hide the item entirely in this core unless the loot-conditions patch is applied; check before tuning a rate.

## Quest availability and chains

Nothing may come out of order, and nothing may be unreachable for either faction.

1. **Achievement walk.** Take the zone’s storyline achievement (e.g. “On the Blade’s Edge”), read its criteria tree (criteria type 27 = quest) and confirm every criteria quest is reachable for both factions, back to a starter that exists and is spawned.
2. **Prerequisites = TDB.** Compare PrevQuestID, NextQuestID and ExclusiveGroup with TDB for every zone quest, including quests that have no TDB addon row. Copy every TDB prerequisite, breadcrumbs included. A step that hands over an item or unlocks an NPC must be required by the next step.
3. **Ours-only prerequisites.** A prerequisite only our data has, pointing at a quest from the other faction’s NPC, locks that faction out. Remove it (copy TDB).
4. **Ours-only exclusive groups.** A positive ExclusiveGroup that TDB lacks can hide the partner quest forever. Check per zone (not safe as a sweep: many are real choices or daily limits).
5. **Live starters.** Every quest has a spawned starter (NPC, object or item drop) that the chain reaches.
6. **“Quest taken” conditions.** Condition type 9 means “in the log and not complete”. A quest with no objectives completes on accept (unless SpecialFlags has 2, exploration/event), so type 9 is never true for it: use type 47 with mask 10 (incomplete or complete). This also applies to gossip that re-issues a lost quest item.
7. **Gossip reachability.** For every quest NPC walk the gossip menu tree. Flag options a quest needs that never show (OptionNpcFlag 0 or not in the NPC’s npcflag), SAI on menus the NPC never reaches, SAI ignored because the NPC has a C++ ScriptName, dead options, foreign or garbled text, and menu ids that collide with BfA menus.
8. **Timed quest items.** Any quest item with a duration needs a way to get another one, and that way must actually show up.
9. **Repeatables and dailies.** Turn-in-only repeatables need their items to drop without the quest (see Drop rates).

## Event wiring and scripts

Follow every quest item, quest object and scripted quest NPC through each link of its event, and prove each link exists in our data.

1. **Spells exist.** Every spell in the chain (item use, object spell, SAI cast, triggered spell) is in the 8.3.7 client data or spell\_dbc. A missing one becomes an SAI action (kill credit, add item, summon).
2. **Spell targets exist where used.** For every quest spell, the NPC or object its condition or implicit target needs must be spawned within the spell’s range of the use spot. “You have no target” or a silent cast means it isn’t.
3. **Set-data has a receiver.** Every TDB set-data (SAI action 45) target needs the matching data handler (event 38) in our script for that NPC.
4. **Respawn-object guids.** event\_scripts / spell\_scripts command 9 guids are TDB guids; check they point at the right entry in our dump.
5. **Summons act.** NPCs summoned for a quest must do something (attack, walk, talk), not stand where they appear. Summoned lootable quest mobs use summon type 4, never 2 or 5 (the corpse vanishes before loot).
6. **Empty scripts.** NPCs and objects with AIName SmartAI / SmartGameObjectAI but no script rows: import TDB.
7. **Duplicate linked steps.** Two linked (event 61) rows with the same id: only the first ever runs.
8. **Event numbering.** Our core: 75 = distance to creature, 77 = counter set, 78/79 = scene events. Dump rows using 78/79 as distance or lose-aura never fire.
9. **Linked rows skip conditions**; SAI action 12 with target 0 summons nothing; target 13 (object range) never matches; action 70/41 only set a respawn time on a spawned object (use action 99 state 3 on a consumable object to hide it).
10. **Owned chests.** A chest an NPC summons by SAI is owned by that NPC and can’t be opened by players; use the no-owner flag (sai-summon-go-wild patch, action\_param3 1).
11. **Single-use quest objects.** Type-10 objects a quest uses to summon, hatch or give credit need Data5 = 1 (consumable); otherwise they are reusable forever. Leave starters, enders, doors, books, chairs and multi-player objects reusable.
12. **Timers vs cooldowns.** Any timer in a quest event must allow for the player’s spell cooldown times the number of uses (7 shots at 15 s is at least 90 s).
13. **Spells that changed meaning.** Old spell ids in TDB or C++ can be different spells in 8.3.7 (a triggered bite, a percent-of-health effect). When a mob hits with something unexpected, check the 8.3.7 spell effects.
14. **Event completeness.** For every NPC and object a quest event touches (objective and credit targets, spell-hit receivers, ritual or channel NPCs, summoners and what they summon), compare our script with TDB's SAI and with AzerothCore's SAI and C++ (scripts/Outland and friends). Where either has steps ours lacks (death or respawn set-data, phase gates, objects summoned on the way, follow-up casts, despawns, credit to the group, aura scripts), port the fuller one, keeping TDB where both agree. Warning signs: a credit row and nothing after it; a static focus, object or boss TDB summons mid-event; NPCs that only idle or cast a stand-in aura. Shadowmoon misses: Thwart the Dark Conclave (ritualist gate, summoning site, Old God wrath), Teron Gorefiend, To Legion Hold, Besieged!.

## Spawns, objects and helper bunnies

The dump moved, stacked or froze many things a quest depends on; compare what the quest touches with TDB spot by spot.

1. **Positions.** Quest objects and objective NPCs sit where TDB and the quest map marker put them (the dump can be 30-40 yd off, against a cliff).
2. **Layout of partners.** Where a script works on a small radius (closest creature or object within 10 yd, spell-hit bunnies, near-creature conditions), the partners must still sit within reach in our spawns.
3. **Stacked duplicates.** A different NPC on the exact spot of a quest NPC, usually a later-expansion copy, fights or blocks while the real one is used.
4. **Statics of summons.** Things TDB summons, hatches or spawns by script that the dump has permanently (bosses, chests, quest-event NPCs, kill-credit bunnies): remove after checking their loot and scripts.
5. **Sniff leftovers.** Static objects or NPCs on quest-target spots that TDB lacks (a player’s fire on a corpse); a dump SAI credit duplicating a C++ credit (double credit).
6. **Trigger and civilian flags.** Every template spawned in the zone where TDB has flags\_extra 128 (trigger) or 2 (civilian), or unit\_flags immune bits, and ours lacks them: invisible bunnies get attacked or show names.
7. **Interaction blockers.** Dump-only dynamicflags 0x80 (or 0x4 lootable on a living NPC) block right-click; dump template auras can make mobs immune; dump corpse flags (unit\_flags3 0x2000) on live mobs.
8. **Attackable or not.** Summoned quest bosses must be attackable (no unit\_flags 0x100); captives and civilians must not be (TDB 768 + civilian). Helper bunnies with a hostile dump faction start fights and despawn.
9. **Facing.** Objects or vehicles the player aims or fires from face their target (the cannon faced away from the gate).
10. **Quest-boss strength.** Quest-summoned bosses that are normal rank but hit like elites and aren’t caught by group-quest-scale go into GroupQuestScale.Entries (worldserver.conf).
11. **Quest map areas.** The quest map areas (quest\_poi\_points) match TDB, which recorded them on retail, so they show where Blizzard puts each objective. For every objective (kill target, quest object, or the main mob or object that drops the quest item, ignoring tiny trace drops), count our spawns inside the area (plus 40 yd) against TDB’s. Where ours fall well short and TDB and AzerothCore agree, move ours to their spots with their movement and keep our counts; where they disagree, flag it to Four. Quest spawns only; general placement belongs to the world pass. Single-point markers (patrolling or lone named mobs) need a second pass: any named objective mob with one spawn on both sides that sits more than 20 yd from the spot TDB and AzerothCore agree on moves there with their path. Run it on data that includes the world pass’s open changes for the zone.

## Core/C++ checks

For every C++ script the zone’s quests use, read the code, not only the database.

- **Gossip text ids.** Every npc\_text id passed to SendGossipMenuFor exists in npc\_text; a missing one makes the client show no window at all.
- **Custom spell values.** CastCustomSpell base points on spells whose 8.3.7 effect is “percent of max health” one-shot the player.
- **Floating objects.** Objects players click while floating above the 5 yd interact range drop gossip selections (gossip-object-distance patch covers objects).
- **Script beats SmartAI.** A creature with a ScriptName ignores its SAI rows; check before editing SAI.
- **Layout assumptions.** C++ written for TDB’s spawn layout can break on dump spawns (looks for an NPC at a cage that holds a different entry).
- **Old class spells.** Spell ids in C++ lists may be renamed or replaced in 8.3.7; check the 8.3.7 names.

## Shipping fixes and reporting

One PR per zone, one SQL file per fix or small group of fixes, and nothing merges until Four has tested it and says go.

1. **Files.** SQL in `sql/fixes/world/YYYY_MM_DD_NN_<topic>.sql`, numbered from \_70 on each date (other threads use \_30s, \_50s, \_90s). Each file ends with a check SELECT that prints what it changed. Core changes are patches in the docs chain, placed after the patch they depend on.
2. **Branches.** One branch and draft PR per zone, from main; game-wide sweeps get their own draft PR. Merge main in before merging if the chain changed.
3. **PATCHNOTES.md.** Newest first, one entry per change, each with a Status line (untested / CONFIRMED date). Update the Status when Four confirms.
4. **Reply to Four** in plain sentences: what was wrong, what the file does, then the commands, each in its own block: `cd ~/bfa/source`, `git -C ../tools-repo fetch origin <branch>`, `git -C ../tools-repo show FETCH_HEAD:sql/fixes/world/<file> | mysql -u root -p bfa_world`, then `server shutdown 1` in the worldserver console and `cd ~/bfa/server/bin && ./worldserver`. Core patches also get the apply and sudo build lines.
5. **Confirm loop.** Four tests in game and reports. A fix that doesn’t work gets a follow-up file, never a silent edit of a file Four already applied.
6. **Learn from misses.** When Four finds something the pass missed, propose a new check for this directive and add it once Four approves.
