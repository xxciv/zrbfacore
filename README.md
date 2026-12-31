# zrbfacore

Notes and tools for running [BFA-HavenCore](https://github.com/HavenWoW/BFA-HavenCore), a World of
Warcraft: Battle for Azeroth 8.3.7 (build 35662) server emulator, on Debian 13.

- [`PATCHNOTES.md`](PATCHNOTES.md): what each fix changed, with exact values and files, newest first.
- [`docs/bfa-havencore-debian13.md`](docs/bfa-havencore-debian13.md): building the core natively on
  Debian 13 with GCC 14 and MySQL 8.4, importing the databases, extracting client data, configuring
  and starting `bnetserver` and `worldserver`, and connecting a client.
- [`dumps/`](dumps): the auth, characters, world and hotfixes databases from upstream's "Databases"
  release, xz-compressed and split into parts under GitHub's file size limit.
- [`extractors/linux-x86_64`](extractors/README.md): prebuilt client-data extractors that run on any
  current x86-64 Linux, so data can be extracted on the machine with the client and copied to the server VM.
- [`tools/bfa/bfa-linux-fixes.patch`](tools/bfa/bfa-linux-fixes.patch): the source fixes GCC 14 needs
  (upstream is built with MSVC), plus a CMake fix for building the extractors on their own.
- [`tools/bfa/profession-skill-sync.patch`](tools/bfa/profession-skill-sync.patch): raises a profession's
  parent skill along with its expansion tier, so gathering nodes check the right skill.
- [`tools/bfa/deadmines-fixes.patch`](tools/bfa/deadmines-fixes.patch): The Deadmines fixes (trash AI,
  boss doors, Foe Reaper, Helix, Ripsnarl, Mine Bunny), plus a core fix so bosses reset after a wipe.
- [`sql/fixes/world`](sql/fixes/world): world database fixes, run in file-name order; the guide's step 10
  table says what each one does.
- [`sql/fixes/hotfixes`](sql/fixes/hotfixes): hotfix database fixes (data the server sends to the client in
  place of its own db2 rows), run against `bfa_hotfixes` the same way.
- [`tools/bfa/ragefire-fixes.patch`](tools/bfa/ragefire-fixes.patch): Ragefire Chasm fixes (rescuing
  the prisoners for No Man Left Behind / No Orc Left Behind).
- [`tools/bfa/shadowfang-fixes.patch`](tools/bfa/shadowfang-fixes.patch): Shadowfang Keep fixes (only
  your own faction's allies are shown, and they move forward as bosses die; Silverlaine and Springvale
  are saved as killed).
- [`tools/bfa/player-search.patch`](tools/bfa/player-search.patch): core fix so scripts that look for the
  nearest player (bosses, SmartAI "closest player" targets) actually find one.
- [`tools/bfa/stealth-pull.patch`](tools/bfa/stealth-pull.patch): core fix so a mob or boss pulled from
  stealth waits for you to reappear instead of evading.
- [`tools/bfa/random-target.patch`](tools/bfa/random-target.patch): core fix so bosses that cast at a
  random player (Lord Walden's mixtures, for one) can pick the player they are fighting.
- [`tools/bfa/transmog-collection.patch`](tools/bfa/transmog-collection.patch): learns transmog
  appearances as soon as items reach your bags, for every armor and weapon type (`Transmog.*` settings).
- [`tools/bfa/transmog-apply.patch`](tools/bfa/transmog-apply.patch): Apply at the transmogrifier
  accepts every appearance you collected, and says in chat why when it refuses.
- [`tools/bfa/transmog-reapply.patch`](tools/bfa/transmog-reapply.patch): changing the appearance of an
  item that is already transmogrified works (before, it charged you and kept the old look).
- [`tools/bfa/loot-fixes.patch`](tools/bfa/loot-fixes.patch): core fixes so items from shared
  loot tables (world drops, most greens) drop at all, every dungeon boss drops at least one item, and
  corpses can be skinned when they still hold a quest item you can't see.
- [`tools/bfa/scenario-debug.patch`](tools/bfa/scenario-debug.patch): adds the GM command
  `.debug scenario`, which lists the dungeon's scenario objectives, what each one waits for, and progress.
- [`tools/bfa/wailing-caverns-fixes.patch`](tools/bfa/wailing-caverns-fixes.patch): Wailing Caverns
  script fixes (Muyoh's escort credits the "Muyoh escorted" objective).
- [`tools/bfa/dungeon-scale-xp.patch`](tools/bfa/dungeon-scale-xp.patch): DungeonScale XP settings: no XP
  in a dungeon you've already completed in that mode, and an XP off switch for testing.
- [`tools/bfa/dungeon-boss-loot.patch`](tools/bfa/dungeon-boss-loot.patch): every boss a dungeon's
  objectives name gets the boss loot guarantee, not only the ones the world database lists.
- [`tools/bfa/blackfathom-layouts.patch`](tools/bfa/blackfathom-layouts.patch): Blackfathom Deeps in
  both layouts, the classic one and the redesign the Adventure Guide shows, picked per run by the
  Blackfathom Chronicler at the entrance (`Blackfathom.Layout` for the default). Needs
  `sql/fixes/world/2026_10_17_03_blackfathom_redesign_layout.sql`.
- [`tools/bfa/dungeon-spell-fixes.patch`](tools/bfa/dungeon-spell-fixes.patch): creature spells that did
  nothing: cone-by-entry targets (110) now select targets, and a generic script casts the spell a dummy
  effect names. Needs `sql/fixes/world/2026_10_18_01_blackfathom_redesign_spells.sql` for the
  Blackfathom Deeps spells.
- [`tools/bfa/dungeon-scale-quest-xp.patch`](tools/bfa/dungeon-scale-quest-xp.patch): the DungeonScale
  XP settings stop only kill XP; quests inside the dungeon still give XP.
- [`tools/bfa/spell-corrections.patch`](tools/bfa/spell-corrections.patch): fixes for spells whose
  8.3.7 data does nothing on the server, starting with Aku'mai's Poison Cloud in Blackfathom Deeps.
- [`tools/bfa/open-lock-crash.patch`](tools/bfa/open-lock-crash.patch): fixes the worldserver crash
  when a lockbox or junkbox is picked open (Pick Lock on an item).
- [`tools/bfa/scarlet-halls.patch`](tools/bfa/scarlet-halls.patch): Scarlet Halls scripts (Lindon's
  archery hall, the kennel hounds, Braun, Harlan, Koegler and the codex hand-in). Needs
  `sql/fixes/world/2026_10_23_05_scarlet_halls_rework.sql` and `2026_10_23_06_scarlet_halls_shield_breaker.sql` (and `2026_10_24_00_scarlet_graveyards.sql` for the graveyard, `2026_10_24_01_scarlet_trash_loot.sql`
  for normal-mode trash loot).
- [`tools/bfa/scarlet-monastery.patch`](tools/bfa/scarlet-monastery.patch): Scarlet Monastery scripts (the
  graveyard trash, Fuel Tanks, Zealots, Thalnos, Korloff, Durand and Whitemane, the Blades of the
  Anointed quest, and the Hallow's End Headless Horseman on the graveyard). Needs
  `sql/fixes/world/2026_10_24_03_scarlet_monastery_rework.sql`, `2026_10_24_04_scarlet_monastery_fuel_tank_burning_man.sql`,
  `2026_10_24_05_headless_horseman.sql` and `2026_10_24_06_scarlet_fuel_tank_encounters.sql`.
- [`tools/bfa/battle-pet-slots.patch`](tools/bfa/battle-pet-slots.patch): fixes the packet that
  unlocks battle pet slots, so the first slot opens after Battle Pet Training and pets can be slotted.
- [`tools/bfa/battle-pet-journal.patch`](tools/bfa/battle-pet-journal.patch): summoned journal pets
  appear as themselves instead of Murkimus the Gladiator, and released pets stay released.
- [`tools/bfa/battle-pet-level-achievements.patch`](tools/bfa/battle-pet-level-achievements.patch): pet
  level achievements (Newbie, Just a Pup) are awarded, which unlocks battle pet slots 2 and 3.
- [`tools/bfa/battle-pet-achievements.patch`](tools/bfa/battle-pet-achievements.patch): the other pet
  battle achievement criteria count (battles won, pets captured, pets added to the journal).
- [`tools/bfa/battle-pet-trainers.patch`](tools/bfa/battle-pet-trainers.patch): pet tamers such as
  Julia Stevens can be battled ("Let's do battle!") and the win credits their quest; a capture with
  2 or 3 pets in the team no longer adds the pet 2 or 3 times.
- [`tools/bfa/hellfire-tower-skirmish.patch`](tools/bfa/hellfire-tower-skirmish.patch): `/pvp` works
  again, capture banners link to their outdoor PvP script again, and capturing a Hellfire Peninsula tower alone brings waves of enemy soldiers that give honor
  and honorable kills. Needs `sql/fixes/world/2026_11_25_30_hellfire_tower_skirmishers.sql`.
- [`tools/bfa/terokkar-tower-skirmish.patch`](tools/bfa/terokkar-tower-skirmish.patch): the same
  waves at Terokkar Forest's five Spirit Towers, and all five go back to neutral 10 minutes after one
  faction takes them all. Needs `sql/fixes/world/2026_11_26_30_terokkar_tower_skirmishers.sql`.
- [`tools/bfa/tower-skirmish-class-pool.patch`](tools/bfa/tower-skirmish-class-pool.patch): tower
  skirmish waves are one soldier each from a pool of seven classes (hunters and warlocks bring a pet),
  with an elite in wave 4. Needs `sql/fixes/world/2026_11_26_31_tower_skirmish_class_pool.sql`.
- [`tools/bfa/shutdown-zone-script.patch`](tools/bfa/shutdown-zone-script.patch): no segmentation
  fault on `server shutdown` (unloaded objects no longer call the already deleted outdoor PvP scripts).
- [`tools/bfa/tower-skirmish-all-classes.patch`](tools/bfa/tower-skirmish-all-classes.patch): the
  pool grows to all thirteen classes with bigger kits, and wave 4 is the elite of a fourth, random
  class. Needs `sql/fixes/world/2026_11_26_32_tower_skirmish_all_classes.sql`.
- [`tools/bfa/lfg-outleveled-dungeons.patch`](tools/bfa/lfg-outleveled-dungeons.patch): outleveled
  normal dungeons (Classic past 60 and so on) stay in the dungeon finder
  (`DungeonFinder.OutleveledNormalDungeons`, default on).
- [`tools/bfa/personal-xp-rate.patch`](tools/bfa/personal-xp-rate.patch): `.zrxp rate 0-1` sets a
  character's own XP rate (0 = no XP). Needs `sql/fixes/characters/2026_11_27_90_character_xp_rate.sql`.
- [`tools/bfa/wandering-isle-exit-poles.patch`](tools/bfa/wandering-isle-exit-poles.patch): leaving a
  Singing Pools balance pole by the shore sets you on the bank instead of in the frog pool. Needs
  `sql/fixes/world/2026_11_30_35_wandering_isle_exit_poles.sql`.
- [`tools/bfa/air-force-bots-hostile-only.patch`](tools/bfa/air-force-bots-hostile-only.patch): town
  alarm bots (Cenarion Refuge storm crows and the like) only call guards on hostile players, not neutral ones.
- [`tools/bfa/ramparts-nazan-engage.patch`](tools/bfa/ramparts-nazan-engage.patch): Hellfire Ramparts,
  Nazan joins the Vazruden fight (before, killing Vazruden reset the encounter: no loot, no chest).
- [`tools/bfa/blood-furnace-channelers.patch`](tools/bfa/blood-furnace-channelers.patch): Blood Furnace,
  Keli'dan's five channelers fight one at a time and killed ones stay dead (solo-friendly).
- [`tools/bfa/broggok-lever-unstealth.patch`](tools/bfa/broggok-lever-unstealth.patch): Blood Furnace,
  pulling Broggok's lever while stealthed no longer resets the event.
- [`tools/bfa/broggok-breather.patch`](tools/bfa/broggok-breather.patch): Blood Furnace, 15 seconds after the
  last prison cell before Broggok joins in (solo-friendly).
- [`tools/bfa/zangarmarsh-beacon-skirmish.patch`](tools/bfa/zangarmarsh-beacon-skirmish.patch): Zangarmarsh's
  beacons get the tower skirmish waves (eight, some with two soldiers), capture twice as fast solo, and reset to neutral 10 minutes after one side
  holds both. Needs `sql/fixes/world/2026_12_04_30_zangarmarsh_beacon_skirmishers.sql`.
- [`tools/bfa/broken-isles-level-message.patch`](tools/bfa/broken-isles-level-message.patch): a teleport to the
  Broken Isles below level 98 says "You must be at least level 98 to enter." instead of doing nothing.
- [`tools/bfa/loot-conditions.patch`](tools/bfa/loot-conditions.patch): loot with loot conditions
  (quest, skill, faction...) is shown to players who meet them (it was never shown).
- [`tools/bfa/taxi-nearest-node.patch`](tools/bfa/taxi-nearest-node.patch): flight masters use their
  own flight point, not one on another continent (Shatter Point's empty flight map).
- [`tools/bfa/cannonball-runner.patch`](tools/bfa/cannonball-runner.patch): the Cannonball Runner
  trinket summons its cannon. Needs `sql/fixes/world/2026_11_23_90_cannonball_runner.sql`.
- [`tools/bfa/loot-guid.patch`](tools/bfa/loot-guid.patch): no more "Already looted" errors when
  area looting summoned creatures (each corpse gets its own loot GUID).
- [`tools/bfa/pick-lock-level.patch`](tools/bfa/pick-lock-level.patch): Pick Lock opens locks up to
  the skill its tooltip shows (5 per level) instead of stopping at 120.
- [`tools/bfa/zulfarrak.patch`](tools/bfa/zulfarrak.patch): Zul'Farrak's scenario counts Nekrum and
  Sezz'ziz, and the pyramid event's first two waves are halved for solo players.
- [`tools/bfa/blackrock-depths.patch`](tools/bfa/blackrock-depths.patch): Blackrock Depths runs the
  scenario of the queued wing (Detention Block or Upper City), the Ring of Law counts, and the
  Detention Block ends with Lord Incendius and Fineous Darkvire.
- [`tools/bfa/terrain-status-no-gridmap.patch`](tools/bfa/terrain-status-no-gridmap.patch): players
  and creatures where the server has no `.map` file (WMO-only instances such as Blackrock Depths)
  get a real zone and area instead of a garbage one.
- [`tools/bfa/expansion-xp-gate.patch`](tools/bfa/expansion-xp-gate.patch): no experience at the
  old level caps (60, 70, 80, 85, 90, 100, 110) until the character turns in a quest in the next
  expansion; `ExpansionXpGate.Enable` in `worldserver.conf` turns it off.
- [`tools/bfa/weapon-attack-power.patch`](tools/bfa/weapon-attack-power.patch): attack power
  includes the weapon's share (weapon DPS x 6) and flat attack power buffs, as in TrinityCore 8.3.7,
  so melee and hunter abilities that scale with attack power hit as hard as they should.
- [`tools/bfa/weapon-slot-attack-power.patch`](tools/bfa/weapon-slot-attack-power.patch): equipping or
  removing armor, rings or quest items no longer resets the main hand's weapon attack power to 0.
- [`tools/bfa/attack-power-debug.patch`](tools/bfa/attack-power-debug.patch): GM command
  `.debug attackpower [spell]` prints your attack power fields and, with a target selected, how a
  spell's attack power damage is computed against it.
- [`tools/bfa/client-ticket-poll.patch`](tools/bfa/client-ticket-poll.patch): drops the WoW Circle
  client's `.ticket CU...` ticket polls and `.addon load` polls instead of posting them as chat
  (guild, say).
- [`tools/bfa/core-branding.patch`](tools/bfa/core-branding.patch): the startup banner reads
  zrbfacore ("Based on HavenCore"), without the old BfaCore Discord link and email address.
- [`tools/bfa/razorfen-downs.patch`](tools/bfa/razorfen-downs.patch): Razorfen Downs: Death Speaker
  Blackthorn's death completes his scenario step. Needs `sql/fixes/world/2026_10_31_01_razorfen_downs.sql`.
- [`tools/bfa/holiday-schedule.patch`](tools/bfa/holiday-schedule.patch): game events with
  `occurence` 0 run every month from the first Sunday (the Darkmoon Faire), with `occurence` 1 on
  the dates of their holiday in Holidays.db2 (Easter, Thanksgiving and other moving holidays). Used by
  `sql/fixes/world/2026_11_04_00_darkmoon_faire_first_sunday.sql` and `2026_11_05_00_holiday_dates_schedule.sql`.
- [`tools/bfa/darkmoon-faire-gossip.patch`](tools/bfa/darkmoon-faire-gossip.patch): Darkmoon Faire
  games in English (Maxima's cannon, Mola's Whack-a-Gnoll, Fozlebub's teleport were French) and open
  to everyone with a Darkmoon Game Token, not only while their daily quest is in progress.
- [`tools/bfa/darkmoon-race.patch`](tools/bfa/darkmoon-race.patch): the Darkmoon Island strider
  races (Malle and Patti Earnhard's four race quests): Racing Strider, posts, tolls, checkpoint boosts,
  powerup pads, electrified tripwires and the race achievements. Needs
  `sql/fixes/world/2026_11_05_05_darkmoon_race_course.sql`.
- [`tools/bfa/spell-teleport-combat.patch`](tools/bfa/spell-teleport-combat.patch): a spell that
  pulls a player somewhere else on the same map (Zevrim Thornhoof's Sacrifice) no longer drops them
  out of combat, so the boss no longer resets to full health.
- [`tools/bfa/scholomance.patch`](tools/bfa/scholomance.patch): Scholomance (map 1007): the Mists of
  Pandaria bosses (Instructor Chillheart, Jandice Barov, Rattlegore, Lilian Voss, Darkmaster
  Gandling) and the Talking Skull, ported from the Pandaria 5.4.8 project in place of the classic
  Scholomance scripts. Needs `sql/fixes/world/2026_11_11_03_scholomance_rework.sql`, and `cmake build`
  once before building (it adds and removes source files).
- [`tools/bfa/dire-maul-west.patch`](tools/bfa/dire-maul-west.patch): Dire Maul, Capital Gardens
  (west wing): the five shield generators shut down when their Arcane Aberrations and Mana Remnants
  are dead, each counts for the scenario, and the force field around Immol'thar drops once all five
  are down.
- [`tools/bfa/uldaman.patch`](tools/bfa/uldaman.patch): Uldaman: only the dig team of your own faction
  stays at the entrance (both were spawned on the same spots and fought you), Ironaya loses her stone
  aura when the Seal of Khaz'Mul opens, and Archaedas' minions come back when he resets. Needs
  `sql/fixes/world/2026_11_13_00_uldaman.sql`.
- [`tools/bfa/dungeon-scale-guardians.patch`](tools/bfa/dungeon-scale-guardians.patch): DungeonScale
  also scales the health of adds a boss summons as guardians (Captain Kromcrush's Gordok Reavers in
  Dire Maul had full 5-player health).
- [`tools/bfa/dire-maul-north.patch`](tools/bfa/dire-maul-north.patch): Dire Maul, Gordok Commons:
  the instance remembers which of the five Gordok guards were killed, and the Gordok Tribute gets one
  extra loot roll for each guard left alive. Needs `sql/fixes/world/2026_11_13_06_dire_maul_gordok_tribute.sql`.
- [`tools/bfa/guild-progression.patch`](tools/bfa/guild-progression.patch): makes guild progress
  earnable. Guild members get guild reputation (~167, `Guild.QuestReputation`) for every quest that
  is not gray, guild-achievement locks on vendor items check the guild instead of the character, the
  Guild Champion tabards add their bonus to guild reputation only, guild crafting/cooking achievements
  count crafted items, a guild member alone in a dungeon counts as a guild group (`Guild.SoloGuildGroup`),
  and the guild roster shows each member's guild reputation. Use with
  `sql/fixes/world/2026_11_14_70_guild_vendor_locks.sql`.
- [`tools/bfa/instance-scenario-cleanup.patch`](tools/bfa/instance-scenario-cleanup.patch): dungeon
  scenario progress from an old run no longer shows up in a new one. At startup the core deletes old
  dungeon instances but kept their scenario progress, and reused their instance ids.
- [`tools/bfa/transport-phase-visibility.patch`](tools/bfa/transport-phase-visibility.patch): a
  phased ship (the Ship to Vashj'ir) no longer shows to everyone each time it crosses to another
  map, and a ship never disappears under the player riding it. Needs
  `sql/fixes/world/2026_11_12_40_vashjir_ship_quest_phase.sql`.
- [`tools/bfa/stratholme.patch`](tools/bfa/stratholme.patch): Stratholme gets its dungeon scenario
  (Main Gate or Service Entrance, picked from the Dungeon Finder queue or the entrance used), and the
  Brotherhood of the Light questgivers in Balnazzar's hall appear when he dies. In the Service
  Entrance the crystals and abominations count for the scenario, and Ramstein, the sentries and
  Rivendare appear in order.
- [`tools/bfa/dungeon-scale.patch`](tools/bfa/dungeon-scale.patch): scales 5-man dungeon mobs to the
  number of players inside, so one player can clear a dungeon (guide step 9, "Solo dungeons").
- [`tools/bfa/northrend-level-shift.patch`](tools/bfa/northrend-level-shift.patch): Northrend
  starts at 68: Wrath dungeons 10 levels later in the dungeon finder (`DungeonFinder.NorthrendLevelShift`).
  Quests and mobs move with `sql/fixes/world/2026_12_13_90_northrend_level_window.sql`.
- [`tools/bfa/ahbot-market.patch`](tools/bfa/ahbot-market.patch): auction house bot always stocks
  profession crafts and their materials (`AuctionHouseBot.Market.Staples`), prices drift daily
  (`AuctionHouseBot.Market.Swing`), stack prices are per unit, and the bot buys stackable goods.
- [`tools/bfa/build_extractors.sh`](tools/bfa/build_extractors.sh): builds just the extractors, portably.
- [`tools/bfa/make_build_info.sh`](tools/bfa/make_build_info.sh): recreates a missing `.build.info` in
  a repacked 8.3.7 client so the extractors can open it.
- [`tools/bfa/install_databases.sh`](tools/bfa/install_databases.sh): imports the auth, characters,
  world and hotfixes dumps, plain, compressed or split.
- [`tools/bfa/configure.sh`](tools/bfa/configure.sh): writes `worldserver.conf` and `bnetserver.conf`
  for a Linux install.
- [`client/ZRProfessions`](client/ZRProfessions/README.md): a client addon that lets trainers teach up to 4
  primary professions (the 8.3.7 client UI stops at 2 even when the server allows more) and lists them all
  with `/profs`.
- [`client/ZRChatFilter`](client/ZRChatFilter/README.md): a client addon that hides the WoW Circle
  client's own `.ticket CU...` and `.addon load` lines from chat (`/zrcf`).
- [`client/ZRProximity`](client/ZRProximity/README.md): a client addon that shows nameplates only for units
  that are close, targeted, under the mouse or fighting you (`/zrp`).
- `client/BugTabs`, `client/FishingBuddy`, `client/Sorted`: third-party addons patched to run without
  Lua errors on the 8.3.7 client (guide section 9, "Patched third-party addons").
- [`tools/npc-designer`](tools/npc-designer/README.md): a desktop app for designing vendor NPCs (items,
  prices, model, faction) with a merchant window preview, exporting SQL for BFA, Pandaria 5.4.8 or WotLK 3.3.5.

Status: verified end to end on a Debian 13 VM (build, databases, client data, login and entering the
world from another machine), 2026-10-09.

The layout follows our Pandaria 5.4.8 build, [zrpandaria548](https://github.com/xxciv/zrpandaria548).
