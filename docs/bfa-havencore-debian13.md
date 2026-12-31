# Building BFA-HavenCore on Debian 13

Core: <https://github.com/HavenWoW/BFA-HavenCore> (GPL-3.0, Battle for Azeroth 8.3.7 build 35662,
a TrinityCore derivative).

This guide builds the core natively on a fresh Debian 13 (trixie) VM, imports its four databases,
prepares client data and starts the servers. Upstream documents Windows with Visual Studio 2022, plus an
experimental Docker build on Ubuntu 24.04 with GCC 13 that leaves the map extractors switched off.
Debian 13 ships GCC 14, CMake 3.31 and no MySQL, so a few steps differ. The layout follows our
[Pandaria 5.4.8 guide](https://github.com/xxciv/zrpandaria548/blob/main/docs/pandaria-debian13.md).

**What was verified, and how.** Every step up to the databases was reproduced with the toolchain
versions Debian 13 ships (GCC 14.2, Boost 1.83, CMake 3.31.6) against MySQL 8.4.11. The build ran on
an Ubuntu 24.04 host with those exact versions, because Debian's package mirrors weren't reachable from
the build machine. The core, the scripts and all four extractors compile with the fixes in step 3; the
dumps in this repo import cleanly; `worldserver` applies all 261 `sql/updates` files without an error
and then stops at the missing client data; `bnetserver` starts fully and serves the realm. Extracting
client data and logging in with a client need an 8.3.7 client and were not run (see
[step 11](#11-status)).

## 0. VM sizing

| | Minimum | Comfortable |
|---|---|---|
| CPU | 4 cores | 8 cores |
| RAM | 8 GB | 16 GB |
| Disk | 60 GB | 100 GB (source + build + databases + extracted client data) |

The full compile took 39 minutes on 4 cores with 16 GB RAM (`-j4`). The default `RelWithDebInfo`
build keeps debug information for crash backtraces, so it is big: the build directory reaches about
20 GB and `worldserver` alone is 2.1 GB. The client itself doesn't need to be on the VM: extraction
(step 6) runs on the machine that has it, which needs room for the client (about 60 GB) plus the
extracted data, and several hours for the movement maps.

## 1. Build tools and libraries

```sh
sudo apt update
sudo apt install -y git cmake ninja-build g++ tmux unzip xz-utils gnupg wget \
  libssl-dev libbz2-dev libreadline-dev libncurses-dev zlib1g-dev \
  libboost-dev libboost-filesystem-dev libboost-program-options-dev \
  libboost-regex-dev libboost-locale-dev
```

The project needs CMake 3.27 or newer (Debian 13 has 3.31.6), Boost 1.74 or newer (1.83),
OpenSSL 3 (3.5) and GCC 11 or newer (14.2). Those four Boost components are the ones the build asks for.

## 2. MySQL 8.4 LTS (not MariaDB)

Upstream requires MySQL 8.0 or newer and recommends 8.4. Debian 13 only packages MariaDB, so install
MySQL 8.4 LTS from Oracle's APT repository, the same way as for Pandaria. Don't install MariaDB packages
alongside it. Only MySQL was tested with this core.

1. Download the repository setup package `mysql-apt-config_*_all.deb` (0.8.36 or newer) from
   <https://dev.mysql.com/downloads/repo/apt/>.
2. Install it and select **mysql-8.4-lts** when asked:
   ```sh
   sudo dpkg -i mysql-apt-config_*_all.deb
   sudo apt update
   sudo apt install -y mysql-server libmysqlclient-dev
   ```
3. Server settings: a packet size big enough for the dumps, and the core's own expectation of a
   non-strict SQL mode (the same settings as upstream's Docker setup and our Pandaria server):
   ```sh
   sudo tee /etc/mysql/mysql.conf.d/bfa.cnf <<'EOF'
   [mysqld]
   sql_mode             = NO_ENGINE_SUBSTITUTION
   max_allowed_packet   = 1G
   wait_timeout         = 28800
   character-set-server = utf8mb4
   collation-server     = utf8mb4_unicode_ci
   EOF
   sudo systemctl restart mysql
   ```
4. A database user for the server, allowed on the four `bfa_*` databases. Oracle's installer asks for
   a MySQL root password; log in with it (`-p` prompts for it):
   ```sh
   mysql -u root -p -e "CREATE USER 'bfa'@'localhost' IDENTIFIED BY 'choose-a-password';
     GRANT ALL PRIVILEGES ON \`bfa\\_%\`.* TO 'bfa'@'localhost';"
   ```
   The updater in step 7 creates and alters tables, so the user needs full rights on those databases.

## 3. Source and fixes

```sh
mkdir -p ~/bfa && cd ~/bfa
git clone https://github.com/HavenWoW/BFA-HavenCore.git source
git clone -b main https://github.com/xxciv/zrbfacore.git tools-repo
cd source
git apply ../tools-repo/tools/bfa/bfa-linux-fixes.patch
git apply ../tools-repo/tools/bfa/profession-skill-sync.patch
git apply ../tools-repo/tools/bfa/deadmines-fixes.patch
git apply ../tools-repo/tools/bfa/dungeon-scale.patch
git apply ../tools-repo/tools/bfa/ragefire-fixes.patch
git apply ../tools-repo/tools/bfa/shadowfang-fixes.patch
git apply ../tools-repo/tools/bfa/player-search.patch
git apply ../tools-repo/tools/bfa/stealth-pull.patch
git apply ../tools-repo/tools/bfa/random-target.patch
git apply ../tools-repo/tools/bfa/transmog-collection.patch
git apply ../tools-repo/tools/bfa/loot-fixes.patch
git apply ../tools-repo/tools/bfa/scenario-debug.patch
git apply ../tools-repo/tools/bfa/wailing-caverns-fixes.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-xp.patch
git apply ../tools-repo/tools/bfa/dungeon-boss-loot.patch
git apply ../tools-repo/tools/bfa/blackfathom-layouts.patch
git apply ../tools-repo/tools/bfa/dungeon-spell-fixes.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-quest-xp.patch
git apply ../tools-repo/tools/bfa/spell-corrections.patch
git apply ../tools-repo/tools/bfa/open-lock-crash.patch
git apply ../tools-repo/tools/bfa/scarlet-halls.patch
git apply ../tools-repo/tools/bfa/scarlet-monastery.patch
git apply ../tools-repo/tools/bfa/battle-pet-slots.patch
git apply ../tools-repo/tools/bfa/battle-pet-journal.patch
git apply ../tools-repo/tools/bfa/battle-pet-player-flags.patch
git apply ../tools-repo/tools/bfa/battle-pet-level-achievements.patch
git apply ../tools-repo/tools/bfa/core-branding.patch
git apply ../tools-repo/tools/bfa/razorfen-downs.patch
git apply ../tools-repo/tools/bfa/battle-pet-achievements.patch
git apply ../tools-repo/tools/bfa/battle-pet-trainers.patch
git apply ../tools-repo/tools/bfa/transmog-apply.patch
git apply ../tools-repo/tools/bfa/holiday-schedule.patch
git apply ../tools-repo/tools/bfa/darkmoon-faire-gossip.patch
git apply ../tools-repo/tools/bfa/darkmoon-race.patch
git apply ../tools-repo/tools/bfa/goober-quest-credit.patch
git apply ../tools-repo/tools/bfa/skinning-tiers.patch
git apply ../tools-repo/tools/bfa/gathering-tier-locks.patch
if grep -q SetQuestSlotObjectiveFlag src/server/game/Entities/Player/Player.h; then git apply ../tools-repo/tools/bfa/quest-objective-flags-upstream.patch; else git apply ../tools-repo/tools/bfa/quest-objective-flags.patch; fi
git apply ../tools-repo/tools/bfa/mulgore-bristleback-fight.patch
git apply ../tools-repo/tools/bfa/quest-complete-window.patch
git apply ../tools-repo/tools/bfa/quest-empty-progress.patch
git apply ../tools-repo/tools/bfa/quest-autocomplete-turnin.patch
git apply ../tools-repo/tools/bfa/quest-list-accept.patch
git apply ../tools-repo/tools/bfa/quest-gossip-accept.patch
git apply ../tools-repo/tools/bfa/transmog-reapply.patch
git apply ../tools-repo/tools/bfa/spell-teleport-combat.patch
git apply ../tools-repo/tools/bfa/npc-spell-power-cost.patch
git apply ../tools-repo/tools/bfa/scholomance.patch
git apply ../tools-repo/tools/bfa/instance-scenario-cleanup.patch
git apply ../tools-repo/tools/bfa/transport-phase-visibility.patch
git apply ../tools-repo/tools/bfa/dire-maul-west.patch
git apply ../tools-repo/tools/bfa/uldaman.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-guardians.patch
git apply ../tools-repo/tools/bfa/dire-maul-north.patch
git apply ../tools-repo/tools/bfa/guild-progression.patch
git apply ../tools-repo/tools/bfa/client-ticket-poll.patch
git apply ../tools-repo/tools/bfa/quest-gossip-options.patch
git apply ../tools-repo/tools/bfa/weapon-attack-power.patch
git apply ../tools-repo/tools/bfa/attack-power-debug.patch
git apply ../tools-repo/tools/bfa/weapon-slot-attack-power.patch
git apply ../tools-repo/tools/bfa/staged-npc-battles.patch
git apply ../tools-repo/tools/bfa/lost-isles-zapnozzle.patch
git apply ../tools-repo/tools/bfa/smartai-passive-escort.patch
git apply ../tools-repo/tools/bfa/archaeology.patch
git apply ../tools-repo/tools/bfa/zandalari-bwemba-spirit.patch
git apply ../tools-repo/tools/bfa/wild-pet-zone-level.patch
git apply ../tools-repo/tools/bfa/stratholme.patch
git apply ../tools-repo/tools/bfa/expansion-xp-gate.patch
git apply ../tools-repo/tools/bfa/pick-lock-level.patch
git apply ../tools-repo/tools/bfa/zulfarrak.patch
git apply ../tools-repo/tools/bfa/blackrock-depths.patch
git apply ../tools-repo/tools/bfa/terrain-status-no-gridmap.patch
git apply ../tools-repo/tools/bfa/loot-guid.patch
git apply ../tools-repo/tools/bfa/cannonball-runner.patch
git apply ../tools-repo/tools/bfa/taxi-nearest-node.patch
git apply ../tools-repo/tools/bfa/hellfire-tower-skirmish.patch
git apply ../tools-repo/tools/bfa/terokkar-tower-skirmish.patch
git apply ../tools-repo/tools/bfa/tower-skirmish-class-pool.patch
git apply ../tools-repo/tools/bfa/shutdown-zone-script.patch
git apply ../tools-repo/tools/bfa/tower-skirmish-all-classes.patch
git apply ../tools-repo/tools/bfa/lfg-outleveled-dungeons.patch
git apply ../tools-repo/tools/bfa/personal-xp-rate.patch
git apply ../tools-repo/tools/bfa/loot-conditions.patch
git apply ../tools-repo/tools/bfa/pilgrims-bounty-turkey-tracker.patch
git apply ../tools-repo/tools/bfa/wandering-isle-exit-poles.patch
git apply ../tools-repo/tools/bfa/air-force-bots-hostile-only.patch
git apply ../tools-repo/tools/bfa/ramparts-nazan-engage.patch
git apply ../tools-repo/tools/bfa/blood-furnace-channelers.patch
git apply ../tools-repo/tools/bfa/broggok-lever-unstealth.patch
git apply ../tools-repo/tools/bfa/broggok-breather.patch
git apply ../tools-repo/tools/bfa/zangarmarsh-beacon-skirmish.patch
git apply ../tools-repo/tools/bfa/fishing-tiers.patch
git apply ../tools-repo/tools/bfa/broken-isles-level-message.patch
git apply ../tools-repo/tools/bfa/old-hillsbrad-event.patch
git apply ../tools-repo/tools/bfa/fumping-summons.patch
git apply ../tools-repo/tools/bfa/big-bone-worm-fumping.patch
git apply ../tools-repo/tools/bfa/quest-reward-scaling.patch
git apply ../tools-repo/tools/bfa/shadow-labyrinth-hellmaw.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-heroic.patch
git apply ../tools-repo/tools/bfa/shadow-labyrinth-solo.patch
git apply ../tools-repo/tools/bfa/shadow-labyrinth-scenario.patch
git apply ../tools-repo/tools/bfa/northrend-level-shift.patch
git apply ../tools-repo/tools/bfa/shattered-halls-faction-camps.patch
git apply ../tools-repo/tools/bfa/shattered-halls-nethekurse.patch
git apply ../tools-repo/tools/bfa/shattered-halls-nethekurse-aggro.patch
git apply ../tools-repo/tools/bfa/mechanar-pathaleon.patch
git apply ../tools-repo/tools/bfa/steamvault-main-chambers-door.patch
git apply ../tools-repo/tools/bfa/black-morass-scenario.patch
git apply ../tools-repo/tools/bfa/black-morass-rift-pace.patch
git apply ../tools-repo/tools/bfa/arcatraz-skyriss-domination.patch
git apply ../tools-repo/tools/bfa/arcatraz-prison-wipe.patch
git apply ../tools-repo/tools/bfa/group-quest-scale.patch
git apply ../tools-repo/tools/bfa/halaa-skirmish.patch
git apply ../tools-repo/tools/bfa/nagrand-corki-cages.patch
git apply ../tools-repo/tools/bfa/sethekk-anzu-brood.patch
git apply ../tools-repo/tools/bfa/halaa-reset-timer.patch
git apply ../tools-repo/tools/bfa/crystalforge-gossip.patch
git apply ../tools-repo/tools/bfa/gossip-object-distance.patch
git apply ../tools-repo/tools/bfa/apexis-reprisal-damage.patch
git apply ../tools-repo/tools/bfa/loot-currency.patch
git apply ../tools-repo/tools/bfa/holiday-worldstates.patch
git apply ../tools-repo/tools/bfa/winter-veil-solo.patch
git apply ../tools-repo/tools/bfa/winter-veil-reindeer.patch
git apply ../tools-repo/tools/bfa/winter-veil-flyers.patch
git apply ../tools-repo/tools/bfa/emote-criteria.patch
git apply ../tools-repo/tools/bfa/toy-use-criteria.patch
git apply ../tools-repo/tools/bfa/gossip-close-keep.patch
git apply ../tools-repo/tools/bfa/chest-quest-activate.patch
git apply ../tools-repo/tools/bfa/sai-summon-go-wild.patch
git apply ../tools-repo/tools/bfa/ahbot-market.patch
git apply ../tools-repo/tools/bfa/hidden-combat-drop.patch
git apply ../tools-repo/tools/bfa/fel-reaver-destroy-infernal.patch
git apply ../tools-repo/tools/bfa/besieged-infernal-attackers.patch
git apply ../tools-repo/tools/bfa/to-legion-hold-disguise.patch
```

Upstream is built with MSVC, which accepts two things GCC 14 doesn't, and its CMake can't build the
extractors without the servers. The patch fixes exactly those, in four files:

| File | Fix |
|---|---|
| `dep/CascLib/src/common/Sockets.cpp` | keep `getaddrinfo`'s result as `int`: comparing it, as unsigned, with `case EAI_AGAIN:` (-3) is a narrowing error. This only breaks the extractors (`TOOLS=1`), which upstream's Docker build turns off. |
| `dep/CMakeLists.txt` | build `argon2` and `short_alloc` whenever `src/common` is built: `common` links both, but they were only added with the servers, so a tools-only build (`-DSERVERS=0 -DTOOLS=1`) failed |
| `src/server/scripts/BrokenIsles/boss_levantus.cpp` | include `CellImpl.h`, which defines `Cell::VisitAllObjects` |
| `src/server/scripts/Draenor/GrimrailDepot/grimrail_depot.cpp` | the same include |

Without the two script fixes everything compiles, but linking `worldserver` fails with
`undefined reference to Cell::VisitAllObjects<Trinity::UnitListSearcher<Trinity::AnyFriendlyUnitInObjectRangeCheck>>`.
MSVC finds a copy of that template elsewhere; GCC needs the definition in the file that uses it.

`profession-skill-sync.patch` is a gameplay fix, not a build fix. Since BFA every profession has a skill
per expansion (Classic Herbalism, Outland Herbalism, ...) under the profession's own skill (Herbalism).
Gathering and crafting raise the expansion skill, but the client checks herb and ore nodes against the
profession skill, which upstream only updates when a skill is set directly (training, `.setskill`). So
Herbalism stayed where it was trained while Classic Herbalism rose, and nodes stayed orange and then
refused ("Requires Herbalism 50" at Classic Herbalism 59). The patch updates the profession skill on
every skill-up too, in `Player::UpdateSkillPro` (`Player.cpp`). Verified in game: Herbalism now rises
with Classic Herbalism. The profession skill follows the highest of its expansion skills, not the one
that changed last: upstream copied whichever expansion skill was set last, so learning Cataclysm
Skinning (1/75) dropped Skinning to 1 and the server refused to skin anything (skinning is checked
against the profession skill too; fix verified in game). A character from before the patch catches up at its next skill-up,
or at once with `.setskill 182 <value> 300` (186 for Mining, 393 for Skinning), using the value of
its highest expansion skill. A lower expansion skill never lowers the profession skill: Classic
Inscription and Classic Engineering recipes raise the profession skill itself, so learning Cataclysm
Inscription at 1 would otherwise have reset Inscription to 1.

`skinning-tiers.patch` skins each beast with its own expansion's skill, as on retail 8.3.7, and skinning
it raises that skill. Upstream checked every beast against the profession skill (393) at 5 skill per
level and always raised Classic Skinning, so beasts above level 60 (400 and more for Cataclysm) could
never be skinned, and the expansion skills never moved. What each expansion needs now:

| Expansion | Skill (ID) | Beasts it covers | Skill needed by beast level |
|---|---|---|---|
| Classic | Classic Skinning (2564), max 300 | `HealthScalingExpansion` 0 and level 1-60 | unchanged: 1-10 any, 15: 50, 20: 100, 30: 150, 40: 200, 50: 250, 60: 300 (`(level-10)*10` below 100 skill, `level*5` from 100) |
| Outland | Outland Skinning (2563), max 75 | expansion 1, or level 61-70 | 58: 1, 60: 9, 62: 17, 64: 25, 66: 33, 68: 41, 70: 50 |
| Northrend | Northrend Skinning (2562), max 75 | expansion 2, or level 71-80 | 68: 1, 70: 9, 72: 17, 74: 25, 76: 33, 78: 41, 80: 50 |
| Cataclysm | Cataclysm Skinning (2561), max 75 | expansion 3, or level 81-85 | 80: 1, 81: 10, 82: 20, 83: 30, 84: 40, 85: 50 |
| Pandaria | Pandaria Skinning (2560), max 75 | expansion 4, or level 86-90 | 85: 1, 86: 10, 87: 20, 88: 30, 89: 40, 90: 50 |
| Draenor | Draenor Skinning (2559), max 100 | expansion 5, or level 91-100 | 90: 1, 92: 15, 94: 30, 96: 45, 98: 60, 100: 75 |
| Legion | Legion Skinning (2558), max 100 | expansion 6, or level 101-110 | 98: 1, 100: 13, 102: 25, 104: 38, 106: 50, 108: 62, 110: 75 |
| Kul Tiran | Kul Tiran Skinning (2557), max 150 | expansion 7, or level 111 and up | 110: 1, 112: 25, 114: 50, 116: 75, 118: 100, 120: 125 |

"Expansion N" is the creature's `creature_template.HealthScalingExpansion`. Many templates leave it at 0
whatever their level, so a 0 above level 60 picks the expansion by `minlevel` instead (the level ranges
in the third column). Outside those levels, a beast below its expansion's first level needs 1, and one above its
last level needs the same as the last level. For every expansion except Classic the requirement rises
evenly from 1 at the first level to the skill's max minus 25 at the last. The max is read from your
character, so the Draenor, Legion and Kul Tiran columns assume maxes of 100, 100 and 150; if your
character shows a different max, the top of the range is that max minus 25. Learning the
expansion's skill from a trainer is enough to start: with it at 1 you can skin that expansion's
lowest beasts.

The new code is in `src/server/game/Spells/SkinningTiers.h`, used by `Spell::CheckCast` (the check)
and `Spell::EffectSkinning` (the skill-up). Beasts skinned with Herbalism, Mining or Engineering are
unchanged.

Herb and ore nodes get the same treatment from `gathering-tier-locks.patch` and two SQL fixes. In the
8.3.7 `Lock.db2` almost every node from Outland to Legion uses the plain Herbalism or Mining lock with
the old 1-600 skill (Lichbloom 425, Twilight Jasmine 525, Golden Lotus 550), which the client checks
against the profession skill. That skill can't go above 300, so those nodes could never be gathered,
and gathering only raised Classic Herbalism and Mining. The same file has Blizzard's own lock for each
expansion's herbs (2856 Outland to 2861 Legion) and ore (2864 to 2869): the expansion's lock type, whose
gather spell the trainer teaches with the expansion skill, plus a plain Herbalism or Mining slot, both
with no skill number. Kul Tiran nodes, Cinderbloom, Rich Elementium and Blackrock already use them.
The world fix points 93 node templates at them, and the hotfix fix caps the two Classic ore locks that
asked for 305 and 310 at 300:

```sh
mysql -u root -p bfa_hotfixes < ~/bfa/tools-repo/sql/fixes/hotfixes/2026_11_08_00_gathering_tier_locks.sql
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_08_00_gathering_tier_locks.sql
```

Then restart `worldserver` and delete the client's `Cache` folder (it keeps the old node data). The
patch does two things in the core:

- `Spell::CanOpenLock` (`Spell.cpp`) never opens a lock through its plain Herbalism or Mining slot when
  the lock also has an Outland to Kul Tiran slot, so Classic Herbalism or Mining alone can't gather
  expansion nodes; the client then says "Requires Northrend Herbalism" (or whichever expansion). The
  client uses the expansion's gather spell when you know it.
- `AuraEffect::HandleAuraTrackResources` (`SpellAuraEffects.cpp`): the client tracks an expansion node
  by its expansion lock type, so Find Herbs and Find Minerals now also mark Herbalism 32-39 and Mining
  40-47 (upstream marked only 2 and 3, and no expansion node showed on the minimap).

A node's expansion comes from where it spawns, and it needs only that expansion's skill learned. Each
gathering node also gets a difficulty, which sets its colour and how often it gives a skill-up: its old
skill scaled over the expansion's old range to 1 up to the expansion skill's max minus 25. The main
nodes' difficulty:

| Expansion | Herbs (difficulty) | Ore (difficulty) |
|---|---|---|
| Classic | unchanged | unchanged; Small/Large Obsidian Chunk and Arcanite Lode 300 (were 305 and 310) |
| Outland (Outland Herbalism/Mining) | Felweed, Dreaming Glory (most nodes), Terocone, Netherbloom, Nightmare Vine, Mana Thistle, Blindweed 1; Dreaming Glory (old 315) 10; Ragveil 17; Flame Cap 23; Ancient Lichen 27; Netherdust Bush 33 | Fel Iron, Adamantite, Rich Adamantite, Khorium, Nethercite 1; Ancient Gem Vein 50 |
| Northrend | Goldclover 1, Firethorn 5, Tiger Lily 13, Talandra's Rose 18, Adder's Tongue 25, Frozen Herb 25-32, Lichbloom 37, Icethorn 42, Frost Lotus 50 | Cobalt 1, Rich Cobalt 13, Saronite 25, Rich Saronite 37, Titanium and Pure Saronite 50 |
| Cataclysm | Cinderbloom (already per expansion, no requirement), Stormvine and Azshara's Veil 1, Heartblossom 25, Whiptail 37, Twilight Jasmine 50 | Obsidium 1, Rich Obsidium 13, Elementium 25, Pyrite and Rich Pyrite 50; Rich Elementium already per expansion, no requirement |
| Pandaria | Green Tea Leaf, Silkweed, Rain Poppy, Fool's Cap 1; Golden Lotus 25; Snow Lily and Sha-Touched Herb 37 | Ghost Iron, Kyparite, Trillium and their rich nodes 1 |
| Draenor | Frostweed, Fireweed, Gorgrond Flytrap, Starflower, Nagrand Arrowbloom, Talador Orchid 1 | True Iron, Rich True Iron, Rich Blackrock, Smoldering True Iron 1; Blackrock already per expansion, no requirement |
| Legion | Aethril, Dreamleaf, Foxflower, Fjarnskaggl, Starlight Rose, Felwort, Fel-Encrusted Herb 1 | Leystone, Felslate and their rich nodes and seams 1 |
| Kul Tiran | unchanged (already per expansion) | unchanged (already per expansion) |

Every one of these needs only its expansion's skill learned. Quest objects that also open without the
skill (by kneeling, or with a quest item) are left alone. The world fix lists every node, its old skill
and its new difficulty.

To learn the expansion skills you need a trainer that teaches them, and on this database none taught
Outland, Northrend, Pandaria, Draenor or Legion for any profession (only some taught Cataclysm). A third
world fix makes every trainer of a profession teach its Outland to Legion skills next to the Classic one
(10 copper each, needs the profession). Kul Tiran stays with the Kul Tiras and Zandalar trainers, and
fishing trainers already teach every expansion. It also points the herbalism trainers in Outland,
Northrend, both Dalarans and a few Classic towns at the herbalism list (they used a list that doesn't
exist, so they taught nothing), and Grix "Ironfists" Barlow at his own Kul Tiran blacksmithing list:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_09_00_profession_tier_trainers.sql
```

A fourth world fix makes the trainers actually open that list. The core picks a trainer's list by the
gossip option you click; when no `creature_trainer` row matches that option it falls back to the old
`npc_trainer` list, which has no expansion skills. 266 profession trainers (Rorelien and Ruak Stronghorn
among them) had no row for the option they show. It also points the Boralus trainers at the Kul Tiras
lists, so they teach Classic to Kul Tiran:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_09_01_profession_trainer_options.sql
```

A fifth world fix gates each expansion's skill by that expansion's level (Outland 58, Northrend 68,
Cataclysm 80, Pandaria 85, Draenor 90, Legion 98; Classic stays 5 and Kul Tiran 110). Run it after the
other two, and again if you ever re-run them:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_09_02_profession_tier_levels.sql
```

Then restart `worldserver`. `PATCHNOTES.md` (2026-11-09) lists every profession trainer by zone.

A sixth world fix gives every crafting trainer the full set of Classic to Pandaria trainer recipes, each
needing its own expansion skill at the level it is learned at (Rough Grinding Stone at Classic
Blacksmithing 25). Most trainers used lists that asked for the wrong skill level and had no Outland,
Northrend or Pandaria recipes:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_15_80_profession_trainer_recipes.sql
```

Then restart `worldserver`. Draenor and Legion recipes are not sold by trainers.

`deadmines-fixes.patch` collects the fixes for The Deadmines (map 36):

- Seven trash scripts in `boss_vanessa_vancleef.cpp` (Ogre Henchman, Defias Shadowguard, Defias
  Enforcer, Defias Envoker, Goblin Overseer, Defias Blood Wizard, and Oaf Lackey, which also runs
  Helix's Lumbering Oaf) never called `UpdateVictim()`. They went into combat but never picked a
  target, so they stood still and took hits. The patch adds the call. It also lets the Oaf's
  Enrage and the Overseer's Threatening fire at low health (both flags started out already used).
- The boss doors (Glubtok, Helix, Foe Reaper, and the Iron Clad Door once Ripsnarl is dead) now
  open again when they are re-created. Boss kills are saved, but upstream only opened a door at
  the moment its boss died, so after a `worldserver` restart, or once an empty area had unloaded,
  the doors were shut again behind dead bosses.
- Foe Reaper 5000 wakes up even when a Defias Reaper is killed in one hit. Each reaper is meant
  to stop at 10% health and energize him. The health check subtracted the hit from the reaper's
  health as an unsigned number, so a hit bigger than the remaining health wrapped around and
  killed the reaper outright, and Foe Reaper stayed asleep. He now wakes once every Defias Reaper
  and Defias Watcher in the room is disabled, instead of after any four of the six, which could
  start the fight with two reapers still attacking.
  He can't be hit before he wakes, so a stray hit can't pull him early and reset the reapers, and a
  burnt-out reaper or watcher drops out of combat instead of keeping players in it.
  Once awake he waits up to 5 minutes to be pulled (attack him or walk into his aggro range), so a
  solo player can recover first and a stealthed player doesn't make him reset on the spot. If nobody
  pulls him, he powers down and the four Defias Reapers come back.
- Foe Reaper 5000 chases his target the whole fight. He used to pick a target only during his
  abilities and stand still in between. Overdrive now lasts 10 seconds, during which he stops
  attacking and wanders the room spinning, as on retail. It used to never end. After Harvest he
  returns to his normal speed instead of crawling at 2 yards per second for the rest of the fight.
- Helix Gearbreaker no longer melees from the Lumbering Oaf's back (he swings every 0.5 s, on top
  of the Oaf's own hits). The Oaf lets a grabbed player go if its charge doesn't happen, instead of
  carrying them until the next grab. The Oaf only gets this script with
  `2026_10_11_01_deadmines_lumbering_oaf_helix.sql` below. After a wipe Helix walks home before
  he mounts a new Oaf, instead of mounting one halfway and never finishing his reset.
- Admiral Ripsnarl summons Vapors every 3.5 seconds only while he is hidden in the fog, then every
  12 seconds. Before, once the fog rolled in at 75% he summoned one every 3.5 seconds for the rest of
  the fight. He also comes back out of the fog once per vanish: when both his timer and the
  four-vapor count brought him back, his Swipe ran twice as often from then on.
- The Mine Bunnies' Drunken Haze keeps its 10-second snare and slow but no longer sets the player's
  drunk level to 100, which lasted about 15 minutes with no debuff shown. The script only takes
  effect with `2026_10_12_00_deadmines_mine_bunny_drunken_haze.sql` below.
- One fix is core-wide, in `CreatureAI.cpp`: a creature with no target left now resets even when
  its combat has already ended. When the last player died, combat ended but the creature stayed
  "engaged" next to the corpse. A boss then kept its encounter running, which greys out Release
  Spirit ("A member of your group is in combat") and keeps the boss pulling anyone who comes back.
  Upstream TrinityCore resets here too. HavenCore had narrowed it to creatures far from their spawn.

`dungeon-scale.patch` scales 5-man dungeon creatures to the number of players inside, so one player can
clear a dungeon built for five. Solo, trash has 30% of its health and deals 30% of its damage, bosses
35% (the final boss 40% health), rising in a straight line to stock values at 5 players. No single hit
from a scaled creature takes more than 35% of your max health. It is ZRPandaria's DungeonScale, ported
without its honor rewards; set it up with "Solo dungeons" in step 9. Core files touched:
`ScriptMgr.h` / `ScriptMgr.cpp` (a new `AllCreatureScript` hook type: creature added, removed, level
set), `Creature.cpp` (calls the three hooks), `solocraft.cpp` (the scaling script, added at the end of
the file so the patch creates no new files), `custom_script_loader.cpp` (registers it) and
`worldserver.conf.dist` (the `DungeonScale.*` settings). `ScriptMgr.h` is in the precompiled headers,
so applying it rebuilds nearly everything.

`ragefire-fixes.patch` collects the fixes for Ragefire Chasm (map 389). For No Man Left Behind and No
Orc Left Behind, only the prisoners behind the Suspicious Rock and in the Inconspicuous Crate could be
rescued, plus the three caged beside Lava Guard Gordoth if their cage could be clicked. The others
couldn't be selected at all, so the quest could stop short of 5. Every SI:7 Ranger and Kor'kron Scout
that isn't hidden behind the rock or the crate can now be rescued by talking to it, and a caged one
opens its cage on the way out. It only takes effect with
`2026_10_15_00_ragefire_rescue_prisoners.sql` below.

`shadowfang-fixes.patch` collects the fixes for Shadowfang Keep (map 33). The keep has an Alliance
version of its allies (Packleader Ivar Bloodfang and his worgen) and a Horde version (Deathstalker
Commander Belmont and the Forsaken), with one copy for every stage of the run, and the database spawns
all of them at once. The instance script now shows only the copies for the team in the instance and the
bosses already killed, and keeps the rest out of sight. Baron Silverlaine and Commander Springvale were
never saved as killed, which this also fixes. It only takes effect with
`2026_10_15_01_shadowfang_faction_troops.sql` below.

`player-search.patch` fixes `WorldObject::SelectNearestPlayer` and `SelectNearestPlayers` in `Object.cpp`.
They searched only the part of the map grid that holds creatures and objects, so they never found a
player; about 170 scripts use them. It now searches the player part, as upstream TrinityCore does.

`stealth-pull.patch` builds on the `CreatureAI::UpdateVictim` change in `deadmines-fixes.patch`, so apply it
after that one. A mob can't see a stealthed player behind it, so after an opener from stealth (with
Subterfuge, stealth lasts 3 more seconds) it had no target it could attack and evaded at once. It now
waits while a living player who has threat on it is only hidden from it. Vanish wipes that threat, so
vanishing still resets the fight.

`random-target.patch` fixes `UnitAI::DoCastRandom`, which scripts use to cast at a random player. It
passed its aura filter where `SelectTarget` expects "include the tank", so the player a boss was fighting
was never picked. Solo, that means those spells were never cast.

`loot-fixes.patch` fixes loot tables that point to a shared reference table (world drops, most
green items, many boss and chest tables). `LootTemplate::Process` handed the referenced table on without
the looter, and `Loot::AddItem` throws away an item with no looter, so nothing from a reference ever
dropped. About 2,740 creature loot tables use one. The same patch makes every dungeon and raid boss drop
at least one item: when the normal rolls leave a boss with only gold (or only cloth and junk), one item
from its own table is added, picked by drop chance. It also lets a corpse be skinned once you've
taken everything you can see: an item hidden from you (a quest item for a quest you don't have) used to
keep the corpse from ever counting as looted.

`dungeon-boss-loot.patch` widens "boss" for that guarantee. The world database only lists some dungeons'
bosses (`instance_encounters`; Blackfathom Deeps and Ragefire Chasm have none), so a creature also
counts when the dungeon's scenario has an objective to kill it once ("Lady Anacondra defeated", and
optional bosses such as Kresh).

`blackfathom-layouts.patch` gives Blackfathom Deeps both of its layouts. The world database spawns the
classic one (Lady Sarevess, Gelihast, Twilight Lord Kelris...), while the client's Adventure Guide and
dungeon objectives describe the 6.0.2 redesign (Domina, Thruk, Twilight Lord Bathiel...). With
`sql/fixes/world/2026_10_17_03_blackfathom_redesign_layout.sql` both are spawned, and the instance shows
one: `Blackfathom.Layout` in `worldserver.conf` picks it for new instances (1, the redesign, by default),
and the Blackfathom Chronicler just inside the entrance switches it until the first boss of the run dies.
Either way, the bosses count for the dungeon's objectives.

`dungeon-spell-fixes.patch` makes two kinds of creature spells work that did nothing. Spells aimed with a
cone by entry (target 110) never picked a target, because the core's selection for them was commented
out; they now pick the caster's enemies in a cone, or what the spell's conditions name. And spells
whose dummy effect names the spell to cast (Piercing Rain, Foul Tempest and others in Blackfathom Deeps)
get `spell_gen_dummy_cast_base_points`, through
`sql/fixes/world/2026_10_18_01_blackfathom_redesign_spells.sql`.

`scenario-debug.patch` adds a GM command, `.debug scenario`. Dungeons in this client run a scenario:
the objective list on the right of the screen (Wailing Caverns has "Muyoh escorted", for one). Its steps
and criteria live in the client's db2 files, not the world database. Typed inside a dungeon, the command
lists each step, its criteria, what each one waits for (criteria type and the creature, event or spell
id) and the group's progress, so a missing credit can be traced. It changes nothing in game.

`scarlet-halls.patch` ports the Pandaria 5.4.8 Scarlet Halls scripts: the instance script (boss states,
doors, the Hooded Crusader who comes for the codex), Commander Lindon's archery hall, the kennel
hounds and buckets of dog food, and the three bosses. It needs
`sql/fixes/world/2026_10_23_05_scarlet_halls_rework.sql`, which brings in the spawns the dungeon was
missing and binds the scripts.

`scarlet-monastery.patch` does the same for Scarlet Monastery: the graveyard trash (Piles of Corpses,
Zombified Corpses, Centurions, Flamethrowers and their clickable Fuel Tanks), the Zealots, Thalnos,
Korloff, and Durand with Whitemane. It also adds the quest credit for the Blades of the Anointed, and
replaces the classic Headless Horseman script (map 189, which this client no longer has) with the
Monastery graveyard version: during Hallow's End the Pumpkin Shrine there summons him. It needs
`sql/fixes/world/2026_10_24_03_scarlet_monastery_rework.sql`, which swaps in the Pandaria spawns,
`2026_10_24_04_scarlet_monastery_fuel_tank_burning_man.sql`, `2026_10_24_05_headless_horseman.sql` and
`2026_10_24_06_scarlet_fuel_tank_encounters.sql`.

`wailing-caverns-fixes.patch` makes Muyoh's escort send the scenario event (582) behind the "Muyoh
escorted" objective when she reaches Naralex. The rest of the Wailing Caverns fixes are SQL, under
`sql/fixes/world` (see PATCHNOTES.md).

`transmog-collection.patch` makes transmog appearances collectable at all: upstream refuses every
item that has no row in `ItemSearchName.db2`, and with this client's data that is every item. It also
changes when appearances are learned. Stock 8.3.7 rules only
learn an appearance once the item is soulbound (so a Bind on Equip item has to be equipped first) and
only for armor and weapons the current character can wear at its current level. With the patch, an
appearance is learned as soon as the item reaches your bags or bank, from any source, for every armor
and weapon type. Items already in your bags and bank are learned at the next login. Appearances are
account wide, so an alt of the right class can use what another character picked up. Each part can be
switched back to stock with the `Transmog.*` settings (step 9, "Transmog collection"). Core files
touched: `CollectionMgr.cpp`, `Player.cpp` (`MoveItemToInventory`, for mail, trade, guild bank and
buyback), `World.h` / `World.cpp` (the three settings), `cs_debug.cpp` (`.debug transmog <item> [learn]`, which
says why an item isn't collected) and `worldserver.conf.dist`. `World.h` is in the
precompiled headers, so applying it rebuilds nearly everything.

`transmog-apply.patch` goes with it. Applying a transmog refused the whole request without a word when
one chosen appearance came from an item the character couldn't use, including one above the character's
level, which `transmog-collection.patch` now lets you collect. The check now follows the same
`Transmog.*` settings, and every refusal prints `Transmogrify refused: <reason>` in chat. It only touches
`TransmogrificationHandler.cpp` and needs `transmog-collection.patch` applied first.

`transmog-reapply.patch` fixes `Item::SetModifier` in `Item.cpp`. Setting an item modifier that was
already set returned without changing it, so a second transmog on the same item was charged but kept the
old appearance. It now changes the value in place. It touches no file the other patches change.

If `git apply` reports that a patch doesn't apply, upstream has changed one of those files. Check
whether it already contains the fix before applying the rest by hand.

`quest-objective-flags.patch` makes the quest log show objectives that are a flag rather than a
count: "scout" area triggers (The Fargodeep Mine), pet battle wins and criteria objectives. The
8.3.7 client reads them from the quest log's `ObjectiveFlags` field (`1 << StorageIndex`, called
`Field_10` in the core), but the core set bit `256 << StorageIndex` in `StateFlags`, the 7.x layout.
The server counted the objective and the quest could be turned in, but the tracker never ticked it.
Upstream HavenCore fixed the same two functions in 53d125a (2026-10-11), so on a checkout from
then on the patch no longer applies. `quest-objective-flags-upstream.patch` holds only the two parts
upstream lacks (clear the field when a quest slot is reused, and restore the flags at login). The
`if grep` line above picks the right one: upstream's fix declares `SetQuestSlotObjectiveFlag` in
`Player.h`.

`quest-complete-window.patch` stops the quest window from hanging after a turn-in (rewards given,
no Complete Quest button left) and from rushing through the next quest in a chain. After a turn-in
the core told the client to reopen the NPC's gossip for every gossip NPC and its quest list for every
quest giver, so the client sat waiting for a menu that never came, or picked the next quest itself.
It now sets those bits the way later TrinityCore does: gossip only for quests flagged
`QUEST_FLAGS_LAUNCH_GOSSIP_COMPLETE`, the next chain quest only when you can take it, and the quest
list only when the NPC still has something for you.

`quest-empty-progress.patch` stops the quest window from turning into an empty page with a
disabled Continue button. When you opened a quest you still had in progress at its NPC, the core
sent its progress page, even when the quest has no items to hand in and no progress text (no
`quest_request_items` row). That happened right after accepting such a quest, and whenever you
talked to the NPC again before finishing it. It now closes the window in that case.

`quest-autocomplete-turnin.patch` makes an auto-complete quest handed in at its NPC (Rite of the
Winds at Ahmo Thunderhorn) count as handed in to that NPC. The core booked it as if you had
completed it from your quest log, so the client lost track of the NPC: the next quest's window then
stayed open after Accept.

`quest-list-accept.patch` closes the quest window after you accept a quest picked from an NPC's
quest list (an NPC offering two or more quests, such as Ahmo Thunderhorn or Tonga Runetotem). The
client goes back to that list after Accept and ignored the plain close the core sent, so the details
page stayed open. The core now sends the NPC's updated quest list instead, as retail does, and only
closes the window when the NPC has nothing left to show.

`quest-gossip-accept.patch` does the same for NPCs whose quests sit in a gossip menu (an NPC that
both talks and gives quests, such as the Shen'dralar Ancient in Dire Maul). After Accept the core
sends that NPC's gossip menu again, the same menu you get by talking to it, instead of the plain
close the client ignored.

`quest-gossip-options.patch` keeps that re-sent menu usable. After Accept the client closes the quest
conversation, and the core took that as the end of the gossip menu too, so its options (a vendor's
"Let me browse your goods.", for example at Skorn Whitecloud) did nothing until the window was
closed and opened again. The menu now stays valid, and it is only closed straight away when it is a
single option the client would pick by itself (a flight master's map).

`lost-isles-zapnozzle.patch` gives Doc Zapnozzle (start of the Lost Isles, Don't Go Into the
Light!) someone to talk to. He is a fixed spawn here instead of being summoned for you, so his lines
had no target and the client printed "$n" instead of your name. He now talks to the player who turned
the quest in, or else the nearest player.

`smartai-passive-escort.patch` keeps passive escorts walking when they are pulled into a fight. The
caravan kodo you ride in Crossroads Caravan Pickup stopped dead as soon as a raider attacked you,
because threat on a vehicle's rider goes to the vehicle, and the SmartAI cancelled its movement when it
entered combat. A passive creature on a waypoint path now keeps going, and when the fight ends it
carries on to its next waypoint instead of walking back to where the path started. It only touches
`SmartAI.cpp`.

`archaeology.patch` makes Archaeology work. HavenCore took its archaeology code from AshamaneCore,
where it was commented out during the 8.0 merge because it used the old update fields, so no character
ever got a dig site and Survey did nothing. The patch rewrites `src/server/game/Archaeology/` on the
8.3.7 fields (`ResearchSites`, `ResearchSiteProgress`, `Research`): every continent with dig sites in
`archaeology_digsites` (Eastern Kingdoms, Kalimdor, Outland, Northrend, Pandaria, Draenor, Broken Isles)
gets 4 sites, checked against the site outlines in `QuestPOIPoint.db2`; Survey points to a find and
gives the site's race fragments; a site moves on after 3 finds (6 from Pandaria on); a race gets a
research project with its first fragments; Solve only takes fragments and keystones once the artifact
is made. It also adds `.debug archaeology`. The rest of the files it touches: `SpellEffects.cpp`
(Survey), `Spell.cpp` and `SpellHandler.cpp` (Solve), `Player.cpp/.h`, `UpdateField.h` (a setter for
the project list), `MiscPackets`, `Opcodes.cpp`, `MiscHandler.cpp`, `CriteriaHandler.cpp` and
`cs_debug.cpp`, plus `worldserver.conf.dist` (`Archaeology.DailyDigsiteRotation`, see the Archaeology section below).

`zandalari-bwemba-spirit.patch` adds a spell script for 96591 (Rise of the Zandalari, Stranglethorn):
Bwemba's spirit follows you through the chain and gives most of its quests, but the spell only
summons her once. While the aura is on you the script checks every 3 seconds, keeps one spirit, brings
her back to you when she was left behind (flight, teleport) and summons her again when she is gone
(relog, death). It only touches `zone_stranglethorn_vale.cpp` and needs the SQL
`2026_11_20_73_rise_of_the_zandalari.sql`.

`wild-pet-zone-level.patch` gives wild battle pets their zone's level. The core picks a wild pet's
level from its `battlepet_info` range, raised to the zone's `WildBattlePetLevelMin/Max` from
`AreaTable.db2`. A spawn loaded with its grid is set up before it is added to the world, when it has
no zone yet, so it skipped the zone range and came out at its `battlepet_info` level (1 for most wild
pets). Only respawns got the zone's level. It now looks the zone up from the spawn position when the
creature has none yet. It only touches `WildBattlePet.cpp`.

`stratholme.patch` gives Stratholme its dungeon scenario. Since Cataclysm map 329 holds two dungeons,
Main Gate (scenario 636, ends with Balnazzar) and Service Entrance (scenario 637, ends with Lord Aurius
Rivendare), and the `scenarios` table can link only one scenario to a map, so it linked none and
Stratholme had no objectives at all. The instance now picks the scenario when the first player enters:
the dungeon the group queued for in the Dungeon Finder, otherwise the entrance the player came in by.
The choice is saved with the instance. It also keeps the Brotherhood of the Light questgivers in
Balnazzar's hall (Crusade Commander Eligor Dawnbringer, Master Craftsman Wilhelm, Packmaster
Stonebruiser) hidden until Balnazzar dies; their copies at the entrance stay. It touches
`ScenarioMgr.h/.cpp` (a function that creates a given scenario for an instance), the Stratholme
instance script and `boss_dathrohan_balnazzar.cpp` (the classic Dathrohan script, which casts
Domination only while a second player is on him; Dathrohan is not spawned since Cataclysm, so this
changes nothing in game today). For the Service Entrance it sends the scenario events the dump's
scripts never could: one per Ash'ari Crystal destroyed (5167) and one per abomination killed in
Slaughter Square (5211). The Slaughter Square portcullises open after the third crystal. Ramstein
the Gorger appears once the nine abominations are dead, together with the Argent Crusade's forward
group in the square (Crusade Commander Korfax, the mounted crusaders and the second set of
questgivers). The Black Guard Sentries and Lord Aurius Rivendare appear once Ramstein dies. The
sentries come one at a time: the others hold their post, can't be attacked, and the next steps up
when the last one dies. Ramstein's death releases 15 Mindless Undead instead of 30
(`boss_ramstein_the_gorger.cpp`). The counts are saved with the instance.

`expansion-xp-gate.patch` stops experience at the old level caps until the character moves on to the
next expansion. At 60 a character gets no more experience until they turn in a quest in Outland (or
Through the Dark Portal), at 70 a quest in Northrend, at 80 one in the Cataclysm zones (Mount Hyjal,
Vashj'ir, Deepholm, Uldum, Twilight Highlands, Tol Barad), at 85 Pandaria, at 90 Draenor, at 100 the
Broken Isles and at 110 Kul Tiras or Zandalar. Quests elsewhere still give money, items and
reputation. The quest that opens the gate pays its own experience, and a quest in a later expansion
also opens the earlier gates. Leftover experience past the cap is dropped. The player gets a chat
message when experience locks and when it unlocks. It only touches `Player.cpp/.h` and
`worldserver.conf.dist` (`ExpansionXpGate.Enable`, default 1; set it to 0 to turn the gate off).

`pick-lock-level.patch` makes Pick Lock open what its tooltip says. Pick Lock (1804) opens locks up to
120 plus 5 per level above the spell's level (265 at level 53), but `Spell::CanOpenLock` computed the
spell's value without the caster, so the per-level part was skipped and every rogue stayed at 120: a
Strong Iron Lockbox (125) failed with "Skill not high enough". It only touches `Spell.cpp`.

`loot-guid.patch` stops "Already looted" errors while the loot window still shows items. Only
creatures loaded from the database got a loot GUID, so summoned and script-spawned creatures (the
Ring of Law waves in Blackrock Depths, event and quest spawns), game objects and items all shared the
empty one. The area loot window keys each corpse by that GUID, so with two such corpses in one window
the client's loot requests went to the wrong corpse. A loot without a GUID now gets its own when the
creature dies (`Unit.cpp`) or when the loot window opens (`Player::SendLoot`).

`cannonball-runner.patch` makes the Cannonball Runner trinket (Stratholme) work. Its equip aura
(250091) is a plain dummy that nothing handled, so it never procced. A spell script now summons a rooted
Crimson Cannon in front of you for 10 seconds, which fires Cannon Fire every 2 seconds at the enemy you
hit (or the nearest one), for the trinket's scaled damage. It only touches `spell_item.cpp` and needs
`sql/fixes/world/2026_11_23_90_cannonball_runner.sql` (script binding and proc rate).

`taxi-nearest-node.patch` makes flight masters pick their own flight point. To find "the flight point you
are standing at", the core looked through every flight point in the game, and its continent check only
skipped garrison maps, so a flight point on another continent at nearby coordinates could win. Runetog
Wildhammer at Shatter Point then opened an empty flight map and never taught Shatter Point. Now only
flight points on your own continent count (garrison maps still count as Draenor), as in upstream
TrinityCore. It only touches `ObjectMgr::GetNearestTaxiNode` in `ObjectMgr.cpp`.

`hellfire-tower-skirmish.patch` turns the Hellfire Peninsula towers (Broken Hill, the Overlook, the Stadium)
into a solo PvP fight. It also makes `/pvp` work again: the core ignored it ("handled by War Mode"), but
War Mode never sets the PvP flag here, so nobody could be flagged and the towers could not be captured.
It also links capture banners to their outdoor PvP script: `GameObject::Create` looked up the zone
script before it knew the object's zone, so no capture point in any outdoor PvP zone ever ran (upstream
works out the position first).
While players of only one faction capture a tower and no enemy players are there, waves of the other
faction's soldiers come in from 22-30 yards (Thrallmar against Alliance, Honor Hold against Horde), 10
seconds after capturing starts and 20 seconds after the last wave died, each harder than the last; the
fourth wave (an elite and a mage) is the finale, and the tower cannot flip until it is dead. While
soldiers are alive on the tower the capture bar moves at half speed (never backwards). Once
the tower is taken the soldiers leave; if nobody is capturing for a minute they leave and the waves
start over. A soldier counts as an enemy player of its level: honor, an honorable kill (and its
achievements) and a Mark of Honor Hold or Thrallmar. When one faction has held all three towers for 10
minutes, all three go back to neutral. New `flags_extra` bit 0x800 (`CREATURE_FLAG_EXTRA_HONOR_KILL`)
marks the soldiers. Needs `sql/fixes/world/2026_11_25_30_hellfire_tower_skirmishers.sql`. Our own
design, not Blizzard's.

`terokkar-tower-skirmish.patch` (after `hellfire-tower-skirmish.patch`) gives Terokkar Forest's five
Spirit Towers in the Bone Wastes the same waves. The wave logic moves out of the Hellfire script into
a shared header, `OutdoorPvPSkirmish.h`, which both scripts use (Hellfire plays exactly as before).
Stonebreaker Hold soldiers attack Alliance players and Allerian Stronghold soldiers attack Horde
players; wave 4 is the finale. When one faction holds all five towers, the Blessing of Auchindoun
lasts 10 minutes and then all five go back to neutral (blizzlike: locked for 6 hours, and the towers
keep their owner). The Spirits of Auchindoun quest still completes on a capture. Needs
`sql/fixes/world/2026_11_26_30_terokkar_tower_skirmishers.sql`. Our own design and tuning.

`tower-skirmish-class-pool.patch` (after `terokkar-tower-skirmish.patch`) changes the waves at both
zones' towers: every wave is one soldier, and wave 4 is one elite. Waves 1-3 pick a class at random,
with no repeats, from a pool of seven: warrior, frost mage, fire mage, hunter with a pet, shaman,
warlock with an imp and rogue. The wave ends when the soldier and its pet are both dead. It changes only
`OutdoorPvPSkirmish.h` and the two scripts. Needs
`sql/fixes/world/2026_11_26_31_tower_skirmish_class_pool.sql`. Our own design and tuning.

`shutdown-zone-script.patch` (after `tower-skirmish-class-pool.patch`) fixes a segmentation fault on
`server shutdown`. At shutdown the outdoor PvP scripts are deleted before the maps unload, and since
`hellfire-tower-skirmish.patch` links capture banners to their script, unloading those banners
called into the deleted script. Objects leaving the map no longer call their zone script once the
server is stopping. Only `GameObject.cpp` and `Creature.cpp`.

`tower-skirmish-all-classes.patch` (after `shutdown-zone-script.patch`) grows the pool to all
thirteen classes (adding paladin, priest, death knight, monk, druid and demon hunter) and gives wave 4
a pool too: each run shuffles the classes, waves 1-3 are regulars of the first three and wave 4 is the
elite of the fourth, so no class comes twice. Every class has an elite now, and every kit has a skill
or two more. It changes only `OutdoorPvPSkirmish.h` and the two scripts. Needs
`sql/fixes/world/2026_11_26_32_tower_skirmish_all_classes.sql`. Our own design and tuning.

`lfg-outleveled-dungeons.patch` (after `tower-skirmish-all-classes.patch`) keeps normal dungeons
joinable in the dungeon finder after you outlevel them, such as Classic dungeons past 60. Blizzlike, the
finder drops a dungeon once you are above its level range. The creatures still stop at the dungeon's
own max level. Set `DungeonFinder.OutleveledNormalDungeons = 0` in `worldserver.conf` for the
blizzlike behavior. Random dungeons and heroics are unchanged. Only `LFGMgr.cpp`.

`personal-xp-rate.patch` (after `lfg-outleveled-dungeons.patch`) lets each character slow its own
leveling: `.zrxp rate 0.5` halves all XP (kills, quests, exploration), `.zrxp rate 0` stops it, `.zrxp
rate 1` is normal and `.zrxp rate` shows the current rate. The rate applies after the weekend double
XP and is saved per character in the characters database. Needs
`sql/fixes/characters/2026_11_27_90_character_xp_rate.sql` (run against `bfa_characters`). Only
`scripts/Custom/XpWeekend.cpp`.

`loot-conditions.patch` (after `personal-xp-rate.patch`) shows loot items that have loot conditions
(`conditions` source type 1, for example "has quest", "knows skill", "is Horde") to the players who meet them.
Before, `Loot::BuildLootResponse` only listed items whose condition list was empty, so every conditional drop
(about 715 creature loot rows) was rolled but never shown. Such items are also counted in the loot's unlooted
count now, since looting one decrements it. Only `Loot/Loot.cpp`.

`pilgrims-bounty-turkey-tracker.patch` (after `loot-conditions.patch`) makes The Turkinator (Pilgrim's Bounty)
completable: a dying Wild Turkey now casts Turkey Tracker (62014) on its killer, or the killer's owner for a pet,
instead of the killer casting it on themselves. The tracker's spell script only counts kills with a creature caster,
so the 10/20/30/40 kill emotes and Turkey Triumph (62021) at 40 never happened. Only
`scripts/Events/pilgrims_bounty.cpp`.

`wandering-isle-exit-poles.patch` (after `pilgrims-bounty-turkey-tracker.patch`) lets you leave the Singing Pools
balance poles (the Wandering Isle) onto the shore. Leave Vehicle works only on a pole next to one of the invisible
Exit Poles (57626) on the bank: the Exit Pole's nearest pole, or within 2 yards of it, within 18 yards (18 of the 215
poles); on any other pole it does nothing. Leaving one of those puts you on the Exit Pole, which sets you down on the
bank 1.5 seconds later, before the frog curse is cast. Before, the only way off was dropping into the water. Needs
`sql/fixes/world/2026_11_30_35_wandering_isle_exit_poles.sql` (script name `npc_singing_pools_exit_pole`).
`scripts/Pandaria/zone_the_wandering_isle.cpp` and `Handlers/VehicleHandler.cpp`.

`air-force-bots-hostile-only.patch` (after `wandering-isle-exit-poles.patch`) makes the Air Force alarm bots, guard
posts and trip wires (Cenarion Refuge, Sporeggar, Shattrath, Area 52, the Stormspire, faction towns) call their
guards only on players they are hostile to: an enemy faction, or Hostile/Hated reputation. Before, Neutral reputation
was enough, so every player new to Cenarion Refuge got Guard's Mark and a Cenarion Storm Crow at each alarm bot they
passed (up to 16 crows, staying 5 minutes). No SQL. Only `scripts/World/npcs_special.cpp`.

`ramparts-nazan-engage.patch` (after `air-force-bots-hostile-only.patch`) puts Nazan into the Hellfire Ramparts
fight with the Herald's target when Vazruden and Nazan appear. Nazan flies out of reach and only acts while it has a
victim, so it never cast, never landed, and when Vazruden died the Herald thought the fight was lost: it removed
Nazan and Vazruden's corpse (no loot, no Fel Iron Chest, the scenario stuck at 2/3) and flew back up. Once both are
dead the hidden Herald now leaves combat and despawns (before, it kept you in combat for good). No SQL. Only
`scripts/Outland/HellfireCitadel/HellfireRamparts/boss_vazruden_the_herald.cpp`.

`blood-furnace-channelers.patch` (after `ramparts-nazan-engage.patch`) stops the five Shadowmoon Channelers around
Keli'dan the Breaker from all joining in when one is attacked: each one fights alone, the rest keep channeling, and
Keli'dan wakes when the last dies, as before. A channeler killed after the first pull stays dead (the idle ones
used to summon it back every 5 s); a wipe on Keli'dan himself still refills all five. Solo-friendly change, not
retail. No SQL. Only
`scripts/Outland/HellfireCitadel/BloodFurnace/boss_kelidan_the_breaker.cpp`.

`broggok-lever-unstealth.patch` (after `blood-furnace-channelers.patch`) takes stealth and invisibility off whoever
pulls Broggok's Cell Door Lever. The lever puts Broggok and the orcs in combat with the players in the instance; a
stealthed rogue could not be seen, so they dropped combat at once and the event reset before the first cell opened.
No SQL. Only `scripts/Outland/HellfireCitadel/BloodFurnace/boss_broggok.cpp`.

`broggok-breather.patch` (after `broggok-lever-unstealth.patch`) gives a 15 second breather after the last prison
cell before Broggok becomes attackable and joins in (before, he started the moment the last orc died). Solo-friendly
change, not retail. No SQL. Only `scripts/Outland/HellfireCitadel/BloodFurnace/boss_broggok.cpp`.

`zangarmarsh-beacon-skirmish.patch` (after `broggok-breather.patch`) gives Zangarmarsh's East and West Beacons the
Hellfire and Terokkar tower skirmishes (`OutdoorPvPSkirmish.h`): while players of one faction capture a beacon with
no enemy players there, Zabra'jin (Horde) or Telredor (Alliance) soldiers attack them in eight waves (waves 1-4 one soldier,
5-7 one or two, every soldier a different random class), and the beacon holds just short of capture until the wave 8
elite is dead. A lone faction captures
twice as fast as stock (a beacon needs 480 points from neutral; a Hellfire tower needs 120). With both beacons, the
Field Scout's battle standard takes Twin Spire Ruins as before. Ten minutes after one faction holds both beacons
(counted again from planting the standard), both beacons and the ruins go back to neutral and the Twin Spire
Blessing ends. Needs `sql/fixes/world/2026_12_04_30_zangarmarsh_beacon_skirmishers.sql`. Only
`scripts/OutdoorPvP/OutdoorPvPZM.cpp/.h` and `OutdoorPvPSkirmish.h` (wave count and size become options; Hellfire and
Terokkar keep four waves of one).

`fishing-tiers.patch` (after `zangarmarsh-beacon-skirmish.patch`) splits fishing per expansion, as 8.0 did for
the other gathering skills. Water in an expansion's zones is fished with that expansion's skill (Outland Fishing in
Zangarmarsh, Cataclysm Fishing in Mount Hyjal or Vashj'ir), and fishing there raises that skill instead of Classic
Fishing. Casting without the skill fails with "Requires Outland Fishing (1)" and so on. Classic starting zones on
newer maps (Eversong, Azuremyst, Gilneas, the Lost Isles, the Wandering Isle, Acherus) and Darkmoon Island stay
Classic. Junk-or-fish uses the zone's old `skill_fishing_base_level` value moved onto the expansion's own bar
(1 up to the bar's max minus 25); lure and pole bonuses still count. Fishing pools still always give their fish.
New header `Spells/FishingTiers.h`; `GameObject.cpp`, `Spell.cpp`. No SQL.

`broken-isles-level-message.patch` (after `fishing-tiers.patch`) says why a teleport to the Broken Isles does
nothing below level 98: the core refuses it without a word (Legion content starts at 98; GMs, Nightborne and
Highmountain Tauren are exempt), so the Stormwind Wizard's Sanctum Portal to Dalaran seemed dead at level 60. It
now shows "You must be at least level 98 to enter." in red, as level-gated dungeon entrances do. The gate itself is
unchanged. Only `Player.cpp`. No SQL.

`old-hillsbrad-event.patch` (after `broken-isles-level-message.patch`) replaces Escape from Durnholde's
Thrall event with a port of AzerothCore's rewrite (`old_hillsbrad.cpp`, `old_hillsbrad.h`,
`instance_old_hillsbrad.cpp`, `boss_captain_skarloc.cpp`, `boss_epoch_hunter.cpp` and the barrel/Drake hooks in
`boss_leutenant_drake.cpp`). Each barrel counts once and greys out; the lodges burn and the prisoners break out after
the 5th. Thrall offers the escape after Drake dies, knocks out the spawned armorer, dresses and fights the keep
ambushes; Skarloc rides in, dismounts and fights; Thrall rides to Tarren Mill (remounting after every road fight),
hides in the barn, searches the church, and meets Taretha; Epoch Hunter sends three Infinite waves and then fights;
Taretha walks out and Erozion ends the event and takes the quest. Thrall respawns at the last checkpoint, which the
instance saves. Thrall and Taretha walk their `script_waypoint` paths in straight lines because the server has no
collision for the Tarren Mill inn; for the same reason the inn guards come out of the door instead of waiting
upstairs. SQL `2026_12_10_00` (paths, lines, scripts) goes with it; `2026_12_08_04` stays.

`fumping-summons.patch` (after `old-hillsbrad-event.patch`) makes the Fumper work for Fumping (10929). Its
spell script (`spell_q10929_fumping`, 39238) cast Summon Sand Gnome 39240 or Summon Mature Bone Sifter 39241,
but neither spell is in the 8.3.7 client, so the script failed validation and the Fumper did nothing. When the
Fumping aura runs out it now spawns a Sand Gnome 22483 or a Mature Bone Sifter 22482 (50/50) next to the player,
which attacks. Only `spell_quest.cpp`. No SQL.

`big-bone-worm-fumping.patch` (after `fumping-summons.patch`) adds the missing script for the second Fumper
(31825, spell 39246) used in The Big Bone Worm (10930) on a dead Decrepit Clefthoof. It summons Hai'shulud
(1 in 3), two Sand Gnomes or two Mature Bone Sifters at the corpse, all attacking the player, and the
corpse vanishes. Only `spell_quest.cpp`; needs `sql/fixes/world/2026_12_12_70_big_bone_worm_fumping.sql`
(spell_script_names row).

`quest-reward-scaling.patch` (after `big-bone-worm-fumping.patch`) gives quest reward items their default
`Quest_Reward` bonus tree, as the client's reward preview does. Without it every reward came out as the bare
base item (no level scaling), weaker than the preview. Only `Player.cpp` (`RewardQuest`, `RewardQuestPackage`).
No SQL.

`shadow-labyrinth-hellmaw.patch` (after `quest-reward-scaling.patch`) keeps Ambassador Hellmaw banished
(immune, passive, banish aura) until every Cabal Ritualist in Shadow Labyrinth is dead, then starts his
patrol. The stock script counted Fel Overseers and its banish never fired. No SQL of its own.

`dungeon-scale-heroic.patch` (after `shadow-labyrinth-hellmaw.patch`) gives heroic (and mythic) 5-man dungeons
their own DungeonScale multipliers, `DungeonScale.Heroic.<Health|Damage>.<Rank>`, and a
`DungeonScale.Heroic.Enable` switch that follows `DungeonScale.Dungeon.Enable` when unset. A missing Heroic key
uses the Dungeon value x 1.075. `.dungeonscale info` names the settings in use. Only `solocraft.cpp` and
`worldserver.conf.dist`.

`shadow-labyrinth-solo.patch` (after `dungeon-scale-heroic.patch`) stops two Shadow Labyrinth bosses from
resetting on a solo player: Blackheart the Inciter skips Incite Chaos unless 2+ players are in the fight (and
with a party no longer evades on the threat wipe), and Murmur only drops threat on an out-of-melee target when
someone else is on his threat list. Only `boss_blackheart_the_inciter.cpp` and `boss_murmur.cpp`.

`shadow-labyrinth-scenario.patch` (after `shadow-labyrinth-solo.patch`) sends the scenario events Shadow
Labyrinth's scenario (606 normal, 609 heroic) waits for when Ambassador Hellmaw (13820) and Grandmaster Vorpil
(12591) die; nothing sent them, so the dungeon could not complete. Only `instance_shadow_labyrinth.cpp`.
`northrend-level-shift.patch` (after `shadow-labyrinth-scenario.patch`) moves Northrend's dungeons in the dungeon
finder 10 levels up, with Northrend's zones: Utgarde Keep from 68 instead of 58, Violet Hold from 73 instead
of 63 (only Wrath dungeons that start below 68; heroics are unchanged). `DungeonFinder.NorthrendLevelShift`
(default 10, 0 = blizzlike). Only `LFGMgr.cpp`. The zones and quests move with
`sql/fixes/world/2026_12_13_90_northrend_level_window.sql`. Our own tuning: in 8.3 Northrend shares
Outland's 58-80 window.

`shattered-halls-faction-camps.patch` (after `northrend-level-shift.patch`) keeps one quest camp in the
Shattered Halls. The dump spawns the Honor Hold camp (Advance Scout Chadwick, Gunny, recons and archers) and the
Thrallmar camp (Stone Guard Stok'ton, Caza'rez, invaders and scryers) on the same spots at the entrance and by
Kargath's portal; the instance now sends the other team's camp away when the first player enters. Only
`instance_shattered_halls.cpp` and `shattered_halls.h`.

`shattered-halls-nethekurse.patch` (after `shattered-halls-faction-camps.patch`) lets Grand Warlock Nethekurse
fight as soon as no Fel Orc Convert is left alive within 45 yd of him. He only counted a Convert's death after
his intro line (a player within 30 yd he can see), so Converts killed first left him unattackable until his
90-second fallback. Only `boss_nethekurse.cpp`.

`shattered-halls-nethekurse-aggro.patch` (after `shattered-halls-nethekurse.patch`) stops his intro from firing
after the fight has opened: it set him back into the intro state, where he ignores attackers, until the
90-second fallback. Only `boss_nethekurse.cpp`.

`mechanar-pathaleon.patch` (after `shattered-halls-nethekurse-aggro.patch`) stops Pathaleon the Calculator from
casting Domination unless two or more players are fighting him. Domination charms his target; alone, that left
him with no one to fight and he reset to full health. His Arcane Explosion is heroic-only, as its comment says.
Only `boss_pathaleon_the_calculator.cpp`.

`steamvault-main-chambers-door.patch` (after `shattered-halls-nethekurse-aggro.patch`) makes The Steamvault's
Main Chambers Door safe to spawn. Its two access panels kept their use as a SPECIAL boss state, which the core
does not save, so a server restart mid run left the panels unusable and the door shut. The use is now instance
data: the panels open up once their boss is dead (also after a restart) and the door opens when both are used.
Only `steam_vault.h` and `instance_steam_vault.cpp`.

`black-morass-scenario.patch` (after `shattered-halls-nethekurse-aggro.patch`) lets The Black Morass's dungeon
scenario finish. It counts Chrono Lord Deja and Temporus by scenario events, "Chrono Lord Deja defeated" (13967)
and "Temporus defeated" (13968), which nothing sent; the instance now sends them when they die (Aeonus counts by
his kill). Only `instance_the_black_morass.cpp`.

`black-morass-rift-pace.patch` (after `black-morass-scenario.patch`) keeps The Black Morass's rifts coming. Closing
a rift opened the next one 5 seconds later only for the first 7 of 18; after that each waited out its full 2 minute
timer. Now the next rift opens 15 seconds after one is done whenever no other rift is open, up to Aeonus, as
AzerothCore does (it waits 1 second; 15 is our solo tuning). Only `instance_the_black_morass.cpp`.

`arcatraz-skyriss-domination.patch` (after `shattered-halls-nethekurse-aggro.patch`) keeps Harbinger Skyriss
from charming a lone player. Domination (a charm) went to a random player other than his tank, or to his tank
when nobody else was there, which left him nobody to fight and reset him; now it only goes to a second player.
Only `boss_harbinger_skyriss.cpp`.

`arcatraz-prison-wipe.patch` (after `arcatraz-skyriss-domination.patch`) ends The Arcatraz's prison event when
everyone is dead. The Skyriss encounter runs from Warden Mellichar's start, and the client keeps Release Spirit
off while an encounter runs; nothing ended it on a wipe. Now Mellichar (before Skyriss's intro) or Skyriss (after
it) fails the encounter, despawns the event's creatures and brings Mellichar back so the event can be run again.
Only `arcatraz.cpp` and `boss_harbinger_skyriss.cpp`.

`group-quest-scale.patch` (last, after `arcatraz-prison-wipe.patch`) scales open-world bosses of group quests
(suggested group 2-5: The Ring of Blood, Terokk's Downfall, ...) to the party fighting them, like DungeonScale
does in instances: solo they keep 40% health and 35% damage and no hit takes more than 35% of your health; each
extra party member within 100 yards moves them towards the stock fight, which a full suggested group gets. The
creatures are read from the world database at startup (elite kill objectives of group quests, their KillCredit
creatures, creatures whose death gives a group quest's event credit, and adds those summon). Only `solocraft.cpp`
and the `GroupQuestScale.*` keys in `worldserver.conf.dist` (all optional; missing keys use the defaults).
`.dungeonscale quest` with a creature selected shows how it is scaled. No SQL.
Creatures it can't detect are listed in `worldserver.conf` (any rank). The Ogri'la demons summoned at the Fel
Crystal Prisms for A Fel Whip For Gahk are normal rank but hit like group bosses, so list them:
`GroupQuestScale.Entries = "22281, 23353, 23354, 23355"`. The Dragonmaw Skybreakers of The Deadliest Trap Ever Laid
(Shadowmoon Valley, suggested group 3; nine at a time, 5 s respawn, normal rank) are listed with size 3:
`GroupQuestScale.Entries = "22281, 23353, 23354, 23355, 23440:3, 23441:3"`.

`halaa-skirmish.patch` (after `group-quest-scale.patch`) turns Halaa into a skirmish like the Zangarmarsh
beacons: while players of one faction stand at the Halaa banner with no enemy players there, waves of the other
faction's soldiers attack (1-4 one soldier, 5-7 one or two, 8 an elite) and the bar holds just short of capture
until the elite is dead. The banner gets an 80% neutral zone in the core (its data has 0, which took the town in a
second) and a lone faction captures twice as fast. Soldier kills give a Halaa Battle Token and the enemy-kill quest
credit. After 4 hours held with no guard killed, Halaa goes back to neutral, town and all. It also fixes `ObjectMgr::AddCreatureData`
(script spawns now appear in any loaded grid, not only an active one; half of Halaa's town was missing).
`OutdoorPvPNA.cpp/.h`, `ObjectMgr.cpp` and a `StopSkirmish()` helper in `OutdoorPvPSkirmish.h`; needs
`sql/fixes/world/2026_12_13_38_halaa_skirmishers.sql`.

`nagrand-corki-cages.patch` (after `halaa-skirmish.patch`) fixes `go_corkis_prison` in `zone_nagrand.cpp`: the
first cage (HELP!) now looks for Corki 18369 and the third (Cho'war the Pillager) for Corki 18445, which is where
the world data and their quests put them (TDB had those two spawns swapped, so the script never found Corki and gave
no credit). The cage now opens when unlocked and closes again after 30 s, instead of being forced shut, and Corki
thanks the player who opened it (his lines use `$r` / `$n`).
Goes with `sql/fixes/world/2026_12_17_33_corki_first_cage.sql`.

`sethekk-anzu-brood.patch` (after `nagrand-corki-cages.patch`) fixes Anzu's bird waves in heroic Sethekk Halls.
At 66% and 33% he banishes himself for 45 s and calls the Brood of Anzu, but the seven birds spawned at fixed
spots 18-95 yards above the floor, so only the lowest one reached the fight. Now five birds appear in a ring 20
yards out and 25 up and join the fight, and the banish ends as soon as the last one dies (AzerothCore). Only
`boss_anzu.cpp`. Goes with `sql/fixes/world/2026_12_19_00_sethekk_brood_of_anzu.sql`.

`halaa-reset-timer.patch` (after `sethekk-anzu-brood.patch`) makes Halaa's reset work when nobody is in the town.
The guards were counted only from creatures in loaded grids, so once everyone left and the grids unloaded the count
read 0 (all guards killed): Halaa turned capturable and its hold clock started over every hour, so it never went back
to neutral. Guards are now counted only while all of the town's grids are loaded. The hold time is set in minutes with
`OutdoorPvP.Halaa.ResetMinutes` in `worldserver.conf` (default 60, read at startup), and the GM command `.halaa`
(also in the console) shows who holds Halaa, its guards, the capture bar and the time left before it goes neutral.
`OutdoorPvPNA.cpp/.h` only.

`crystalforge-gossip.patch` (after `halaa-reset-timer.patch`) makes the Fel and Bash'ir Crystalforges open their
purchase window. Their C++ scripts sent npc_text 31000/31001/31100/31101, which neither our world database nor
TDB 8.3.7 has, and the 8.3.7 client shows no gossip window whose text it cannot load. They now use the forges' own
texts from gossip_menu 8672/8677 (10910/10922, 10913/10921) with TDB's shard checks: 10 Apexis Shards for the
purchase text and 1-flask option, 50 for the 5-flask option. `go_scripts.cpp` only.

`gossip-object-distance.patch` (after `crystalforge-gossip.patch`) lets a gossip option on an object count from
up to 10 yd instead of 5. The client opens an object's menu from a little farther than the server's interaction
distance (the Apexis Relics float 2-3 yd above their base), so the option picked was silently dropped. The menu
must still be the one the server sent for that object. `NPCHandler.cpp` only.

`apexis-reprisal-damage.patch` (after `gossip-object-distance.patch`) fixes the Apexis Relic game's punishment.
In 8.3.7 Apexis Reprisal (40065) deals a percent of max health, and the script fed it fails x 33% of max health
as that percent, so the first wrong or late press killed. Each wrong or late press now takes 33%, 66%, 99% of max
health, and the 4th kills, as the script intended. `zone_blades_edge_mountains.cpp` only.

`chest-quest-activate.patch` (after `gossip-close-keep.patch`) makes a chest that belongs to a
quest (gameobject_template Data8) clickable while that quest is in progress, also when its loot has no item marked
as quest loot, as TrinityCore master does. Before, only GMs could use such chests (Grishnath Orb for Exorcising the
Trees, and 41 other spawned chests). `GameObject.cpp` only.

`sai-summon-go-wild.patch` (after `chest-quest-activate.patch`) adds a third parameter to SmartAI
action 50 (summon gameobject): with `action_param3` 1 the object gets no owner, like an object a spell summons with
"summon object wild". An object owned by a creature can't be opened by players, so Collection of Souls (185033),
which Nexus-Prince Razaan drops for Show Them Gnome Mercy! through a summon spell that isn't in the 8.3.7 client,
was clickable only for GMs. `SmartScript.cpp` and `SmartScriptMgr.h` only.

`ahbot-market.patch` (after `sai-summon-go-wild.patch`) makes the auction house bot stock what
players would normally craft for each other and lets prices move. Four new `worldserver.conf` keys, all off by default:
`AuctionHouseBot.Market.Staples = 1` keeps every tradable item a profession recipe creates, and every material those
recipes use, listed in each house (`Market.Staples.Count` auctions each, on top of `Items.Amount.*`);
`AuctionHouseBot.Market.Swing = 0.3` lets each item's price drift up to 30% up or down, a new level every
`Market.Swing.Hours` (24), each house on its own. It also fixes stack prices: a stackable item is a commodity whose
auction price is per unit, but the bot priced it for the whole stack (a stack of 20 cost 20 times too much each), and
the bot buyer now buys stackable goods players list and, with `BuyPrice.Seller = 0`, judges listings by the same
vendor buy price the seller uses. `AuctionHouseBot*.cpp/.h` and `worldserver.conf.dist` only.

`hidden-combat-drop.patch` (after `ahbot-market.patch`) ends combat that nothing else would end.
When a creature's own aura or area spell hits a player while the creature is out of combat (the Eredar Deathbringer's
Unholy Aura in the Arcatraz pulses on everyone nearby), both sides go into combat but the creature never gets the
player on its threat list. If it can't see the player (a rogue sneaking past in stealth) it never attacks or evades,
so the player stayed in combat for good. A creature in that state now drops combat with anyone it can't see.
`Creature.cpp` only.

`fel-reaver-destroy-infernal.patch` (after `hidden-combat-drop.patch`) gives The Fel and the
Furious (10612 / 10613, Shadowmoon Valley) its credit. The possessed Fel Reaver Sentinel's "Destroy Deathforged
Infernal" (38055) is a script effect with no handler here. The new spell script, a port of AzerothCore's, blows up
every Deathforged Infernal object (184979) within 30 yd, up to 10, and credits the possessing player for each.
`zone_shadowmoon_valley.cpp` only. Goes with `sql/fixes/world/2026_12_29_78_fel_and_the_furious.sql`.

`besieged-infernal-attackers.patch` (after `fel-reaver-destroy-infernal.patch`) fixes the
Infernal Attackers of Besieged! (10562 / 10595, Shadowmoon Valley). An attacker waits invisible until its caster's
Summon Infernal (37277) drops it from the sky; it now also can't be targeted or fought by players or NPCs until then
(the template had none of the flags the script removes on landing). The caster's summon no longer despawns after
60 s out of combat, which left that caster empty for good (AzerothCore: despawn on death only).
`zone_shadowmoon_valley.cpp` only. Goes with `sql/fixes/world/2026_12_29_79_besieged_infernal_attackers.sql`.

`to-legion-hold-disguise.patch` (last in the chain, after `besieged-infernal-attackers.patch`) makes To Legion Hold
(10563 / 10596, Shadowmoon Valley) work. Crate Disguise (37097) triggers a server-side spell the 8.3.7 client data
lacks, so Deathbringer Jovaan never came. Port of AzerothCore's aura script: while disguised you can't move, Jovaan
teleports in and holds his talk with Warbringer Razuun, and the disguise ending gives the credit.
`zone_shadowmoon_valley.cpp` only. Goes with `sql/fixes/world/2026_12_29_80_to_legion_hold.sql`.

`loot-currency.patch` (after `halaa-reset-timer.patch`) makes currency loot work. A negative item id in a loot table
is a currency, but the loot window listed it as an item with the currency's id, and a reference row's conditions
were never checked, so it was always rolled. Currencies now go in the loot window's currency list (looting one adds
it to the currency tab), and a reference row is skipped when its conditions (difficulty, skill) fail for the looter.
`Loot.cpp` and `LootMgr.cpp` only. Goes with `sql/fixes/world/2026_12_22_01_auchindoun_spirit_shards.sql`.

`holiday-worldstates.patch` (after `loot-currency.patch`; needs `holiday-schedule.patch`)
sets the "holiday is on" world states that holiday achievements check (criteria modifier 67, a
WorldStateExpression): 841 Feast of Winter Veil, 4488 Love is in the Air, 1472 Children's Week. Nothing set
them, so those criteria always failed ('Tis the Season, The Winter Veil Gourmet, Holiday Bromance, ...).
They follow the holiday's game event. Only `GameEventMgr.cpp`.

`winter-veil-solo.patch` (after `holiday-worldstates.patch`) makes the Winter Veil achievements that need
other players doable alone, with the spawns in `sql/fixes/world/2026_12_15_23_winter_veil_solo.sql`: the ten
Snowflake Volunteers (9510001-9510010) count as a player of their race and class for "target must be a player
/ race / class" criteria (Let It Snow); Practice Racers (9510012) and other players' racers in a Crashin'
Thrashin' slam's path crash and count for the slamming player; kills of non-grey enemy-faction NPCs as a
Little Helper count as honorable kills for With a Little Helper from My Friends. Also adds the missing PX-238
Winter Wondervolt script (26275). Only `CriteriaHandler.cpp` and `winter_veil.cpp`.

`winter-veil-reindeer.patch` (after `winter-veil-solo.patch`) makes Preserved Holly work. In 8.3.7 it casts
Festive Holiday Mount (62061, a one-hour dummy buff) and the core did nothing with it: now a mount summoned
under that buff shows as the Flying Mounted Reindeer (24906) where it can fly, or the Mounted Reindeer (15665),
and Fa-la-la-la-Ogri'la counts a flying festive mount as the old Flying Reindeer auras (44824/44825/44827) it
asks for. Only `CriteriaHandler.cpp` and `SpellAuraEffects.cpp`.

`winter-veil-flyers.patch` (after `winter-veil-reindeer.patch`) scripts the Crashin' Thrashin' Flyer's Rocket
Attack (148581, a dummy cone): other flyers in the cone, another player's or a Practice Flyer (9510013, from
`sql/fixes/world/2026_12_25_23_winter_veil_practice_flyers.sql`), are shot down and the kill goes to the
controlling player (The Danger Zone). Only `winter_veil.cpp`.

`emote-criteria.patch` (after `winter-veil-flyers.patch`) makes emote achievements count. The core passed the
emote's sound variant index to "do an emote" criteria instead of the emote id the criteria ask for (34 = dance),
so no emote criterion could ever match (A Frosty Shake and every other /emote achievement). Only `ChatHandler.cpp`.

`toy-use-criteria.patch` (after `emote-criteria.patch`) counts a toy used from the Toy Box as using the item for
"use item" criteria. A toy has no item in your bags, so the core never counted it (A Frosty Shake's "use the
Winter Veil Disguise Kit" steps). Only `Spell.cpp`.

`zulfarrak.patch` makes Zul'Farrak's dungeon scenario finishable and sizes the pyramid event for a
solo player. The scenario's first step waits for two events, "Shadowpriest Sezz'ziz defeated" (23316)
and "Nekrum Gutchewer defeated" (23315), which nothing sent; the instance now sends them when they
die. Nekrum and Sezz'ziz are spawned in the world since 8.x, so the pyramid event no longer summons a
second pair: the spawned pair stays hidden until the last wave and comes down the stairs with it, as
in Pandaria 5.4.8. The first two waves summon every second troll of their list (12 instead of 23 or
24; `PyramidWaveStep` in `instance_zulfarrak.cpp`). The spawned Gahz'rilla is no longer sent away
when its grid reloads (only a second, summoned one is). It only touches `instance_zulfarrak.cpp`.

`blackrock-depths.patch` gives Blackrock Depths a scenario per Dungeon Finder wing. Map 230 has three
(669 Detention Block, 670 Upper City, 671 the whole dungeon) and the `scenarios` table can only link
one per map, so the instance picks it when the first player enters: the queued wing, else the whole
dungeon (none for Coren Direbrew). The Ring of Law sends "Complete the Ring of Law" (23203) when
Grimstone's event ends, and the Detention Block's Dungeon Finder run ends with its scenario's main
step (Lord Incendius and Fineous Darkvire) instead of at High Interrogator Gerstahn, the first boss
on the way in. Watchman Doomgrip's death opens the Black Vault's Secret Safe (Heart of the Mountain). Emperor Dagran Thaurissan recasts his 5 second Hand of Thaurissan stun every 12 to 18 seconds instead of every 5, so a solo player is not stunlocked.
Only the entering player's side of the quest givers is shown (Morgan's Militia or the Kargath
Expeditionary Force stand on the same spots).
High Justice Grimstone no longer attacks during the Ring of Law, and its fighters come out of
their gates for the player. General Angerforge calls for help once (two Anvilrage
Reservists) instead of two elite Medics and three Reservists every 25 seconds. It touches
`instance_blackrock_depths.cpp`, `blackrock_depths.cpp` and `boss_general_angerforge.cpp`, and needs `stratholme.patch` (the scenario
helper in `ScenarioMgr`).

`terrain-status-no-gridmap.patch` fixes the zone and area of anything standing where the server has
no `.map` file, which is all of a WMO-only instance such as Blackrock Depths. `Map::GetFullTerrainStatusForPosition`
did the whole area, floor and liquid lookup inside `if (GridMap* gmap = ...)`, so without a grid
map it filled in nothing and the zone was whatever was left in memory (`.gps` in the Grim Guzzler:
`Zone: 3075883456 ( <unknown> )`). It now runs without one, like upstream: the WMO area from the
vmap, else the map's own area (1584 for Blackrock Depths). It only touches `Map.cpp`.

`mulgore-bristleback-fight.patch` lets players take part in the Camp Narache battle (Rite of
Strength). Fledgling Braves and Bristleback Invaders fight there forever because NPC hits stop at
80% health. When a player or a pet hits an invader, the invader drops the braves and fights only
that player, the braves move on to other invaders, and NPC hits stop touching it. NPC hits also no
longer heal: the old code set an invader back up to 80%, undoing the player's damage. It only touches
`zone_mulgore.cpp`.

`staged-npc-battles.patch` makes the open-world NPC battles last (Sentinel Hill, Ruins of Gilneas,
Azshara, Silverpine, the Barrens). A creature with `flags_extra` bit `0x400` takes no damage from
other creatures below 85% health, so both sides keep fighting instead of killing each other and then
standing around. Players and their pets, totems and guardians deal full damage, so quest kills work as
before. Which creatures carry the flag is set in `sql/fixes/world/2026_11_17_44_staged_battles.sql`.
It touches `Unit::DealDamage` (`Unit.cpp`) and the flag list in `CreatureData.h`.

`npc-spell-power-cost.patch` lets NPCs cast spells whose cost is a power they don't have. Creatures
only get a power pool from their class (mana for paladin and mage), but many NPC spells list a focus,
energy, rage, rune or mana cost, so the core failed those casts every time (Ghostclaw Lynx's Rake, for
example). The cost is now skipped for an NPC that no player controls and that has no pool for that
power. Players, pets and NPCs with mana are unchanged. It only touches `Spell.cpp`.

## 4. Configure and compile

```sh
cd ~/bfa/source
cmake -S . -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_INSTALL_PREFIX=$HOME/bfa/server \
  -DSCRIPTS=static -DTOOLS=0
cmake --build build -j"$(nproc)"
cmake --build build --target install
```

Run the compile inside `tmux` so it survives a dropped SSH session. If the machine runs out of memory,
use fewer jobs (`-j2`). In-source builds are blocked, hence the separate `build` folder.

`-DTOOLS=0` leaves out the client-data extractors: they run on the machine that has the client, and
this repo ships them prebuilt (step 6). Set `-DTOOLS=1` to build them on the VM as well.

Afterwards `~/bfa/server/bin` holds `worldserver`, `bnetserver` and the TLS certificate `bnetserver`
uses (`bnetserver.cert.pem`, `bnetserver.key.pem`). `~/bfa/server/etc` holds the two `.conf.dist` templates.

To save about 2 GB of disk you can `strip ~/bfa/server/bin/worldserver`, at the cost of readable crash
backtraces. `-DCMAKE_BUILD_TYPE=Release` builds without debug information from the start.

## 5. Databases

Upstream's repo ships no base dumps (`sql/base/` is gitignored); they are published as "Databases"
releases on its GitHub releases page, as Mega downloads. This repo carries a copy in
[`dumps/`](../dumps), xz-compressed and split into parts under GitHub's file size limit, so the
`tools-repo` clone from step 3 already has them. `tools/bfa/install_databases.sh` finds each of the
four dumps (auth, characters, world, hotfixes) by name and imports it:

```sh
export MYSQL_PWD='your-mysql-root-password'
MYSQL_ARGS="-u root" ~/bfa/tools-repo/tools/bfa/install_databases.sh ~/bfa/tools-repo/dumps
unset MYSQL_PWD
```

The installer reads plain `.sql`, compressed dumps (`.sql.gz`, `.sql.xz`, `.sql.zst`, `.zip`, `.7z`)
and split ones (`name.part-aa`, `name.part-ab`, ... or `name.001`, `name.002`, ...), so a newer
upstream release can be used the same way: put its four dumps in a folder and pass that folder.

It creates `bfa_auth`, `bfa_characters`, `bfa_world` and `bfa_hotfixes` (the names in the
`.conf.dist` files), refuses to touch any of them that already holds tables, and prints the table and
row counts at the end. With this repo's dumps the import takes about two minutes and ends with:

```
bfa_auth: 32 tables
bfa_characters: 146 tables
bfa_world: 246 tables
bfa_hotfixes: 378 tables
creatures: 467547, gameobjects: 171503, realms: 1
```

It does **not** apply `sql/updates`: `worldserver` does that itself on first
start (step 7) and records each file in the database's `updates` table, so the import can't drift out
of step with what the updater thinks is applied.

## 6. Client data

The server needs `dbc`, `gt`, `cameras`, `maps`, `vmaps` and (optionally) `mmaps` extracted from an
**8.3.7 (35662)** client. Extraction runs wherever the client is, not on the server VM: this repo
ships the four extractors prebuilt in [`extractors/linux-x86_64`](../extractors), and they run on any
current x86-64 Linux (glibc 2.38 or newer, for example Fedora 39+, Debian 13, Ubuntu 24.04) with
nothing else installed. On the machine with the client:

```sh
git clone https://github.com/xxciv/zrbfacore.git ~/zrbfacore
X=~/zrbfacore/extractors/linux-x86_64
(cd "$X" && sha256sum -c SHA256SUMS)

cd ~/wow-837-client                                # the folder with Data/ and _retail_/
"$X"/mapextractor                                  # dbc/ gt/ cameras/ maps/
"$X"/vmap4extractor                                # Buildings/
mkdir -p vmaps && "$X"/vmap4assembler Buildings vmaps
mkdir -p mmaps && "$X"/mmaps_generator --threads "$(nproc)"   # several hours
```

If `mapextractor` stops with `Error opening casc storage '<client>/Data': FILE_NOT_FOUND`, the client
has no `.build.info` next to `Data/` (common in repacked clients). Recreate it from the client's own
`Data/config` files, then run the extractors again:

```sh
~/zrbfacore/tools/bfa/make_build_info.sh ~/wow-837-client
```

It also stops if the client isn't build 35662, and lists the build it found instead.

`mmaps` are optional but creatures path badly without them. `Buildings/` is only an intermediate
step for `vmaps` and can be deleted afterwards. Copy the results to the VM's `DataDir` (created by
step 7's script; create it by hand if you copy first):

```sh
ssh you@192.168.x.x mkdir -p bfa/server/data
rsync -a --info=progress2 dbc gt cameras maps vmaps mmaps you@192.168.x.x:bfa/server/data/
```

To build the extractors yourself instead, apply the patch to a BFA-HavenCore checkout and run
`tools/bfa/build_extractors.sh <checkout> <output-dir>`; it builds only the tools (about a minute on
4 cores) and links them the same portable way. A Windows build of the upstream tools works too.

## 7. Configuration and first start

`tools/bfa/configure.sh` writes both `.conf` files from the templates. The shipped templates are made
for Windows (`DataDir = ".\ClientData"`; on Linux a backslash is part of a file name, not a separator)
and log in as `root`/`admin`. The script sets the database logins, absolute `DataDir` and `LogsDir`,
and `SourceDirectory` plus `MySQLExecutable`, which the updater needs to apply `sql/updates`:

```sh
DB_USER=bfa DB_PASS='choose-a-password' REALM_ADDRESS=192.168.x.x \
  ~/bfa/tools-repo/tools/bfa/configure.sh ~/bfa/server ~/bfa/source
```

`REALM_ADDRESS` is the VM's LAN address; leave it out if clients only connect from the VM itself. The
script keeps existing `.conf` files unless you pass `FORCE=1`.

Run it as the user that will run the servers, not with `sudo`. The `.conf` files hold the database
password, so the script makes them readable by their owner only; written by root, they make
`worldserver` start only under `sudo` and look empty in an editor started without it. If that already
happened, `sudo chown -R $USER: ~/bfa/server` hands everything back. The resulting files are
`~/bfa/server/etc/worldserver.conf` and `bnetserver.conf`; everything else in them stays at upstream's
defaults.

One upstream default to know about: `DisableWaterBreath = 1` means any account with GM level 1 or
higher never runs out of breath, and gets no breath bar under water. To test with normal breath on a GM
account, set it to 4 (nobody is exempt) and restart:
`sed -i 's/^DisableWaterBreath *= *[0-9]*/DisableWaterBreath = 4/' ~/bfa/server/etc/worldserver.conf`.

Start `worldserver` once on its own, in `tmux`, and let it bring the databases up to date:

```sh
cd ~/bfa/server/bin
./worldserver
```

It applies every file under `sql/updates/{auth,characters,world,hotfixes}` that the dumps don't record
as applied (`Updates.EnableDatabases = 15`), then loads the world. The dumps in this repo record none,
so the first start applies all of them: 2 auth, 255 world and 3 hotfixes files, and the characters
file, in about 20 seconds, all without an error. Later starts only apply files that are new since. With
client data in place the start ends with `World initialized`; without it, it stops right after the
updates with `Map file '.../maps/0000_43_31.map' does not exist!`.

Each update logs `mysql: [Warning] Using a password on the command line interface can be insecure.`
as an error. That is harmless: the updater passes the password to the `mysql` client on its command
line.

**If it exits right after a line like `Database Auth is empty, auto populating it...`** with no error
on screen, read `~/bfa/server/logs/Errors.log`. The console doesn't always print the last error before
the process exits; the log file does. "Base file ... is missing" means that database is still empty
(step 5 was skipped or failed); "Applying of file ... failed" names an update that didn't apply.

## 8. Realm address, ports and the first account

The realm list in `bfa_auth.realmlist` ships with `127.0.0.1`. For clients on other machines, set the
VM's LAN address:

```sh
mysql -u root -p -e "UPDATE bfa_auth.realmlist SET address = '192.168.x.x', localAddress = '192.168.x.x' WHERE id = 1;"
```

`worldserver` reads this row only when it starts, while `bnetserver` re-reads it every few seconds. If
`worldserver` is still running from step 7, stop it (`server shutdown 1` at its console) and start it
again after the change. Otherwise login and character select use the new address, but Enter World
still sends the client to `127.0.0.1` and fails with "World server is down". `localSubnetMask` only
matters when `address` and `localAddress` differ.

Start both servers, each in its own `tmux` window:

```sh
cd ~/bfa/server/bin
./bnetserver
./worldserver
```

This core logs in through Battle.net accounts. At the `worldserver` console, create one; the name
must look like an e-mail address:

```
bnetaccount create me@example.com mypassword
account set gmlevel 1#1 3 -1
```

`bnetaccount create` also creates the linked game account and prints its name (`1#1` for the first
one); that is the name `account set gmlevel` takes. The plain `account create` from older cores
doesn't exist here.

Open these TCP ports if the VM has a firewall:

| Port | Server | Use |
|---|---|---|
| 1119 | bnetserver | Battle.net login |
| 8081 | bnetserver | login REST (the client's login page) |
| 8085 | worldserver | realm and character select |
| 8086 | worldserver | entering the world; without it the client says "World server is down" after character select |

To keep `worldserver` running after a crash or a `.server restart`, start it from a loop, still inside
`tmux` so the console stays usable:

```sh
cd ~/bfa/server/bin
while true; do ./worldserver; echo "worldserver exited ($?), restarting in 10s (Ctrl-C to stop)"; sleep 10; done
```

## 9. Client

An 8.3.7 (35662) client only talks to a private server through a launcher that redirects its login.
TrinityCore-based 8.3.7 servers are commonly used with the Arctium game launcher. It's an executable
from a third party, so scan it before running it. Repacked clients often ship an executable that is
already patched (for example `WoW Circle.exe`); that one logs in and enters the world on this core
without any launcher. Point the client at the server in
`_retail_/WTF/Config.wtf`:

```
SET portal "192.168.x.x"
```

### More than 2 primary professions

To let characters learn up to 4 primary professions, set `MaxPrimaryTradeSkill = 4` in
`~/bfa/server/etc/worldserver.conf` and restart `worldserver`. Each player also needs the
[ZRProfessions](../client/ZRProfessions/README.md) addon: the client greys out **Train** once 2 professions
are known, whatever the server allows, and its Professions tab only shows 2. The addon re-enables
**Train** and adds a `/profs` panel listing every primary profession (verified in game 2026-10-10).

### Proximity nameplates (ZRProximity)

[ZRProximity](../client/ZRProximity/README.md) keeps Blizzard's nameplates hidden until a unit is close
(separate distances for aggressive, neutral and friendly units), targeted, under the mouse or fighting you, and
puts the unit's name on every plate it shows. Copy `client/ZRProximity` into `_retail_/Interface/AddOns/`;
`/zrp` opens its settings. Confirmed in game.

### Client chat polls (ZRChatFilter)

[ZRChatFilter](../client/ZRChatFilter/README.md) hides the `.ticket CUticketGet` and `.addon load` lines
that the WoW Circle client prints into chat by itself (for example in guild chat when you queue for the
Dungeon Finder). The server never gets them as chat, so `client-ticket-poll.patch` can't drop them. Copy
`client/ZRChatFilter` into `Interface/AddOns/`; `/zrcf` shows how many lines it hid.

### Patched third-party addons

`client/` also holds three third-party addons with fixes for the 8.3.7 client (all confirmed in game
2026-11-11; PATCHNOTES.md has the details). Install them like any addon: close WoW, delete the old folder
from `_retail_/Interface/AddOns`, and copy the folder from `client/` there.

- `client/BugTabs` (1.5.0-zr1): error catcher. Its bundled CallbackHandler-1.0 called
  `securecallfunction`, which 8.3.7 lacks; it now falls back to `xpcall`. TOC set to 80300.
- `client/FishingBuddy` (1.10.10-zr3): its bundled CallbackHandler-1.0 is raised to minor 100 so its
  8.3.7-safe copy wins over newer copies other addons ship, options tabs no longer go blank after
  switching tabs (tooltip overlays are detached on tab change), and the fishing macro falls back to the
  name "FishingBuddy" when its saved name is empty.
- `client/Sorted` (1.2.4-zr3): bag addon. Bank buttons get an upgrade icon (nil error with the item level
  column on), empty slots skip `GetItemCooldown`, and items in the closed bank or another character's bags
  show a tooltip from their saved link.

### Solo dungeons (DungeonScale)

`dungeon-scale.patch` (step 3) installs its settings into `~/bfa/server/etc/worldserver.conf.dist`. Copy
them into `worldserver.conf` once, and turn Solocraft off, since it buffs players on top of mobs that are
already scaled down:

```sh
grep -q '^DungeonScale.Enable' ~/bfa/server/etc/worldserver.conf || sed -n '/^# DUNGEON SCALE$/,$p' ~/bfa/server/etc/worldserver.conf.dist >> ~/bfa/server/etc/worldserver.conf
sed -i 's/^\(Solocraft\.Enable *= *\)1/\10/' ~/bfa/server/etc/worldserver.conf
```

Then restart `worldserver`. Its log shows `[DungeonScale] Loaded config: ENABLED`. Inside a dungeon,
`.dungeonscale info` shows the multipliers in use and `.dungeonscale creature` shows them for the
selected creature. The settings are explained in the block itself. A dungeon of its own can be made
easier or harder with lines like `DungeonScale.Map.36.Damage = 0.25` (36 is The Deadmines), then
`.reload config`.

`dungeon-scale-xp.patch` adds two XP settings. `DungeonScale.XP.StopAfterCompletion` (on unless set to
0) stops kill XP inside a scaled dungeon once you have that dungeon's achievement for the mode you are in
("The Deadmines" for Normal), even while you are still in its level range.
`DungeonScale.XP.Enable = 0` stops kill XP inside every scaled instance, for testing. Quests still give
XP either way (`dungeon-scale-quest-xp.patch`; before it, both settings stopped quest XP too). Neither key needs to be
in `worldserver.conf`; add a line only to change one, then `.reload config`. `.dungeonscale info` says
whether you get XP there, and which achievements count as completing the dungeon.

### Transmog collection

`transmog-collection.patch` (step 3) is on without any settings. To see or change them, copy its block
from `worldserver.conf.dist` into `worldserver.conf` once:

```sh
grep -q '^Transmog.CollectOnPickup' ~/bfa/server/etc/worldserver.conf || sed -n '/^# TRANSMOG COLLECTION$/,/^####/p' ~/bfa/server/etc/worldserver.conf.dist >> ~/bfa/server/etc/worldserver.conf
```

Set a value to 0 for stock 8.3.7 behavior, then `.reload config` or restart `worldserver`.

### Pet battles

Learn Battle Pet Training from a Battle Pet Trainer (for example in Stormwind or Orgrimmar) to open
the first battle slot. The battle pet patches in step 3 fix the slot unlock, journal summons (pets
appear as themselves instead of Murkimus the Gladiator) and releasing pets.

The core never swaps critters for battle pets at runtime, so out of the box only the battle pets
spawned directly in the world DB exist, and many zones have none of the species a pet tracker addon
lists for them. Run these once after the world DB is installed and updated (after the first
`worldserver` start), in this order, then restart `worldserver`. The first makes the Rabbit,
Squirrel, Echo Batling and Globe Yeti pet templates wild pets so the second converts them too; the
third fills 11 zone pets whose pool rows the second can't handle, and the fourth places six pets
that have no spawn data at all:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_10_50_wild_battle_pet_types.sql
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_01_50_wild_battle_pet_spawns.sql
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_10_51_wild_battle_pet_missing_zones.sql
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_10_52_wild_battle_pet_unspawned.sql
```

It turns critter spawns into their battle pet version per `battlepet_wild_zone_pool`, up to each
zone's cap (about 5,900 spawns in 86 zones), and records every change in
`zr_wild_battlepet_conversion` so it can be undone (see the file's header). Running it again changes
nothing.

Pet tamers (Julia Stevens, Marcus Jensen and the other trainers with a team in
`battlepet_npc_team_member`) offer **Let's do battle!** in their dialog while you have their "defeat
<tamer> in a pet battle" quest. Winning completes that objective. Without the quest the option does
not appear, as on retail.

Most tamers have their team standing next to them, often several pets on one spot. This makes those
pets wander within 2 yards of their spawn instead (run once, then restart `worldserver`):

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_02_51_pet_tamer_display_pets_wander.sql
```

Wild pet levels follow the zone (the range a pet tracker map shows), except for 30 wild pet types
whose template forced level 5 or allowed up to 25 (for example every Elwynn Fawn was level 5). This
sets them to follow their zone too (run once, then restart `worldserver`):

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_04_50_wild_battle_pet_zone_levels.sql
```

Darkmoon Island had no Crows to battle (only 2 critter crows). This adds the island's crow flocks
with 10 battle Crows and removes a capturable copy of the drop-only Darkmoon Rabbit:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_07_50_darkmoon_island_wild_pets.sql
```

Display pets next to vendors and tamers (for example Lhara's on Darkmoon Island) show up as wild
battle pets, because `battlepet_info` lists every species by creature entry. This keeps only
capturable species as wild battle pets:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_07_51_battle_pets_only_capturable_are_wild.sql
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_13_50_display_companions_unattackable.sql
```

Battle Pet Training (spell 119467, level 5) costs 10 gold at the battle pet trainers in the dump.
This lowers it to 10 silver (9s 50c at Friendly):

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_14_50_battle_pet_training_cost.sql
```

The Sack of Pet Supplies that 42 pet tamer quests give has no loot table in the dump, so it opens
empty. This adds its contents:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_18_50_sack_of_pet_supplies_loot.sql
```

Brewfest companions (Wolpertinger, Pint-Sized Pink Pachyderm) had 6 display spawns outside the
Brewfest event. This ties them to Brewfest:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_18_51_brewfest_display_pets.sql
```

Many pet cards name zones where the world DB never spawns that pet (the Mouse card lists Westfall,
Wetlands, Mulgore and more; only Duskwood and Dustwallow Marsh had Mice). This adds 139 zone rows,
converts local critters where they exist and spawns the rest next to existing critters:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_19_50_wild_battle_pet_card_zones.sql
```
#### Legion and BFA pet tamers

Pet tamers start a battle from a "Let's do battle!" gossip option while you have their quest
(`battle-pet-trainers.patch`). The world DB had no team for the 23 Legion and BFA tamers and no spawn
for 7 of them. Run these once (one line at a time), then restart `worldserver`:

```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_02_60_legion_bfa_tamer_teams.sql
```
```sh
mysql -u root -p bfa_world < ~/bfa/tools-repo/sql/fixes/world/2026_11_02_61_legion_bfa_tamer_spawns.sql
```

The first adds 69 team pets (level 25; rare for BFA, epic or legendary for the Legion ones). The
second spawns Captain Hermes, Fizzie Sparkwhistle, Kwint, Korval Darkbeard, Crysa, Environeer Bert and
Algalon, and gives the five that had none the gossip flag. The Shipwrecked Captive (98489) still has
no spawn. Their world quests follow the normal rotation; to test one now, use
`.quest add <quest id>` (Kwint is 52430), then right-click the tamer. If the client shows the talk
cursor but nothing opens, you are probably more than about 5 yards away (easy underwater).

### Archaeology

Learn Archaeology from an Archaeology trainer (Harrison Jones in Stormwind, Belloc Brightblade in
Orgrimmar). Each continent then shows 4 dig sites (shovel icons) on the world map. Inside one, cast
Survey: the telescope points to the find, red is far, yellow closer, green under 35 yards. Standing on
it, Survey digs it up and gives that race's fragments. Open the Archaeology window from your
professions to see the race's project and press Solve when you have enough fragments (keystones from
finds lower the cost).

Every day at the daily quest reset (`Quests.DailyResetTime`), each dig site you haven't started moves
somewhere else on its continent; sites with finds dug stay until they're done, and a character that was
offline over a reset gets its new sites at login. To turn that off (retail: sites only move once their
finds are done), copy the block into `worldserver.conf` once and set it to 0:

```sh
grep -q '^Archaeology.DailyDigsiteRotation' ~/bfa/server/etc/worldserver.conf || sed -n '/^# ARCHAEOLOGY$/,/^####/p' ~/bfa/server/etc/worldserver.conf.dist >> ~/bfa/server/etc/worldserver.conf
```

`.debug archaeology` lists your dig sites on this continent (`all` for every continent), the find
position and distance, and your projects. `.debug archaeology go <n>` teleports you into site `n` of
the list, and `.debug archaeology reset` rolls new sites. Fragments for testing:
`.modify currency <id> <amount>` (Fossil 393, Tol'vir 401, Dwarf 384, Night Elf 394, Troll 385).

The Cataclysm pets are rare projects: Fossilized Hatchling and Pterrordax Hatchling (Fossil),
Crawling Claw (Tol'vir, from the Mummified Monkey Paw). A rare that you haven't solved yet comes up
one time in four when a race gets a new project.

Run `sql/fixes/world/2026_11_20_80_archaeology_survey_tool.sql` once for the green survey tool's
name.

## 10. Updating

```sh
cd ~/bfa/source
git checkout -- .  # undo the patches before pulling
git pull
git -C ../tools-repo pull
git apply ../tools-repo/tools/bfa/bfa-linux-fixes.patch
git apply ../tools-repo/tools/bfa/profession-skill-sync.patch
git apply ../tools-repo/tools/bfa/deadmines-fixes.patch
git apply ../tools-repo/tools/bfa/dungeon-scale.patch
git apply ../tools-repo/tools/bfa/ragefire-fixes.patch
git apply ../tools-repo/tools/bfa/shadowfang-fixes.patch
git apply ../tools-repo/tools/bfa/player-search.patch
git apply ../tools-repo/tools/bfa/stealth-pull.patch
git apply ../tools-repo/tools/bfa/random-target.patch
git apply ../tools-repo/tools/bfa/transmog-collection.patch
git apply ../tools-repo/tools/bfa/loot-fixes.patch
git apply ../tools-repo/tools/bfa/scenario-debug.patch
git apply ../tools-repo/tools/bfa/wailing-caverns-fixes.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-xp.patch
git apply ../tools-repo/tools/bfa/dungeon-boss-loot.patch
git apply ../tools-repo/tools/bfa/blackfathom-layouts.patch
git apply ../tools-repo/tools/bfa/dungeon-spell-fixes.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-quest-xp.patch
git apply ../tools-repo/tools/bfa/spell-corrections.patch
git apply ../tools-repo/tools/bfa/open-lock-crash.patch
git apply ../tools-repo/tools/bfa/scarlet-halls.patch
git apply ../tools-repo/tools/bfa/scarlet-monastery.patch
git apply ../tools-repo/tools/bfa/battle-pet-slots.patch
git apply ../tools-repo/tools/bfa/battle-pet-journal.patch
git apply ../tools-repo/tools/bfa/battle-pet-player-flags.patch
git apply ../tools-repo/tools/bfa/battle-pet-level-achievements.patch
git apply ../tools-repo/tools/bfa/core-branding.patch
git apply ../tools-repo/tools/bfa/razorfen-downs.patch
git apply ../tools-repo/tools/bfa/battle-pet-achievements.patch
git apply ../tools-repo/tools/bfa/battle-pet-trainers.patch
git apply ../tools-repo/tools/bfa/transmog-apply.patch
git apply ../tools-repo/tools/bfa/holiday-schedule.patch
git apply ../tools-repo/tools/bfa/darkmoon-faire-gossip.patch
git apply ../tools-repo/tools/bfa/darkmoon-race.patch
git apply ../tools-repo/tools/bfa/goober-quest-credit.patch
git apply ../tools-repo/tools/bfa/skinning-tiers.patch
git apply ../tools-repo/tools/bfa/gathering-tier-locks.patch
if grep -q SetQuestSlotObjectiveFlag src/server/game/Entities/Player/Player.h; then git apply ../tools-repo/tools/bfa/quest-objective-flags-upstream.patch; else git apply ../tools-repo/tools/bfa/quest-objective-flags.patch; fi
git apply ../tools-repo/tools/bfa/mulgore-bristleback-fight.patch
git apply ../tools-repo/tools/bfa/quest-complete-window.patch
git apply ../tools-repo/tools/bfa/quest-empty-progress.patch
git apply ../tools-repo/tools/bfa/quest-autocomplete-turnin.patch
git apply ../tools-repo/tools/bfa/quest-list-accept.patch
git apply ../tools-repo/tools/bfa/quest-gossip-accept.patch
git apply ../tools-repo/tools/bfa/transmog-reapply.patch
git apply ../tools-repo/tools/bfa/spell-teleport-combat.patch
git apply ../tools-repo/tools/bfa/npc-spell-power-cost.patch
git apply ../tools-repo/tools/bfa/scholomance.patch
git apply ../tools-repo/tools/bfa/instance-scenario-cleanup.patch
git apply ../tools-repo/tools/bfa/transport-phase-visibility.patch
git apply ../tools-repo/tools/bfa/dire-maul-west.patch
git apply ../tools-repo/tools/bfa/uldaman.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-guardians.patch
git apply ../tools-repo/tools/bfa/dire-maul-north.patch
git apply ../tools-repo/tools/bfa/guild-progression.patch
git apply ../tools-repo/tools/bfa/client-ticket-poll.patch
git apply ../tools-repo/tools/bfa/quest-gossip-options.patch
git apply ../tools-repo/tools/bfa/weapon-attack-power.patch
git apply ../tools-repo/tools/bfa/attack-power-debug.patch
git apply ../tools-repo/tools/bfa/weapon-slot-attack-power.patch
git apply ../tools-repo/tools/bfa/staged-npc-battles.patch
git apply ../tools-repo/tools/bfa/lost-isles-zapnozzle.patch
git apply ../tools-repo/tools/bfa/smartai-passive-escort.patch
git apply ../tools-repo/tools/bfa/archaeology.patch
git apply ../tools-repo/tools/bfa/zandalari-bwemba-spirit.patch
git apply ../tools-repo/tools/bfa/wild-pet-zone-level.patch
git apply ../tools-repo/tools/bfa/stratholme.patch
git apply ../tools-repo/tools/bfa/expansion-xp-gate.patch
git apply ../tools-repo/tools/bfa/pick-lock-level.patch
git apply ../tools-repo/tools/bfa/zulfarrak.patch
git apply ../tools-repo/tools/bfa/blackrock-depths.patch
git apply ../tools-repo/tools/bfa/terrain-status-no-gridmap.patch
git apply ../tools-repo/tools/bfa/loot-guid.patch
git apply ../tools-repo/tools/bfa/cannonball-runner.patch
git apply ../tools-repo/tools/bfa/taxi-nearest-node.patch
git apply ../tools-repo/tools/bfa/hellfire-tower-skirmish.patch
git apply ../tools-repo/tools/bfa/terokkar-tower-skirmish.patch
git apply ../tools-repo/tools/bfa/tower-skirmish-class-pool.patch
git apply ../tools-repo/tools/bfa/shutdown-zone-script.patch
git apply ../tools-repo/tools/bfa/tower-skirmish-all-classes.patch
git apply ../tools-repo/tools/bfa/lfg-outleveled-dungeons.patch
git apply ../tools-repo/tools/bfa/personal-xp-rate.patch
git apply ../tools-repo/tools/bfa/loot-conditions.patch
git apply ../tools-repo/tools/bfa/pilgrims-bounty-turkey-tracker.patch
git apply ../tools-repo/tools/bfa/wandering-isle-exit-poles.patch
git apply ../tools-repo/tools/bfa/air-force-bots-hostile-only.patch
git apply ../tools-repo/tools/bfa/ramparts-nazan-engage.patch
git apply ../tools-repo/tools/bfa/blood-furnace-channelers.patch
git apply ../tools-repo/tools/bfa/broggok-lever-unstealth.patch
git apply ../tools-repo/tools/bfa/broggok-breather.patch
git apply ../tools-repo/tools/bfa/zangarmarsh-beacon-skirmish.patch
git apply ../tools-repo/tools/bfa/fishing-tiers.patch
git apply ../tools-repo/tools/bfa/broken-isles-level-message.patch
git apply ../tools-repo/tools/bfa/old-hillsbrad-event.patch
git apply ../tools-repo/tools/bfa/fumping-summons.patch
git apply ../tools-repo/tools/bfa/big-bone-worm-fumping.patch
git apply ../tools-repo/tools/bfa/quest-reward-scaling.patch
git apply ../tools-repo/tools/bfa/shadow-labyrinth-hellmaw.patch
git apply ../tools-repo/tools/bfa/dungeon-scale-heroic.patch
git apply ../tools-repo/tools/bfa/shadow-labyrinth-solo.patch
git apply ../tools-repo/tools/bfa/shadow-labyrinth-scenario.patch
git apply ../tools-repo/tools/bfa/northrend-level-shift.patch
git apply ../tools-repo/tools/bfa/shattered-halls-faction-camps.patch
git apply ../tools-repo/tools/bfa/shattered-halls-nethekurse.patch
git apply ../tools-repo/tools/bfa/shattered-halls-nethekurse-aggro.patch
git apply ../tools-repo/tools/bfa/mechanar-pathaleon.patch
git apply ../tools-repo/tools/bfa/steamvault-main-chambers-door.patch
git apply ../tools-repo/tools/bfa/black-morass-scenario.patch
git apply ../tools-repo/tools/bfa/black-morass-rift-pace.patch
git apply ../tools-repo/tools/bfa/arcatraz-skyriss-domination.patch
git apply ../tools-repo/tools/bfa/arcatraz-prison-wipe.patch
git apply ../tools-repo/tools/bfa/group-quest-scale.patch
git apply ../tools-repo/tools/bfa/halaa-skirmish.patch
git apply ../tools-repo/tools/bfa/nagrand-corki-cages.patch
git apply ../tools-repo/tools/bfa/sethekk-anzu-brood.patch
git apply ../tools-repo/tools/bfa/halaa-reset-timer.patch
git apply ../tools-repo/tools/bfa/crystalforge-gossip.patch
git apply ../tools-repo/tools/bfa/gossip-object-distance.patch
git apply ../tools-repo/tools/bfa/apexis-reprisal-damage.patch
git apply ../tools-repo/tools/bfa/loot-currency.patch
git apply ../tools-repo/tools/bfa/holiday-worldstates.patch
git apply ../tools-repo/tools/bfa/winter-veil-solo.patch
git apply ../tools-repo/tools/bfa/winter-veil-reindeer.patch
git apply ../tools-repo/tools/bfa/winter-veil-flyers.patch
git apply ../tools-repo/tools/bfa/emote-criteria.patch
git apply ../tools-repo/tools/bfa/toy-use-criteria.patch
git apply ../tools-repo/tools/bfa/gossip-close-keep.patch
git apply ../tools-repo/tools/bfa/chest-quest-activate.patch
git apply ../tools-repo/tools/bfa/sai-summon-go-wild.patch
git apply ../tools-repo/tools/bfa/ahbot-market.patch
git apply ../tools-repo/tools/bfa/hidden-combat-drop.patch
git apply ../tools-repo/tools/bfa/fel-reaver-destroy-infernal.patch
git apply ../tools-repo/tools/bfa/besieged-infernal-attackers.patch
git apply ../tools-repo/tools/bfa/to-legion-hold-disguise.patch
cmake --build build -j"$(nproc)" && cmake --build build --target install
```

When an update adds a source file (`scarlet-halls.patch` adds `scarlet_halls.cpp`, `scarlet-monastery.patch` adds four, `scholomance.patch` adds and removes several), run `cmake build`
once before building: CMake only finds new files when it configures, and the link fails with an
`undefined reference` otherwise. It keeps the settings you configured with.

`git checkout -- .` throws away every change to upstream's files, so keep your own edits somewhere else.
`git apply -R` would only work if the patch hadn't changed since it was applied, and the pull may have
changed it.

Restart `worldserver`; it applies the new `sql/updates` files itself.

This repo also carries fixes for wrong world data, under `sql/fixes/world`. They are written against
the database as it is after `worldserver` has applied upstream's `sql/updates` (step 7), not against
the raw dump, and `worldserver` doesn't apply them itself. Run each one yourself (it is safe to run
twice) and restart `worldserver`, which reads most world tables only at startup:

```sh
mysql -u root -p bfa_world < ../tools-repo/sql/fixes/world/2026_10_10_00_bandage_trainers.sql
```

| File | Fixes |
|---|---|
| `2026_10_10_00_bandage_trainers.sql` | Alliance bandage trainers such as Byancie in Dolanaar offering the Engineering apprentice spell (verified in game 2026-10-10) |
| `2026_10_10_01_fishing_trainers.sql` | Fishing trainers such as Astaia in Darnassus teaching Fishing without the skill, so it shows as known but can't be used (verified in game 2026-10-10) |
| `2026_10_11_00_deadmines_mine_bunny_damage.sql` | The two Mine Bunnies in The Deadmines hitting for about 1,700 at level 15 (raid-boss damage modifier) |
| `2026_10_11_01_deadmines_lumbering_oaf_helix.sql` | Helix's Lumbering Oaf running the trash Oaf Lackey AI, so it never grabs or charges (its script was on an unrelated Kalimdor Oaf, which now gets its own AI back), and Helix's melee lowered from 57.5 to 12 |
| `2026_10_11_02_deadmines_boss_texts.sql` | The Deadmines bosses (Glubtok, Helix, the Lumbering Oaf, Foe Reaper 5000, Admiral Ripsnarl) saying nothing: their yells were missing |
| `2026_10_11_03_deadmines_helix_sticky_bomb.sql` | Helix never throwing his Sticky Bombs: his Throw Bomb spell was bound to a Winter Veil quest script that cancels the cast |
| `2026_10_11_04_deadmines_boss_loot.sql` | The Deadmines bosses often dropping only gold on Normal: each item rolled on its own at 9-19%. Now each boss drops one of its usual items every kill |
| `2026_10_12_00_deadmines_mine_bunny_drunken_haze.sql` | The Mine Bunnies in The Deadmines leaving players fully drunk for about 15 minutes, with no debuff shown, after one Drunken Haze. Binds the spell script from `deadmines-fixes.patch` that keeps the 10-second snare and slow |
| `2026_10_12_01_deadmines_heroic_vanessa_event_spawns.sql` | Vanessa VanCleef's Heroic-only nightmare event spawning on Normal too: its Vanessas kept players in combat (no logout) and a ghostly Ripsnarl stood outside the ship door. Its 21 spawns become Heroic-only |
| `2026_10_15_00_ragefire_rescue_prisoners.sql` | Ragefire Chasm's No Man Left Behind / No Orc Left Behind stopping short of 5: binds `npc_rfc_prisoner` from `ragefire-fixes.patch` to the SI:7 Rangers and Kor'kron Scouts and removes their unused SmartAI |
| `2026_10_15_01_shadowfang_faction_troops.sql` | Shadowfang Keep showing both factions' allies at once (Belmont and Forsaken corpses hostile to Alliance players at the door): puts the 237 Alliance, Horde and disease-cloud spawns in spawn groups 412-432 that `shadowfang-fixes.patch` shows by team and boss progress, and stops every Forsaken lying dead and every Belmont being stealthed |
| `2026_10_15_02_shadowfang_stone_sleepers.sql` | Shadowfang Keep's Stone Sleepers on the wall walk never waking: they now wake and attack when a player comes within 15 yards |
| `2026_10_16_01_shadowfang_lesser_gargoyles.sql` | Shadowfang Keep's Lesser Gargoyles on the wall walk never attacking: they were flagged as civilians |
| `2026_10_16_02_shadowfang_godfrey_text.sql` | Typos in Lord Godfrey's aggro and death yells |
| `2026_11_03_20_holiday_emote_casts.sql` | Day of the Dead: `/dance` with Catrina gave no skeleton and no Dead Man's Party achievement (verified in game 2026-11-03). Winter Veil: `/kiss` on a Winter Reveler gave no Mistletoe (same cause, not tested yet). Both NPCs' emote spells had no target |
| `2026_11_04_00_darkmoon_faire_first_sunday.sql` | The Darkmoon Faire starting on a different weekday every month (a fixed 30-day cycle). It now opens on the first Sunday of each month for 7 days, as on retail. Needs `holiday-schedule.patch` built first, or `worldserver` crashes on start |
| `2026_11_05_00_holiday_dates_schedule.sql` | Lunar Festival, Pilgrim's Bounty and the 4th of July fireworks never running (they ended in 2020), and Noblegarden drifting away from Easter. These holidays and Love is in the Air, Children's Week and Harvest Festival now run on the dates of their holiday (the same dates the calendar shows). Needs `holiday-schedule.patch` and the hotfix file below |
| `2026_11_05_01_darkmoon_fire_juggler_torches.sql` | Darkmoon Faire Fire Jugglers throwing their torches at players and nearby NPCs: the torch spell had no condition saying it targets Fire Jugglers |
| `2026_11_05_02_darkmoon_portal_back.sql` | Darkmoon Island's Portal Back hanging the client on the loading screen: it teleported Alliance players to Elwynn and Mulgore at once |
| `2026_11_05_03_darkmoon_race_course_hidden.sql` | Darkmoon Island's strider race course (checkpoint arches, power-up crates, tripwire posts) standing on every path for everyone: despawned in spawn group 450 until the race is scripted |
| `2026_11_05_04_darkmoon_faire_npcs.sql` | Darkmoon Faire: Selina Dourman not talking (missing gossip), the paired Fire Jugglers not throwing to each other, and the Alliance/Horde citizens and children being attackable |
| `2026_11_05_05_darkmoon_race_course.sql` | Darkmoon Island strider races: brings the race course back (undoes `2026_11_05_03`) and shows it only to players in a race. Needs `darkmoon-race.patch` |
| `2026_11_05_06_darkmoon_strider_ride.sql` | "Dusty" Brandom at the Darkmoon Island arrival hill not talking, and his Darkmoon Striders not giving the free ride to the Faire |
| `2026_11_05_07_darkmoon_race_names_and_game_prize.sql` | Race course bunnies showing their names. Delete the client's Cache folder afterwards. (Its Game Prize ticket row is undone by `_08`) |
| `2026_11_05_08_darkmoon_prize_ticket_as_quest_reward.sql` | Darkmoon Game Prize hanging the client: the Darkmoon Prize Ticket is now a currency reward of the Faire game and race quests |
| `2026_11_06_00_darkmoon_faire_npc_audit.sql` | Darkmoon Faire NPC audit: missing gossip texts (Silas, Jessica Rogers, Mola, game instructions), Ziggie Sparks menu, Christoph VonFeasel gossip flag, deprecated Chronos quest removed, old Terokkar Faire spawns removed (copies kept in `zr_dmf_terokkar_*`) |
| `2026_11_06_01_darkmoon_ring_toss.sql` | Darkmoon Faire Ring Toss: rings only hit Dubenko the turtle; his duplicate SAI credit removed |
| `2026_11_06_02_darkmoon_booth_spell_focus.sql` | Darkmoon Faire Ring Toss and Shooting Gallery: spawns the booth spell focus objects the game spells require |
| `2026_11_06_03_darkmoon_tonk_commander.sql` | Darkmoon Faire Tonk Commander: tonk cannon targets, quest credit for targets and enemy tonks, enemy tonks stay passive and respawn in 10 s |
| `2026_11_06_04_darkmoon_dubenko_wanders.sql` | Darkmoon Faire Ring Toss: Dubenko (54490) wanders up to 3 yards in his pen instead of standing still |
| `2026_11_06_05_darkmoon_firebird_rings.sql` | Darkmoon Faire Firebird's Challenge: Summon Rings script name and ring areatrigger 3069 (needs darkmoon-faire-gossip.patch) |
| `2026_11_06_06_darkmoon_horde_citizens.sql` | Darkmoon Faire Horde Citizens (55348) use orc, troll, blood elf and Forsaken models instead of Stormwind humans |
| `2026_11_06_07_darkmoon_champions_aggro.sql` | Darkmoon Faire Champions Faesrol (55732) and Isimode (55733) only attack hostile players within 5 yards |
| `2026_11_06_08_darkmoon_game_targets.sql` | Darkmoon Faire: Shooting Gallery and Tonk targets spawn alive, Shoot (101872) and tonk Cannon (102292) script names (needs darkmoon-faire-gossip.patch) |
| `2026_11_06_09_darkmoon_tauren_chieftains.sql` | Darkmoon Faire Tauren Chieftains: show loops every 5 minutes, constant "Armor" spell sound removed |
| `2026_11_06_10_darkmoon_balloon_cart.sql` | Darkmoon Faire Carl Goodup carries his balloon cart and balloons (vehicle accessories), wanders 5 yards |
| `2026_11_06_11_darkmoon_tonk_cannonballs.sql` | Darkmoon Faire Tonk Commander: enemy tonks and MiniZeps fire cannonballs (needs darkmoon-faire-gossip.patch) |
| `2026_11_06_12_darkmoon_concert_sync.sql` | Darkmoon Faire Tauren Chieftains follow the FX Controller (the song), controller respawns after 30 s (replaces the `_09` loop) |
| `2026_11_06_13_darkmoon_balloon_cart_spellclick.sql` | Darkmoon Faire Carl Goodup: spellclick rows so his cart accessories load (needs `_10`) |
| `2026_11_06_14_darkmoon_gallery_names_balloons.sql` | Darkmoon Faire: no names over the Shooting Gallery targets; Carl Goodup's balloons sit on his cart (after `_13`) |
| `2026_11_06_15_darkmoon_names_rings_balloons.sql` | Darkmoon Faire: Shooting Gallery names hidden by flags, Firebird rings keep coming, Carl's balloons back on the bunny 1 yd up (after `_14`, needs the gossip patch) |
| `2026_11_06_16_darkmoon_gallery_unselectable.sql` | Darkmoon Faire: Shooting Gallery targets not selectable, so no names over them |
| `2026_11_06_17_darkmoon_quest_items.sql` | Darkmoon Faire: Salty Sea Dog fishing, Staked Skins, Darkmoon Treasure Chest (Pit Fighter) placed (Grisly Trophies come from the gossip patch) |
| `2026_11_06_18_darkmoon_island_fishing.sql` | Darkmoon Island fishing loot from Wowhead's list (Darkmoon Daggermaw and the rest; after `_17`) |
| `2026_11_06_19_darkmoon_fishing_containers.sql` | Contents for the Sealed Darkmoon Crate and the Darkwater, Big-Mouth and Jaggal Clams |
| `2026_11_06_20_darkmoon_profession_quests_skill.sql` | Darkmoon Faire profession quests need 1 skill point instead of 75 |
| `2026_11_06_21_darkmoon_concert_fireworks.sql` | Darkmoon Faire concert: Darkmoon Firework at the five moments that cast an invisible Rain of Fire |
| `2026_11_06_22_darkmoon_deathmatch_chest_exit.sql` | Darkmoon Faire Deathmatch: looting the treasure chest teleports everyone in the pit back out to Korgol |
| `2026_11_07_00_darkmoon_race_course_float.sql` | Darkmoon races: course banners, pads and posts stay at their spawn height instead of sinking under water |
| `2026_11_07_01_darkmoon_race_tripwire_wires.sql` | Darkmoon races: tripwire stakes use the new stake script (wired pairs with a visible beam; needs the race patch) |
| `2026_11_07_02_darkmoon_race_repeatables.sql` | Darkmoon races: Let's Keep Racing! and More Big Racing! can be repeated |
| `2026_11_07_03_darkmoon_race_turn_in_text.sql` | Darkmoon races: turn-in text for the five race quests |
| `2026_11_07_04_darkmoon_race_names_token_vendors.sql` | Darkmoon Faire: race arch and camp post names hidden; empty token bags off the Game Token vendors |
| `2026_12_08_20_darkmoon_race_minizeps.sql` | Darkmoon races: Race MiniZeps seen only by racers, neutral and unattackable, floating at their spawn height and drifting around (scenery, no attack) |
| `2026_12_09_20_darkmoon_rocketeer.sql` | Darkmoon races: pick the Rocketeer racer at Malle or Patti (gossip) or on its pitstop pad; Boosters and Giant Leap button scripts |
| `2026_12_09_21_darkmoon_wanderluster.sql` | Darkmoon races: Wanderluster button scripts (Jump To Hazard, Lasso Powerup, Danger Zone) |
| `2026_12_09_22_darkmoon_race_rotating_powerups.sql` | Darkmoon races: rotating powerup pads cycle Blink/Rocket/Jump instead of showing empty |
| `2026_12_09_23_darkmoon_powermonger.sql` | Darkmoon races: Powermonger button scripts (Jump To Powerup, Battery, Overwrite, Summon Aggrobots) |
| `2026_12_15_20_winter_veil_greench.sql` | Winter Veil: Stolen Treats drop 100% from the Abominable Greench (was 1%); Greench tuned for one player |
| `2026_12_15_21_winter_veil_schedule.sql` | Winter Veil runs every year on the calendar dates (Dec 16 to Jan 2); Dec 25 presents every year (both ended in 2020) |
| `2026_12_15_22_winter_veil_scripts.sql` | Winter Veil: Crashin' Thrashin' Racer no longer invisible, Wondervolt makes Little Helpers, Disguise Kit mailed a day after A Smokywood Pastures' Thank You! |
| `2026_12_15_23_winter_veil_solo.sql` | Winter Veil solo achievements: Snowflake Volunteers and Practice Racers in Ironforge, Dancing Snowman in Dalaran (needs `winter-veil-solo.patch`) |
| `2026_12_15_24_winter_veil_greench_cc.sql` | Winter Veil: the Abominable Greench can be stunned, Gouged, Blinded, feared etc. (kept charm/grip/polymorph/banish/shackle/turn/sap immunity); damage 3.25 -> 2.75 |
| `2026_12_15_25_winter_veil_snowflake_hunt.sql` | Winter Veil: Snowflake Volunteers scattered around Ironforge, a second set around Orgrimmar, plus Practice Racers in Orgrimmar (run after `_23`) |
| `2026_12_15_26_winter_veil_smokywood_wagons.sql` | Winter Veil: Smokywood Pastures wagons in Stormwind, Ironforge and Orgrimmar back in Winter Veil (were on Brewfest) |
| `2026_12_15_27_winter_veil_orgrimmar_floating_lights.sql` | Winter Veil: five floating Lights by the Pandaren tent in Orgrimmar's Valley of Wisdom removed |
| `2026_12_15_28_winter_reveler_faction.sql` | Winter Veil: Winter Revelers in the inns friendly again (could be attacked) |
| `2026_12_17_20_smokywood_thank_you_daily_prereq.sql` | Winter Veil: A Smokywood Pastures' Thank You! offered after the daily You're a Mean One... (the daily never counted as its prerequisite) |
| `2026_12_17_21_copper_racers_race.sql` | Winter Veil: Trusty/Zippy/Heavy Copper Racers race 20 yards ahead instead of sitting still |
| `2026_12_19_20_mean_one_daily_after_thank_you.sql` | Winter Veil: You're a Mean One... stays a daily after A Smokywood Pastures' Thank You! is done |
| `2026_12_25_20_winter_veil_gifts.sql` | Winter Veil: every vintage gift (2007-2019) offered under the Dec 25 trees; empty gift boxes filled |
| `2026_12_25_21_winter_veil_garb_vendors.sql` | Winter Veil (custom): Smokywood Pastures vendors sell the Winter Clothes and Winter Boots for 'Tis the Season |
| `2026_12_25_22_winter_veil_gift_faction_toys.sql` | Winter Veil: 2017-2019 gifts always hold your faction's toy (could open empty) |
| `2026_12_25_23_winter_veil_practice_flyers.sql` | Winter Veil (custom): Practice Flyers in Ironforge and Orgrimmar for The Danger Zone; Rocket Attack on the Flyer's bar (needs `winter-veil-flyers.patch`) |
| `2026_12_25_24_winter_veil_bros_mistletoe.sql` | Winter Veil: Mistletoe can be used on the Brothers for Bros. Before Ho Ho Ho's (CAN_ASSIST type flag; was "Invalid target") |
| `2026_11_07_05_darkmoon_token_vendors_one_pair.sql` | Darkmoon Faire: token vendors sell only the 60s pouch and the 1g 92s sack (after `_04`) |
| `2026_11_07_06_darkmoon_carousel_empty.sql` | Darkmoon Faire: carousel rides removed, the platform spins empty |
| `2026_11_07_30_darkmoon_island_rares.sql` | Darkmoon Island rares: Darkmoon Rabbit spawned (its pet always drops, no solo-lethal bite), Moonfang gets her fight and always drops one of her items, Death Metal Knight spawned in the Cauldron of Rock with his sword; all three are elites that scale with your level (verified in game 2026-11-07) |
| `2026_11_09_30_orgrimmar_balloon_pandaren.sql` | Orgrimmar: Chao-Ju, Jiming, Winwa, Winsum and Jising stay in the hot air balloon basket outside the front gate instead of falling to the ground (verified in game 2026-11-09) |
| `2026_11_11_03_scholomance_rework.sql` | Scholomance (map 1007): story NPCs and objects from Pandaria 5.4.8, encounters, level scaling, stairs exit, graveyard (needs `scholomance.patch`) |
| `2026_11_11_04_scholomance_door_rotation.sql` | Scholomance: gates no longer stand sideways (rotation from orientation, 12 doors) |
| `2026_11_11_05_scholomance_object_names.sql` | Scholomance: English names for 13 objects that were in French |
| `2026_11_11_06_scholomance_gandling_level.sql` | Scholomance: Darkmaster Gandling 59080 levels, expansion and rank (no more one-hit kill) |
| `2026_11_11_07_scholomance_gandling_hover.sql` | Scholomance: Gandling 58875 hovers instead of swimming in the air |
| `2026_11_12_00_scholomance_early_entrance_trigger.sql` | Scholomance: old entrance trigger 6339 removed, so you only enter at the portal down the stairs |
| `2026_11_11_30_stormwind_harbor_ship_double_spawns.sql` | Stormwind Harbor: the 7th Legion warship crew (riflemen, marines, Arator, Grand Admiral Jes-Tereth) stands once instead of twice (verified in game 2026-11-11) |
| `2026_11_11_31_bloodhoof_shaman_trainers_stacked.sql` | Bloodhoof Village: only Narm Skychaser stands at the shaman trainer spot (Tarl Cloudsong stacked on him is removed) (verified in game 2026-11-11) |
| `2026_11_12_01_dire_maul_west.sql` | Dire Maul, Capital Gardens: six stray Mana Burst spawns removed; 15 patrols and 7 wanderers (needs `dire-maul-west.patch` for the shield generators) |
| `2026_11_12_02_dire_maul_kalendris_dominate.sql` | Dire Maul, Capital Gardens: Magister Kalendris dominates only a second player, so he no longer resets when fought solo |
| `2026_11_13_00_uldaman.sql` | Uldaman: the Stone Keepers, Archaedas and his minions can be attacked once awake, all four minion kinds wake with Archaedas, the Keystone starts usable; 12 patrols and 51 wanderers (needs `uldaman.patch`) |
| `2026_11_13_01_uldaman_overspawns.sql` | Uldaman: two stacked trogg packs thinned (12 -> 4 in the first hall, 5 -> 3 Stonevault Brawlers) |
| `2026_11_13_02_uldaman_obsidian_shards.sql` | Uldaman: the Obsidian Shards the Obsidian Sentinel splits off attack instead of standing still |
| `2026_11_13_03_dire_maul_north.sql` | Dire Maul, Gordok Commons: Gordok Mastiffs attackable, Guard Slip'kik no longer permanently stunned, Gordok Spirits around King Gordok's arena stay out of the fight, Guard Fengus patrols past his chest; stacked Warpwood Pods (whole map) cut to one per spot; 6 patrols and 50 wanderers |
| `2026_11_13_04_dire_maul_slipkik_trap.sql` | Dire Maul, Gordok Commons: repairing the Broken Trap (quest A Broken Trap, now repeatable) makes Guard Slip'kik walk into the Fixed Trap and freeze, so you can walk past him |
| `2026_11_13_05_dire_maul_ogre_suit_quests.sql` | Dire Maul, Gordok Commons: Knot Thimblejack offers the repeatable The Gordok Ogre Suit only after the first one is done, instead of both at once |
| `2026_11_13_06_dire_maul_gordok_tribute.sql` | Dire Maul, Gordok Commons: the tribute run ending. King Gordok's death brings in Mizzle the Crafty and makes a living Cho'Rush stand down; Mizzle crowns you and gives the Gordok Tribute once, with one extra roll per guard left alive (needs `dire-maul-north.patch`) |
| `2026_11_20_00_stratholme_main_gate.sql` | Stratholme, Main Gate: the Argent Crusaders fight the Scourge in the streets as a backdrop (nobody dies, needs `staged-npc-battles.patch`), Ravaged Cadavers no longer permanently stunned, 29 patrols and 24 wanderers |
| `2026_11_20_01_stratholme_main_gate_thinning.sql` | Stratholme, Main Gate: the eight densest packs cut to AzerothCore's size, 51 mobs removed (mostly the 8.x skeletons and stacked cadavers; backup tables `zr_backup_strat_mg_*`) |
| `2026_11_21_00_stratholme_crusader_faction.sql` | Stratholme, Main Gate: Argent Crusaders fight the Risen too (faction 2115, defensive, start rows for seven more kinds) |
| `2026_11_21_01_stratholme_patchwork_horror.sql` | Stratholme, Main Gate: Patchwork Horrors selectable again (dump had `dynamicflags` 2, hide model) |
| `2026_11_21_02_stratholme_postboxes.sql` | Stratholme: postboxes call their three Undead Postmen again (action lists missing from the dump, copied from Pandaria 5.4.8) |
| `2026_11_21_03_stratholme_scarlet_cannons.sql` | Stratholme, Main Gate: loaded Scarlet Cannons fire Cannon Fire and kill Willey's Risen Riflemen |
| `2026_11_21_04_stratholme_balnazzar_domination.sql` | Stratholme, Main Gate: Balnazzar's Domination only takes a player other than his top-threat target (solo he no longer resets to full health) |
| `2026_11_21_05_stratholme_service_entrance.sql` | Stratholme, Service Entrance: Ash'ari Crystals break when their five Thuzadin Acolytes die, Slaughter Square portcullises spawned, Dungeon Finder credit on Lord Aurius Rivendare, bosses and sentries staged against the crusaders, Stonespine pooled to one spawn, 26 pre-placed Mindless Undead removed (backup `zr_backup_strat_se_*`; needs `stratholme.patch`) |
| `2026_11_21_06_stratholme_service_entrance_crusaders.sql` | Stratholme, Service Entrance: the mounted Argent Crusaders fight the Scourge next to them as a backdrop (faction 2115, start rows, defensive; staged battle flag on the rest of the wing's trash) |
| `2026_11_21_08_stratholme_trapped_crates.sql` | Stratholme: the vermin Supply Crates open again (the trap sitting on each, which a rogue clicked and tried to disarm, is gone; opening a crate lets out its bugs, maggots, rats or plague mist as in AzerothCore; backup `zr_backup_strat_crate_traps`) |
| `2026_11_21_09_zulfarrak.sql` | Zul'Farrak: 81 pyramid trolls standing before the event removed (sniffed event summons; backup `zr_backup_zf_pyramid_creature`), Sergeant Bly's crew back in their cages, Zerillis pooled to one spawn (needs `zulfarrak.patch`) |
| `2026_11_22_00_blackrock_depths_detention.sql` | Blackrock Depths, Detention Block: scenario row removed (the patch picks one per wing), Dungeon Finder no longer ends at Gerstahn, Ring of Law event statics (Grimstone and 18 beasts) and 48 creatures stacked on the same spot removed (backup `zr_backup_brd_creature`), Warbringer Constructs peaceful scenery, Black Vault coffers open with their keys, two Horde quest givers no longer hostile to the Alliance (needs `blackrock-depths.patch`) |
| `2026_11_22_01_blackrock_depths_faction_quests.sql` | Blackrock Depths: the Alliance and Horde quest chains are limited to their own races, as in Pandaria 5.4.8 (the patch hides the other side's givers) |
| `2026_11_22_02_blackrock_depths_grim_guzzler.sql` | Blackrock Depths, Grim Guzzler: the L70ETC concert plays at Brewfest only (it was on events that ended years ago, so it never played), Guzzling and Hammered Patrons use the bar's neutral faction like the Grim Patrons |
| `2026_11_22_03_blackrock_depths_upper_city.sql` | Blackrock Depths, Upper City: the Lyceum's Shadowforge Braziers start unlit so the Shadowforge Torches can light them and open the Golem Room doors, the Throne Room doors stay shut until Magmus dies, and Flamelash's seven sniffed Burning Spirits are gone (backup `zr_backup_brd_creature`) |
| `2026_11_22_04_blackrock_depths_panzor.sql` | Blackrock Depths: Panzor the Invincible spawned twice (the second spawn was a 12% pool spawn in Pandaria 5.4.8, and this database has no pools); one left (backup `zr_backup_brd_creature`) |
| `2026_11_22_05_blackrock_depths_bar_patrons.sql` | Blackrock Depths: 18 Grim Guzzler patrons stood twice (AzerothCore spots on top of Pandaria's); removed (backup `zr_backup_brd_creature`), plus 64 imported patron formation rows that mixed in Northrend creatures (backup `zr_backup_brd_creature_formations`) |
| `2026_11_22_06_blackrock_depths_bar_life.sql` | Blackrock Depths, Grim Guzzler: 45 patrons sit on chairs (huddle at 845,-161 broken up), idle emotes, stand up when pulled; Hurley Blackbreath and cronies hidden until the Thunderbrew Lager Kegs are broken (AzerothCore script); backups `zr_backup_brd_creature_moved`, `zr_backup_brd_creature_addon`, `zr_backup_brd_smart_scripts` |
| `2026_11_22_07_blackrock_depths_bar_seats_light.sql` | Blackrock Depths, Grim Guzzler: 19 more patrons seated (lower floor), 64 of 69 sit; L70ETC Music Doodad (concert rig) only at Brewfest |
| `2026_11_22_08_blackrock_depths_eranikus_shade.sql` | Blackrock Depths: two unselectable Eranikus' Shades (not in Pandaria or AzerothCore) removed by the bar and bridge, suspected of the purple glow band (backup `zr_backup_brd_creature`) |
| `2026_11_22_09_blackrock_depths_hurley_kegs.sql` | Blackrock Depths: the Thunderbrew Lager Kegs tell Hurley Blackbreath directly (keg-to-keg SAI target 13 finds nothing in this core), so the third broken keg brings him and his cronies |
| `2026_11_22_10_blackrock_depths_ribbly_npc_immune.sql` | Blackrock Depths: Ribbly Screwspigot and his cronies immune to NPCs again (AzerothCore has it), so Hurley Blackbreath doesn't fight them |
| `2026_11_22_11_blackrock_depths_blackbreath_cronies.sql` | Blackrock Depths: Hurley Blackbreath's three cronies normal instead of elite for solo play (backup `zr_backup_brd_creature_template`) |
| `2026_11_22_20_fishing_tournaments.sql` | Holidays: Stranglethorn Fishing Extravaganza back on Sundays 14:00-16:00 (old double spawns removed) and Kalu'ak Fishing Derby on Saturdays 14:00-15:00 with Blacktip Sharks in Northrend schools |
| `2026_11_23_00_blackrock_depths_concert_controllers.sql` | Blackrock Depths: six L70ETC concert controllers next to the Grim Guzzler stage spawn only on Brewfest (event 24) |
| `2026_11_23_01_blackrock_depths_concert_crew_fog.sql` | Blackrock Depths: concert crew Mizli Crankwheel and Ognip Blastbolt spawn only on Brewfest; Ognip's fog aura (105389) was the purple mist over the floors |
| `2026_11_23_02_sunken_temple_fixes.sql` | Sunken Temple: nine static Atal'ai Deathwalker's Spirits removed (Deathwalkers summon them on death), Jammal'an the Prophet's doubled script replaced (no extra Dreamscythe/Weaver on death), Dreamscythe and Weaver moved off Morphaz and Hazzas to Pandaria's spots (backups `zr_backup_st_creature`, `zr_backup_st_smart_scripts`) |
| `2026_11_23_03_sunken_temple_avatar_shrine.sql` | Sunken Temple: the Avatar of Hakkar stays hidden until the Shrine of the Soulflayer is used (Pandaria's C++ script missing here), then attacks the nearest player |
| `2026_11_23_04_sunken_temple_malfurion_trigger.sql` | Sunken Temple: area trigger 4016 no longer summons a Malfurion Stormrage on every entry (classic quests gone; backup `zr_backup_st_areatrigger_scripts`) |
| `2026_11_23_05_lower_blackrock_spire_fixes.sql` | Lower Blackrock Spire: scenario 734 added, Pandaria's rare and spider egg pools copied, 95 Rookery Whelps / 2 Eranikus' Shades / static Gizrul removed, Omokk's Head always drops and starts Urok Doomhowl's challenge (event 4845 waves, ogres normal); backups `zr_backup_lbrs_*` |
| `2026_11_23_06_blackrock_spire_unit_flags.sql` | Blackrock Spire: Scarshield Legionnaires no longer stunned, Scarshield casters no longer silenced, Blackhand Elites/Assassins targetable, Nefarius friendly, Emberseer on his jailers' faction (Pandaria values; backup `zr_backup_brs_creature_template`) |
| `2026_11_23_07_upper_blackrock_spire_drakkisath_doors.sql` | Upper Blackrock Spire wing: General Drakkisath's two doors spawn open (core never opens them) |
| `2026_11_23_08_upper_blackrock_spire_arena_thinned.sql` | Upper Blackrock Spire wing: Rend's arena thinned by half (9 whelps, 4 dragonspawn, 2 handlers kept; backup `zr_backup_brs_arena_creature`) |
| `2026_11_23_09_lower_blackrock_spire_stacked_scarshield.sql` | Lower Blackrock Spire: 30 spawns stacked on another of a different entry removed (mostly Scarshield), second Ghok Bashguud pooled at 12% with the Veteran under him (backups `zr_backup_lbrs_stacked_*`) |
| `2026_11_23_10_lower_blackrock_spire_spirestone_doubles.sql` | Lower Blackrock Spire: 7 spawns 0.7-1.9 y from another removed (Spirestone Reavers, Ogre Magus, 2 Scarshield) plus one Spirestone Mystic for flow, static Spirestone Butcher and Lord Magus moved into their rare pools (backups `zr_backup_lbrs_spirestone_*`) |
| `2026_11_23_11_blackrock_spire_awbee_ledge.sql` | Blackrock Spire: Awbee and two Blackhand Thugs removed, their ledge has no floor in 8.3.7 and they showed on the Lower floor out of reach (backups `zr_backup_brs_awbee_*`) |
| `2026_11_23_12_lower_blackrock_spire_run_tweaks.sql` | Lower Blackrock Spire: Vosh'gajin's trolls spread on AzerothCore's spots, Spirestone Warlord 49130 removed, doorway Warlord/Berserker pack split in two pairs, empty Unfired Plate Gauntlets removed, a Bloodaxe Raider and Worg moved down from Zigris' landing (backups `zr_backup_lbrs_tweaks_*`) |
| `2026_11_23_13_lower_blackrock_spire_voshgajin_hex.sql` | Lower Blackrock Spire: Shadow Hunter Vosh'gajin on SmartAI, Hex 16097 (8 s, interruptible) every 25-30 s instead of the C++ 20-second hex every 15 s |
| `2026_11_23_14_upper_blackrock_spire_teleporter.sql` | Blackrock Spire (PARKED, spawn kept in `zr_parked_ubrs_guide_creature`): new NPC Scarshield Guide (4822900) at the Lower Spire entrance moves you to old Upper Spire's Dragonspine Door in the same instance (the hall and portal now lead to the Warlords UBRS) |
| `2026_11_14_70_guild_vendor_locks.sql` | Guild vendors: all 12 sell the BFA guild reward list (Dalaran and Shattrath sell both factions' items) and lock each item like the guild Rewards tab: guild reputation rank + guild achievements + faction. Removes the dead 'Guild Level' locks (needs `guild-progression.patch`; backups `zr_guild_vendor_backup_npc_vendor` / `zr_guild_vendor_backup_conditions`) |
| `2026_11_12_30_tdb735_smartai_for_scriptless_npcs.sql` | 854 old-world NPCs that only meleed get their SmartAI scripts from TDB 7.3.5 (casts, gossip and quest events); Ghostclaw Lynx Rake verified in game 2026-11-12 |
| `2026_11_12_31_tdb735_patrols.sql` | 733 open-world NPCs that stood still walk their TDB 7.3.5 patrol paths, 8 followers in formation (Orgrimmar Grunts verified in game 2026-11-12) |
| `2026_11_12_32_tdb735_missing_rares.sql` | 13 rare beasts from TDB 7.3.5 spawned (7 in Silithus, 6 in Tirisfal Glades), hostile at their TDB levels |
| `2026_11_12_33_tdb735_transport_crews.sql` | Boats, zeppelins, turtles and gunships sail with their TDB 7.3.5 crews instead of empty (verified in game 2026-11-12) |
| `2026_11_12_34_orgrimmar_wind_riders_and_docks.sql` | Orgrimmar: 149 frozen Wind Riders replaced by 43 flying patrols; NPCs standing in the docks water removed (verified in game 2026-11-12) |
| `2026_11_12_35_stormwind_wizards_sanctum.sql` | Stormwind Wizard's Sanctum: the tower portal takes you to the portal room and back (verified in game 2026-11-12) |
| `2026_11_12_36_retire_stormwind_boralus_ship.sql` | Stormwind Harbor: The Relentless (Boralus ship) retired, it clipped through The Bravery at the shared pier (verified in game 2026-11-12) |
| `2026_11_12_37_stormwind_portal_room_exit.sql` | Stormwind portal room: the exit portal sends you back out (verified in game 2026-11-12) |
| `2026_11_12_38_retire_thundercaller.sql` | Orgrimmar - Undercity zeppelin retired; the Orgrimmar and Tirisfal tower portals take you between the two (verified in game 2026-11-12) |
| `2026_11_12_39_vashjir_ship_crew.sql` | Ship to Vashj'ir (Horde): its crew rides the ship instead of standing in the Orgrimmar docks water; 5 pier guards restored (verified in game 2026-11-12) |
| `2026_11_12_40_vashjir_ship_quest_phase.sql` | Ship to Vashj'ir (Horde) and its crew only show on "Call of Duty" (25924) (needs `transport-phase-visibility.patch`; its arrival script is replaced by `_47`) |
| `2026_11_12_41_call_of_duty_objective_text.sql` | "Call of Duty": the tracker says "Ride the mercenary ship to Vashj'ir" instead of "Submerge Bunny slain" (verified in game 2026-11-12) |
| `2026_11_12_42_orgrimmar_berth_scenery_phase.sql` | Orgrimmar docks: the scenery ships at the Vashj'ir berth hide while you are on "Call of Duty" (verified in game 2026-11-12) |
| `2026_11_12_43_vashjir_ship_ride_end.sql` | Ship to Vashj'ir: phase 170 over the sea areas along the route (its script change is replaced by `_47`) |
| `2026_11_12_44_vashjir_route_default_phase.sql` | Ship to Vashj'ir: normal spawns stay visible along the route and in Vashj'ir while on the quest (verified in game 2026-11-12) |
| `2026_11_12_45_vashjir_ship_riders_from_orgrimmar.sql` | Ship to Vashj'ir: script that remembered riders at Orgrimmar (did not work; replaced by `_47`) |
| `2026_11_12_46_orgrimmar_berth_ship_crew_phase.sql` | Orgrimmar docks: the Argus intro NPCs on the hidden Horde ship hide with it (verified in game 2026-11-12) |
| `2026_11_12_47_vashjir_ship_stop_trigger.sql` | Ship to Vashj'ir: riders at the stop above Vashj'ir are pulled down to Erunak Stonespeaker and get "Call of Duty" credit (verified in game 2026-11-12) |
| `2026_11_12_48_vashjir_ship_eastern_stop_copies.sql` | Ship to Vashj'ir: Turgore, Adarrah and 17 bunnies sniffed on its deck no longer float at its Eastern Kingdoms stop |
| `2026_11_13_30_love_boats_and_guard_perfume.sql` | Love is in the Air: love boats only sail Darnassus and Undercity during the event (summoned, no static boats), guards only get Heavily Perfumed during the event |
| `2026_11_14_30_thunder_bluff_pass.sql` | Thunder Bluff: Spanish Baine copy removed, wind riders, Bluffwatchers and other walkers on TDB 7.3.5 patrol paths instead of standing snapshots, stacked guild pets spread out, Midsummer pieces only during the event |
| `2026_11_14_31_orgrimmar_undercity_silvermoon_pass.sql` | Orgrimmar, Undercity, Silvermoon: exact double spawns and Mag'har inside grunts removed, standing copies of walkers replaced by TDB 7.3.5 patrols, stacked pets spread out, Midsummer and Lunar pieces only during their events |
| `2026_11_14_32_alliance_cities_pass.sql` | Stormwind, Ironforge, Darnassus, Exodar: double spawns and objects removed, still gryphon/hippogryph riders and standing copies of walkers replaced by TDB 7.3.5 flight paths and patrols, stacked pets spread out, Midsummer, Pilgrim's Bounty and Hallow's End pieces only during their events |
| `2026_11_16_30_foreign_object_and_npc_names.sql` | 292 objects with French or Russian names (mailboxes, ladders, Draenor and Argus props) and 45 NPCs (Genn Greymane, Gidwin Goldbraids, the mammoth and yak vendors and the Zandalar critters named "0") get their English names |
| `2026_11_16_31_remaining_cities_pass.sql` | Stormshield, Warspear, Boralus, Dazar'alor, both Dalarans, Shattrath: doubled NPCs and stacked furniture removed, Skybreaker Marines no longer six deep, hostile Terokk summons gone from Lower City, Stormshield officers and cart horses walk, Broken Isles Dalaran's Pilgrim's Bounty and Brewfest pieces only during their events |
| `2026_11_16_32_elwynn_forest_review.sql` | Elwynn Forest: doubled mobs trimmed to the TDB 8.3.7 count (critters and wild pets untouched), Royal Guard blobs replaced by the mounted gate-to-Eastvale patrol, doubled named NPCs removed, Goldshire Wickerman and other holiday pieces only during their events |
| `2026_11_16_33_dun_morogh_review.sql` | Dun Morogh, Coldridge Valley, New Tinkertown: doubled mobs trimmed to the TDB 8.3.7 count (critters and wild pets untouched), missing Keg of Gnomenbrau quest objects added, Midsummer and Noblegarden pieces only during their events |
| `2026_11_16_34_gnomeregan_convoys.sql` | New Tinkertown road: frozen Gnomeregan Recruit ammo-cart convoys and Gnome Travelers replaced by 3 recruits that hitch their carts and march toward Kharanos and a mounted traveler group riding the other way |
| `2026_11_16_35_teldrassil_review.sql` | Teldrassil, Shadowglen: a few extra Grells and Webwood Spiders, stacked Boglings and doubled Fel Cones removed; Midsummer and Noblegarden pieces (incl. all Noblegarden Bunny Controllers) only during their events |
| `2026_11_16_36_azuremyst_isle_review.sql` | Azuremyst Isle, Ammen Vale: doubled mobs trimmed to TDB 8.3.7, Midsummer and Noblegarden pieces only during their events |
| `2026_11_16_37_eversong_woods_review.sql` | Eversong Woods, Sunstrider Isle: doubled mobs trimmed to TDB 8.3.7, Midsummer and Noblegarden pieces only during their events |
| `2026_11_16_38_durotar_review.sql` | Durotar, Valley of Trials, Echo Isles: doubled mobs trimmed, Brew of the Month vendors and Hallow's End/Noblegarden pieces tied to their events |
| `2026_11_16_39_mulgore_review.sql` | Mulgore, Camp Narache: heavy overspawn (Venture Co., Prairie Wolf Alphas, Flatland Prowlers, harpies) trimmed to TDB 8.3.7, doubled herb nodes removed |
| `2026_11_16_40_tirisfal_glades_review.sql` | Tirisfal Glades, Deathknell: doubled mobs trimmed, Brill's Midsummer and Hallow's End pieces only during their events |
| `2026_11_16_41_wandering_isle_review.sql` | The Wandering Isle: two doubled objects removed |
| `2026_11_16_42_kezan_review.sql` | Kezan: one doubled citizen and three doubled fire effects removed |
| `2026_11_16_43_gilneas_review.sql` | Gilneas: 139 loose Wolfmaw Outriders replaced by TDB's mounted Riding War Wolves, doubled watchmen and mastiffs trimmed, doubled objects removed |
| `2026_11_16_44_northwatch_caravans.sql` | Durotar south road: frozen Northwatch supply caravans (floating crates, lugs inside them, invisible carriers) replaced by caravans that spawn and carry their crates along the road |
| `2026_11_16_45_tirisfal_undercity_followup.sql` | Undercity: leftover green fires on the bank and at the Ruins of Lordaeron removed, Forsaken Bats hover instead of darting around; Tirisfal's Winter Veil wreaths only during Winter Veil |
| `2026_11_16_46_orgrimmar_toy_cart.sql` | Orgrimmar, The Drag: loose Toy Cart and its bunny next to Blax Bottlerocket removed (he pulls his own) |
| `2026_11_16_47_northwatch_caravan_riders.sql` | Durotar: Northwatch caravans now carry their lugs and supply crates (click spell the core needs before it loads vehicle passengers) |
| `2026_11_16_48_wandering_isle_trainees.sql` | The Wandering Isle: Huojin/Tushui trainees no longer pull each other; they fight one on one and yield at 10% for The Lesson of Stifled Pride |
| `2026_11_16_49_wandering_isle_trainee_damage.sql` | The Wandering Isle: trainees deal half melee damage and use their special attack every 5-7 s, so a level 1 player can win |
| `2026_11_16_50_masters_flame_aura.sql` | The Wandering Isle: Master Shang Xi takes The Master's Flame back when The Lesson of the Burning Scroll is turned in |
| `2026_11_16_51_jaomin_ro_damage.sql` | The Wandering Isle: Jaomin Ro deals half melee damage and uses his specials every 10-14 s |
| `2026_11_16_52_jaomin_ro_hawk_dive.sql` | The Wandering Isle: Jaomin Ro's Hawk Diving to Earth no longer puts him in a hawk vehicle, so he stops vanishing and resetting |
| `2026_11_16_53_master_shang_xi_flame.sql` | The Wandering Isle: Master Shang Xi gives The Master's Flame only during The Lesson of the Burning Scroll and can no longer be clicked onto |
| `2026_11_16_54_lost_isles_pterrordax.sql` | The Lost Isles: Pterrordax Scavengers wander over 10 yards (TDB) instead of jittering in 3 |
| `2026_11_17_30_ghostlands_review.sql` | Ghostlands review: overspawns trimmed and missing TDB spawns added, wander set to TDB, rares pooled, patrols on their paths, holiday spawns tied to their events |
| `2026_11_17_31_bloodmyst_isle_review.sql` | Bloodmyst Isle review: overspawns trimmed and missing TDB spawns added, wander set to TDB, patrols on their paths, holiday spawns tied to their events |
| `2026_11_17_32_darkshore_review.sql` | Darkshore review: overspawns trimmed and missing TDB spawns added, wander set to TDB, rares pooled, holiday spawns tied to their events |
| `2026_11_17_33_northern_barrens_review.sql` | Northern Barrens review: overspawns trimmed and missing TDB spawns added, wander set to TDB, rares pooled, patrols on their paths |
| `2026_11_17_34_silverpine_forest_review.sql` | Silverpine Forest review: overspawns trimmed and missing TDB spawns added, wander set to TDB, rares pooled, holiday spawns tied to their events |
| `2026_11_17_35_ruins_of_gilneas_review.sql` | Ruins of Gilneas review: overspawns trimmed and missing TDB spawns added, wander set to TDB |
| `2026_11_17_36_loch_modan_review.sql` | Loch Modan review: overspawns trimmed and missing TDB spawns added, wander set to TDB, rares pooled, holiday spawns tied to their events |
| `2026_11_17_37_westfall_review.sql` | Westfall review: overspawns trimmed and missing TDB spawns added, wander set to TDB, rares pooled, holiday spawns tied to their events |
| `2026_11_17_38_lost_isles_review.sql` | The Lost Isles review: overspawns trimmed and missing TDB spawns added, wander set to TDB |
| `2026_11_17_39_azshara_review.sql` | Azshara review: overspawns trimmed and missing TDB spawns added, wander set to TDB, rares pooled, holiday spawns tied to their events |
| `2026_11_17_40_lost_isles_bomb_monkeys.sql` | The Lost Isles: seven Bomb-Throwing Monkeys stand on the ground instead of floating in the fly pose |
| `2026_11_17_41_second_tier_doubles.sql` | Second-tier zones: unique NPCs standing twice (Deborah Fain and others) and stacked copies removed, Sentinel Hill guards and gnolls fight again |
| `2026_11_17_42_sentinel_hill_balance.sql` | Westfall: Sentinel Hill guards no longer outnumbered by added gnolls, six stray Defias removed |
| `2026_11_17_43_second_tier_reaudit.sql` | Second-tier zones re-audit: staged fights wander again, fighters and quest-phase spawns put back, unbalanced adds removed |
| `2026_11_17_44_staged_battles.sql` | Staged NPC battles last (needs `staged-npc-battles.patch`): flag 0x400 on the fighters in Westfall, Silverpine, Ruins of Gilneas, Azshara and the Northern Barrens; Sentinel Hill gnolls and guards 1:1 with 8.3.7; Counterattack! event leftovers removed; rowboat sea dogs and dead bodies stop wandering |
| `2026_11_17_45_darkshore_shatterspear_pass.sql` | Darkshore, Shatterspear Pass as in 8.3.7: raiders lie dead (8.3.7 template flags), sentinels stand guard; 18 raiders and 17 sentinels at 8.3.7 spots |
| `2026_11_17_46_staged_battles_start.sql` | Staged battle pairs that both stand still start fighting: out of combat, Sentinel Hill gnolls, Talrendis Raiders and some Ruins of Gilneas fighters attack the closest opponent within 8 yards |
| `2026_11_18_30_shatterspear_vale_phases.sql` | Darkshore, Shatterspear Vale: living Champions (phase 308) until The Ancients' Ire is turned in, then the 8.3.7 aftermath with 41 dead Champions (phase 310); Raiders 33071 lie dead; classic Shatterspear Trolls/Drummers removed; nothing wanders |
| `2026_11_18_31_ruins_of_gilneas_phases.sql` | Ruins of Gilneas: the Forsaken Forward Command battle (8.3.7 phase 274) until What Tomorrow Brings is turned in, then the overrun camp with the 7th Legion marching in (phase 312); stray Lorna Crowley/Lord Walden summon copies removed |
| `2026_11_18_32_ruins_of_gilneas_battle_counts.sql` | Ruins of Gilneas: the Forward Command battle 1:1 with 8.3.7 (Worgen Rushers 110 -> 46, Rebels 55 -> 30, Vanguards to the 8.3.7 spots); the floating, unselectable Blightspreaders on the catapults removed |
| `2026_11_18_33_ruins_of_gilneas_rushers_inside.sql` | Ruins of Gilneas: 11 Worgen Rushers back inside the Forward Command, one per defender (our own tuning); Rusher fight starter reach 5 yards, Sharpshooters added as targets |
| `2026_11_18_34_ruins_of_gilneas_forest_pairs.sql` | Ruins of Gilneas: 29 more Worgen Rushers paired with lone Forsaken Vanguards in the forest around the Forward Command (our own tuning) |
| `2026_11_18_35_default_phase_in_phased_zones.sql` | Darkshore and Ruins of Gilneas: always add default phase 169 next to the quest phases of 2026_11_18_30/31, so normal spawns stay visible |
| `2026_11_18_40_razor_hill_grunt_directions.sql` | Durotar: Razor Hill Grunt directions (menu 3285 links, "A class trainer" restored, class menu realigned, markers for Jabul/Un'Thuwa/Burok) |
| `2026_11_18_41_profession_trainer_menus.sql` | Runda and the other 10 "Profession Trainer" NPCs: every "Train me in X." option opens that profession's trainer list |
| `2026_11_18_42_profession_trainers_isolated.sql` | KTC Train-a-Tron Deluxes (Lost Isles, Azshara), Whittler Dewei and the Profession Liaisons: training and shop options open their lists |
| `2026_11_18_43_ticking_time_bomb_fuse.sql` | Northwatch Marine's Ticking Time Bomb: ticks for 3 seconds where it lands, shows its bomb (spell 79727), then explodes |
| `2026_11_18_44_sergeant_curtis_one_spawn.sql` | Tiragarde Keep: Sergeant Curtis's two spawn points pooled, one up at a time |
| `2026_11_18_45_treasure_chest_loot.sql` | Maplewood and Runestone Treasure Chests: each uses its 8.3.7 loot table again, so none opens empty |
| `2026_11_18_46_holiday_spawn_events.sql` | Holiday spawns on their 8.3.7 events (Pilgrim's Bounty, Brewfest, Isle of Conquest, Strand of the Ancients, L70ETC and others) |
| `2026_11_18_47_brew_of_the_month.sql` | Brew of the Month Club: monthly events run again, Orgrimmar vendor sells the month's brew, Ironforge gets all 12 vendors (run after 46) |
| `2026_11_18_48_brew_club_recruiters_all_year.sql` | Larkin Thunderbrew (Ironforge) and Ray'ma (Orgrimmar) stand all year, so the Brew of the Month Club can be joined outside Brewfest |
| `2026_11_18_49_brew_club_lockouts.sql` | Ray'ma's shop needs a Brewfest Prize Token and the Orgrimmar Brew Vendor needs club membership, like their Ironforge twins (our own change) |
| `2026_11_18_36_brew_vendor_single_item.sql` | Monthly Brew Vendors list their brew once (the same-named second copy removed, as in 8.3.7) |
| `2026_11_19_30_northern_stranglethorn_spots.sql` | Northern Stranglethorn: Kurzen Medicine Men stand still, second Krazek removed, Ahune's lieutenants only during Midsummer |
| `2026_11_19_31_stealthers_creep_not_hover.sql` | Stealthed creatures (Kurzen Commando and 15 more) creep on the ground instead of floating |
| `2026_11_19_32_northern_stranglethorn_review.sql` | Northern Stranglethorn review: 49 extras removed, 92 missing 8.3.7 spawns added, Gluggl and Roloch one at a time, 362 mobs stand still |
| `2026_11_20_30_digsite_zombie_survivors.sql` | Cape of Stranglethorn: left-over Digsite Zombie Survivors removed, summoned ones despawn after 5 s |
| `2026_11_20_31_duskwood_watcher_doubles.sql` | Duskwood: doubled watchers Jordan, Fraizer, Mocarski and Bukouris down to one each |
| `2026_11_20_32_lakeshire_fight_club.sql` | Redridge: Lakeshire Inn basement fight club staged by the Keeshan quests as in 8.3.7 |
| `2026_11_20_33_lakeshire_fight_club_punches.sql` | Redridge: fight club fighters on SmartAI, Dumpy/Keeshan attack their Big Earl and he fights back (stops at 85%) |
| `2026_11_20_34_maidens_fancy_leftovers.sql` | Ratchet/Booty Bay: Masker copies and floating chairs removed; deck chairs and two missing crewmen on The Maiden's Fancy |
| `2026_11_20_35_theramore_dock_chairs.sql` | Theramore dock: 18 floating Lady Mehley chairs removed |
| `2026_11_20_36_andorhal_two_battles.sql` | Western Plaguelands: Andorhal's Scourge battle (8.3.7 layout) and later Alliance-Horde battle in phases 314/317, both fighting |
| `2026_11_20_37_western_plaguelands_review.sql` | Western Plaguelands zone review: extras and stacked copies removed, rares pooled, missing spawns added, movement as 8.3.7 |
| `2026_11_23_30_pilgrims_bounty_feast_chairs.sql` | Pilgrim's Bounty: 159 loose (doubled) feast chairs removed, table/chair flags as 8.3.7, no names over the feast |
| `2026_11_23_31_holiday_quests_only_in_season.sql` | 212 holiday quests offered only during their holiday (always-on starter rows removed), Costumed Orphan Matron on Hallow's End |
| `2026_11_24_30_dark_portal_to_outland.sql` | Blasted Lands: the Dark Portal (trigger 4354) teleports players above level 57 to Hellfire Peninsula, as in 8.3.7 |
| `2026_11_24_31_dark_portal_walk_in.sql` | Dark Portal, both sides: invisible bunnies in the opening teleport players who walk in (Blasted Lands side above level 57 only, phase 318); the core never spawns the `areatrigger` table's portal triggers |
| `2026_11_24_32_hellfire_peninsula_review.sql` | Hellfire Peninsula zone review against TDB 8.3.7: 126 extra mobs removed, 200 missing spawns added, wander fixed on 408 (quest givers and target dummies stand still) |
| `2026_11_24_33_northern_barrens_second_pass.sql` | Northern Barrens second pass: 159 extras removed incl. the 8 Horde Guards 51914 stacked on Thork at the Crossroads, friendly NPCs and smaller surpluses checked against 8.3.7 |
| `2026_11_24_34_runetog_wildhammer.sql` | Runetog Wildhammer (Shatter Point): SmartAI back to TDB 8.3.7, so accepting Wing Commander Gryphongar flies you to Gryphongar instead of summoning an Enraged Gryphon |
| `2026_11_24_35_zethgor_towers.sql` | Zeth'Gor: towers no longer burn from the start (52 always-on fire objects removed, TDB Tower Spell Focus back); the Crusher and Sundered Rumblers at the towers are the tower markers again; tower and building markers, bomber controllers and gryphon riders as TDB 8.3.7, so a Smoke Beacon sets a tower on fire and calls a bomber |
| `2026_11_27_30_hellfire_leftover_spawns.sql` | Hellfire Peninsula: 20 static Gryphon Brigadiers (the Zeth'Gor bombers, summoned in TDB), the Cursed Scarabs at the Zeth'Gor cauldron and 8 Darkness Released in the Honor Hold inn removed; Expedition Point miners and guard as TDB, miners with a Mining Pick |
| `2026_11_27_31_burning_steppes_review.sql` | Burning Steppes zone review against TDB 8.3.7: 271 extra mobs and 14 Firegut Ogres removed, the Blackrock army at Dreadmaul Rock shown only on Assault on Dreadmaul Rock (phase 319), 9 rares pooled, 15 missing spawns added, wander fixed on 644 |
| `2026_11_27_32_dun_modr_dead_riflemen.sql` | Wetlands: the 15 Twilight Riflemen at the Dun Modr camp lie dead and still, as TDB 8.3.7 (they stood alive among the camp NPCs) |
| `2026_11_30_30_wandering_isle_shu_and_poles.sql` | Wandering Isle: Old Man Liang no longer summons a Shu every second; frogs can't board the balance poles; Singing Pools spell_area auto-remove |
| `2026_11_30_31_sauranok_stops_fighting_guards.sql` | Orgrimmar: Sauranok the Mystic's dump spawn script removed, immune to NPCs as TDB (he fought the guards) |
| `2026_11_30_32_exodar_worker_at_portal.sql` | Exodar: the walking Worker that ran into the Portal to Darnassus removed (not in TDB 8.3.7) |
| `2026_11_30_33_french_names_to_english.sql` | 640 gameobject names, 39 cast-bar captions and 6 creature names from French/Spanish to TDB 8.3.7's English (Ragefire Scout Cages); delete the client Cache |
| `2026_11_30_34_zangarmarsh_review.sql` | Zangarmarsh zone review against TDB 8.3.7: 348 extras removed, 392 missing spawns added, 2 rares pooled, wander fixed on 196; Cenarion Refuge storm crows as TDB |
| `2026_11_30_35_wandering_isle_exit_poles.sql` | Singing Pools Exit Poles get `npc_singing_pools_exit_pole` (needs `wandering-isle-exit-poles.patch`): leaving a pole by the shore sets you on the bank |
| `2026_11_30_36_dun_modr_riflemen_unselectable.sql` | Dead Dun Modr Twilight Riflemen not selectable or attackable (flags as TDB plus not selectable, AI removed) |
| `2026_11_30_37_orgrimmar_arugi_stands.sql` | Arugi (Orgrimmar Cooking Trainer) stands still at the spot Four picked |
| `2026_11_30_38_sauranok_only_for_traitors_bait.sql` | Hostile Sauranok at the Zeppelin Tower only while on Traitor's Bait (phase 320, Orgrimmar phase 169) |
| `2026_11_30_70_hellfire_ramparts_fixes.sql` | Hellfire Ramparts: Omor's static Fiendish Hound and six Liquid Fire traps removed, one Fel Iron Chest per difficulty, Bonechewer Beastmaster summons two Warhounds |
| `2026_11_30_71_hellfire_ramparts_gargolmar_split.sql` | Hellfire Ramparts: Gargolmar and his two Watchers stand up the ramp (AzerothCore spots), the two Darkcasters stay at the bonfire |
| `2026_11_30_72_hellfire_ramparts_supplies_both_factions.sql` | Hellfire Ramparts: Hellfire Supplies (Horde and Alliance boxes) open for anyone on either Hitting Them Where It Hurts; delete the client Cache |
| `2026_11_30_73_hellfire_ramparts_chest_spawned.sql` | Hellfire Ramparts: Reinforced Fel Iron Chest spawned from the start (was a negative respawn time nothing triggered) |
| `2026_11_30_74_blood_furnace_fixes.sql` | Blood Furnace: static Seductress and Felhound removed, Shadowmoon Summoner script copies removed (double Flamestrike and pets), Broggok and Keli'dan doors added, entrance quest givers (Gunny, Caza'rez, Thrallmar Scryer) immune to players and NPCs |
| `2026_11_30_75_blood_furnace_broggok_cells.sql` | Blood Furnace: Broggok's prison cells hold at most four orcs (waves 4, 3, 4, 4; three parked in `zr_parked_bf_broggok_prisoners`) |
| `2026_11_30_76_blood_furnace_entrance_bunny.sql` | Blood Furnace: the entrance Generic Bunny loses the template's fel swirl (own addon with no aura, own script) |
| `2026_11_30_77_blood_furnace_nascent_orc_stuns.sql` | Blood Furnace: Nascent Fel Orcs lose Stomp and cast Concussion Blow on their target every 20-30 s (was a random target every 12-16 s) |
| `2026_11_30_78_blood_furnace_broggok_lever_respawn.sql` | Blood Furnace: Broggok's Cell Door Lever respawns 10 s after use (was 600 s), so the event can be restarted after a wipe |
| `2026_11_30_79_blood_furnace_nascent_orc_no_stuns.sql` | Blood Furnace: Nascent Fel Orcs have no stuns at all, only Pandaria's Frenzy (after `_77`) |
| `2026_11_30_80_blood_furnace_heart_of_rage_trigger.sql` | Blood Furnace: Heart of Rage (29539 Alliance, 29536 Horde) completes at area trigger 4200; `areatrigger_involvedrelation` key becomes (id, quest) so one trigger can carry both |
| `2026_12_01_00_slave_pens_fixes.sql` | Slave Pens: Heart of the Matter items on Rokmar and Quagmirran, mining/herb node pools, Skar'this the Summoner on Midsummer only, duplicate trash spell rows removed |
| `2026_12_01_01_slave_pens_skarthis_cell.sql` | Slave Pens: Skar'this the Heretic back inside his cell (Pandaria's spot) |
| `2026_12_01_02_slave_pens_naturalist_bite_boon.sql` | Slave Pens: letting Naturalist Bite out opens his cage, grants Mark of Bite and he leaves |
| `2026_12_01_03_black_morass_access.sql` | Caverns of Time: Black Morass entry no longer requires quest 10285, which is not in the 8.3.7 data |
| `2026_12_04_00_cot_specimens_stand_still.sql` | Caverns of Time: all 71 time-stopped Specimens (Black Morass, Old Hillsbrad and Culling of Stratholme entrances) stand still instead of sliding |
| `2026_12_04_01_cot_time_watchers_fly.sql` | Caverns of Time: Time Watcher dragons use the fly animation instead of standing in mid-air |
| `2026_12_04_02_cot_npcs_stand_still.sql` | Caverns of Time: Zaladormu, Nozari, Custodian and Wardens of Time stand still instead of wandering |
| `2026_12_05_00_underbog_fixes.sql` | The Underbog: static Hungarfen mushrooms and the extra Windcaller Claw parked (`zr_parked_ub_creatures`); Musel'ek, Murkblood Oracle and Spearman scripts replaced by Pandaria's (no doubled casts); entrance bunnies lose the fel aura; cross-map AzerothCore formations removed |
| `2026_12_05_01_underbog_earthbinder_rayge.sql` | The Underbog: Earthbinder Rayge friendly (faction 1660) with gossip; talking to him gives the Rescuing the Expedition credit instead of walking past |
| `2026_12_05_02_underbog_fen_ray_corpses.sql` | The Underbog: the nine dead Fen Rays around The Black Stalker can't be targeted or attacked (unit_flags 33555264, as AzerothCore) |
| `2026_12_06_00_mana_tombs_fixes.sql` | Mana-Tombs: static Ethereal Beacons and Apprentices by Shaffar parked (`zr_parked_mt_creatures`, he summons his own); Intriguing Specimens items on Pandemonius and Tavarok; mining node pools 2319/2320 filled; transporter control panel beside the transporter; four script slips (doubled Slow, timed Shield Bash, doubled enrage line, wrong curse spell) |
| `2026_12_06_01_spider_critter_reputation.sql` | Spider critters (14881) no longer give 15 Ashtongue Deathsworn reputation when killed (not in Pandaria) |
| `2026_12_06_02_critters_use_critter_ai.sql` | Critters: AIName cleared on 1,548 unscripted critter templates so they get CritterAI (flee when hit, drop combat) instead of an empty SmartAI; the two scripted Spider spawns move to a copy template 9101000 |
| `2026_12_08_00_auchenai_crypts_fixes.sql` | Auchenai Crypts: 30 static Soulpriest summons and Maladaar's static Avatar, Stolen Soul and D'ore parked (`zr_parked_acr_creatures`); Soulpriest, Phasing Sorcerer and Phasing Stalker scripts from Pandaria, Soulpriests call one random add (lists 1849300-1849304); two more Raging Skeletons for Raging Spirits |
| `2026_12_08_01_old_hillsbrad_fixes.sql` | Escape from Durnholde: 47 static event summons parked (`zr_parked_ohb_creatures`: Drake, Skarloc and mount, Epoch Hunter, ambush copies, Infinite dragons, Image of Erozion, quest dummies, Guerrero); Durnholde Rifleman, Lordaeron Sentry, Tarren Mill Lookout and Don Carlos scripts from Pandaria; quest givers for 29598/29599/10282 as TDB 8.3.7 |
| `2026_12_08_02_old_hillsbrad_quest_prereq.sql` | Escape from Durnholde: Old Hillsbrad (10282) no longer requires The Caverns of Time (10277), as TDB 8.3.7, so Erozion offers the in-dungeon chain |
| `2026_12_08_03_stray_burning_corpse_scripts.sql` | World-wide: 72 stray guid scripts "Feign Death/Flames for Fledgling Brave" removed (36 unrelated spawns lay dead and burning, 6 in Old Hillsbrad); 6 Old Hillsbrad "OOC attack nearby enemies" guid scripts removed (backup `zr_backup_stray_guid_smart_scripts`) |
| `2026_12_08_04_old_hillsbrad_watchman_flags.sql` | Escape from Durnholde: Lordaeron Watchman unit_flags 32832 as TDB 8.3.7 (dropped the stuck FLEEING flag) |
| `2026_12_10_00_old_hillsbrad_event.sql` | Escape from Durnholde: AzerothCore's escort paths for Thrall and Taretha, the missing Thrall/Taretha/Armorer/Lookout/Erozion lines, Epoch Hunter's lines regrouped (intro 0-2 in order), Pandaria scripts for the doubled Infinite Defiler and Durnholde Mage. Goes with `old-hillsbrad-event.patch` |
| `2026_12_10_01_old_hillsbrad_armorer.sql` | Escape from Durnholde: the Durnholde Armorer moved to AzerothCore's spot next to where Thrall knocks him out |
| `2026_12_10_02_old_hillsbrad_no_skinning.sql` | Escape from Durnholde: Tarren Mill Guardsman, Protector and Lookout no longer skinnable (Four's call; TDB and AzerothCore have no skinning on them) |
| `2026_12_10_03_sethekk_halls_fixes.sql` | Sethekk Halls first pass: Avian Ripper flocks thinned to five, static Brood of Anzu parked, Ikiss's shortcut gate added, Pandaria trash scripts, mining pools, Eyes of Desire item quest-only, Lakka's gossip needs her quest |
| `2026_12_14_00_shadow_labyrinth_fixes.sql` | Shadow Labyrinth first pass: static Blackheart images and Vorpil's portals/travelers parked, familiar pile trimmed, TDB trash scripts, mining pool (and Mana-Tombs' missing pool templates), extra quest givers removed |
| `2026_12_14_01_shattered_halls_fixes.sql` | Shattered Halls first pass: static Executioner and Reaver Guard parked, Porung heroic only, TDB trash scripts, O'mrogg's Warcloth and heroic quest drops, Alliance portal scout added, quest givers as TDB |
| `2026_12_14_02_shattered_halls_corpses.sql` | Shattered Halls: the five feign-death set-dressing corpses (Zealots, Gladiators, a Warhound) not selectable and immune |
| `2026_12_14_03_shattered_halls_savage_enrage.sql` | Shattered Halls: Shattered Hand Savage enrages once per fight (TDB's script repeated it every 60 ms) |
| `2026_12_16_01_mechanar_fixes.sql` | The Mechanar first pass: static Raging Flames and Nether Wraiths parked, locked duplicate Cache of the Legion parked, TDB trash scripts, Lost Treasure and Pathaleon's Projector 100% while on the quest. Goes with `mechanar-pathaleon.patch` |
| `2026_12_16_08_mechanar_align.sql` | The Mechanar: spawns aligned where TDB and AzerothCore agree (three extra Tinkerers parked, the two walkway packs before Sepethrea are Centurions and Astromages) |
| `2026_12_16_00_botanica_fixes.sql` | The Botanica first pass: static Laj and Sarannis summons parked, borrowed feign-death/passive spawn scripts removed, TDB trash scripts, Laj's sample and Warp Splinter's clipping 100% while on the quest |
| `2026_12_16_07_botanica_protector_faction.sql` | The Botanica: Bloodwarder Protectors hostile again (faction 16 as TDB, the dump had neutral 190) |
| `2026_12_16_02_steamvault_fixes.sql` | The Steamvault first pass: TDB trash scripts (casters keep casting after the pull), Warlord's Treatise 100% while on the quest, Watcher Jhang no longer offers the Storming the Steamvault breadcrumb |
| `2026_12_16_03_tbc_caster_mana_phase.sql` | Blood Furnace, Sethekk Halls, Auchenai Crypts, Shadow Labyrinth, Caverns of Time: nine TDB caster scripts no longer drop out of their casting phase right after the pull |
| `2026_12_16_09_steamvault_align.sql` | The Steamvault: Dreghood Slaves and Coilfang Engineers as TDB and AzerothCore (15 and 12) |
| `2026_12_16_12_steamvault_entrance_bunnies.sql` | The Steamvault: seven Generic Bunnies by the entrance quest givers parked (they played other maps' visuals: floating crescents) |
| `2026_12_16_13_steamvault_main_chambers_door.sql` | The Steamvault: Main Chambers Door in front of Kalithresh, as TDB. Goes with `steamvault-main-chambers-door.patch` |
| `2026_12_16_04_magisters_terrace_fixes.sql` | Magisters' Terrace first pass: Bruisers stacked in Husks parked, static Kalecgos parked (the Scrying Orb event works), Sisters of Torment back to 6, Sunwell vision fiends use the vision copy, heroic double casts, Kael'thas's signet and Vexallus's essence 100% while on the quest, Larethor's breadcrumb offer removed |
| `2026_12_16_10_magisters_terrace_align.sql` | Magisters' Terrace: trash layout from TDB and AzerothCore (155 spawns of 15 entries), after `2026_12_16_04` |
| `2026_12_16_05_black_morass_fixes.sql` | The Black Morass first pass: second crocolisk set and static rift mobs parked, Infinite Chronomancer casts again, Infinite Vanquisher on TDB's script, heroic double casts, Aeonus's Hourglass 100% while on the quest, Sa'at's breadcrumb offer removed. Goes with `black-morass-scenario.patch` |
| `2026_12_16_06_arcatraz_fixes.sql` | The Arcatraz first pass: Warden Mellichar's prison event no longer stalls (every prisoner reports its death), Spiteful Temptress charms only a second player, corpses burst into Protean Spawns again (static spawns on them parked), heroic double casts, The Scroll of Skyriss 100% while on the quest. Goes with `arcatraz-skyriss-domination.patch` |
| `2026_12_16_11_arcatraz_align.sql` | The Arcatraz: Defenders, Warders, Soul-Eaters, Death Watchers, Soul Devourers as TDB and AzerothCore; Destroyed Sentinels parked |
| `2026_12_16_14_arcatraz_corpses_unselectable.sql` | The Arcatraz: Defender and Warder Corpses not selectable and immune (they burst into a Protean Horror when a player comes within 8 yards) |
| `2026_12_15_30_blades_edge_zone_review.sql` | Blade's Edge Mountains zone review against TDB 8.3.7: stray guid scripts, 220 extras and summon statics removed, 372 missing spawns, 42 patrol links, wander, heights, poses, rare pools |
| `2026_12_15_31_blades_edge_mining_spots.sql` | Blade's Edge: 109 mining spots with 3 stacked ores pooled to one node each (Khorium 5%) |
| `2026_12_15_32_blades_edge_templates.sql` | Blade's Edge NPC templates as TDB: friendly NPCs immune to players, unselectable triggers, idle emotes |
| `2026_12_18_30_visible_trigger_models.sql` | 24 invisible trigger spawns pinned to a visible fallback model (imps on Sylvanaar's Grove Seedlings, Blade's Edge ogre/cannon bunnies, an Arathi firecracker bunny) back to model 0, as TDB |
| `2026_12_23_31_daggertail_lizard_visible_in_combat.sql` | Blade's Edge: Daggertail Lizards drop Phasing Invisibility when they aggro (they attacked while invisible) |
| `2026_12_23_32_hemathion_second_spot_height.sql` | Blade's Edge: Hemathion's second spawn raised 1.16 yd out of the ground (he fought unseen) |
| `2026_12_24_30_legion_flak_cannon_ignores_ground.sql` | Blade's Edge: Legion Flak Cannons immune to players as TDB (they chased players on foot) |
| `2026_12_24_31_nest_dragons_land_on_ground.sql` | Blade's Edge: Obsidia, Rivendark, Furywing and Insidion summoned at TDB's landing spot by their nest (Obsidia was underground) |
| `2026_12_24_32_nest_dragons_attackable.sql` | Blade's Edge: the four nest dragons lose the dump's aura 39991 and sniffed flags (attacks showed Immune); template as TDB |
| `2026_12_26_41_grishna_falconwing_fatal_bite.sql` | Blade's Edge: Grishna Falconwing casts Bestial Wrath on her raven instead of Wild Wrath, which in 8.3.7 force-casts a 2.5k Fatal Bite on the player |
| `2026_12_15_35_netherstorm_zone_review.sql` | Netherstorm zone review against TDB 8.3.7: 672 missing spawns, 48 extras and 31 summon statics removed, beam trigger scripts, 42 patrol links, wander, heights, poses, rare pools |
| `2026_12_15_36_netherstorm_mining_spots.sql` | Netherstorm: 107 mining spots with 3 stacked ores pooled to one node each (Khorium 5%) |
| `2026_12_15_37_netherstorm_templates.sql` | Netherstorm NPC templates as TDB: friendly NPCs immune to players, unselectable consoles and markers, idle emotes, Nuramoc flag, Kaylaan friendly |
| `2026_12_27_31_netherstorm_warp_chasers_araxes.sql` | Netherstorm: Warp Chasers drop Phasing Invisibility on aggro; Agent Araxes's missing action list 2055100 from TDB (Ameer/Ya-six images summoned, statics removed) |
| `2026_12_27_32_netherstorm_nether_rays.sql` | Netherstorm: Nether Rays moved from the dump's cluster south of Area 52 to TDB/AC's 19 spots with patrol paths (That Little Extra Kick) |
| `2026_12_27_33_netherstorm_tdb_layouts.sql` | Netherstorm: Voidshriekers, Sunfury Astromancers, Daughters of Destiny moved onto TDB/AC spots (Astromancers 8 -> 4) |
| `2026_12_27_34_netherstorm_sunfury_technician_paths.sql` | Netherstorm: Sunfury Technician walk-path pairs per console fixed (Coruu technicians ran across the sky to B'naar) |
| `2026_12_27_35_stormspire_sunfury_ambassador.sql` | Netherstorm: hostile Ambassador Solannas + 2 Honor Guards and a duplicate Nexus-Prince Haramad removed from the Stormspire (TDB/AC 0) |
| `2026_12_27_36_stormspire_advisor_rahim_spot.sql` | Netherstorm: Protectorate Advisor Rahim moved off the furniture (Four's in-game spot) |
| `2026_12_28_30_ultris_unending_voidwraiths.sql` | Netherstorm: Unending Voidwraiths fly as TDB (InhabitType 4) instead of sliding/dropping between Ultris pipes; 2 wanderers on TDB paths |
| `2026_12_15_40_shadowmoon_valley_zone_review.sql` | Shadowmoon Valley zone review against TDB 8.3.7: 1004 missing spawns (Netherwing Mines, front lines, Eclipse Point), 480 extras and 24 summon statics removed, 109 patrol links, wander, heights, poses, Jerrikar pool |
| `2026_12_15_41_shadowmoon_valley_mining_spots.sql` | Shadowmoon Valley: 93 mining spots with 3 stacked ores pooled to one node each (Khorium 5%) |
| `2026_12_15_42_shadowmoon_valley_templates.sql` | Shadowmoon Valley NPC templates as TDB: friendly NPCs immune to players, unselectable triggers, Coilskar Defenders/Cobras stand up, idle emotes |
| `2026_12_27_30_smv_wrathstalkers_wyvern_riders.sql` | Shadowmoon Valley: 4 stacked Wrathstalkers on the road removed (TDB/AC 0); Kor'kron Wyvern Riders 8 -> 1 flying TDB's village loop 742190 |
| `2026_12_29_30_smv_sunken_spawns.sql` | Shadowmoon Valley: 11 standing NPCs sunk 0.4-1 yd into the floor raised (Earthmender Sophurus to Four's spot, the rest to AzerothCore's height) |
| `2026_12_29_31_smv_wildlife_credit_spawns.sql` | Shadowmoon Valley: 13 spawned "Shadowmoon Valley Wildlife" kill-credit mobs turned into Felboars (TDB has Felboars on those spots) |
| `2026_12_29_32_smv_wrong_place_right_count.sql` | Shadowmoon Valley: 213 spawns of 23 entries (Enraged Earth Spirit piles, Shocktroopers, Diemetradons, ...) moved from dump clusters onto TDB/AC spots with TDB paths; counts unchanged |
| `2026_12_29_33_smv_hidden_infernals.sql` | Shadowmoon Valley: Newly Crafted Infernals, Karabor Infernal and Mine Cars lose the dump's trigger flag (they were invisible; the infernals burned players unseen) |
| `2026_12_29_34_smv_black_temple_camp_illidari.sql` | Shadowmoon Valley: 30 static Illidari attackers piled in the Sha'tar camp below the Black Temple removed (TDB/AC 0) |
| `2026_12_30_30_smv_coilskar_cistern_naga.sql` | Shadowmoon Valley: 45 Coilskar naga added inside Coilskar Cistern from AzerothCore (TDB's sniffs never went inside), with AC wander and patrol paths |
| `2026_12_30_31_sai_move_to_self_coordinates.sql` | World-wide: 88 SmartAI move-to rows with a map position but target Self (walked NPCs off into the terrain, e.g. Grom'tor in Shadowmoon) now target Position |
| `2026_12_30_32_patrol_mounts_restored.sql` | Dragonmaw Skybreaker, Dragonmaw Transporter and 2 Shattrath Peacekeepers get the mount back that the path links dropped (TDB's addon has it) |
| `2026_12_31_31_borean_tundra_zone_review.sql` | Borean Tundra zone review against TDB 8.3.7 (AzerothCore matches TDB here): 1743 missing spawns added (caribou, rhinos, mammoths, Undying Aggressors, Taunka spirits, Fizzcrank bots, ...), 111 extras and 6 statics neither has removed, 18 stray per-spawn scripts dropped, 65 patrol paths, wander, heights, poses, 29 TDB per-spawn scripts |
| `2026_12_31_33_borean_tundra_templates.sql` | Borean Tundra NPC templates as TDB: 38 friendly NPCs immune to players, 19 unselectable bunnies and quest markers |
| `2026_12_31_34_borean_tundra_wrong_place_right_count.sql` | Borean Tundra: 362 spawns of 33 entries (Oiled Fledgelings, Bloodspore mobs, Marsh Caribou, Magmoths, ...) moved from dump clusters onto TDB/AC spots, counts unchanged |
| `2026_12_31_35_borean_tundra_directive_checks.sql` | Borean Tundra: Drill Dummies and Bess visible again (dump trigger flag), InhabitType as TDB on 14 flyers/walkers, Loot Crazed Poachers drop Stealth on aggro, 4 sunk spawns raised |
| `2026_12_31_36_borean_tundra_caravan_and_ghouls.sql` | Borean Tundra: 6 Dead Caravan Workers lying inside Dead Caravan Guards removed, 14 Festering Ghouls moved back into their area onto TDB/AC spots |
| `2026_12_04_30_zangarmarsh_beacon_skirmishers.sql` | Zangarmarsh beacons: the wave soldiers for `zangarmarsh-beacon-skirmish.patch` (Zabra'jin / Telredor copies of the Terokkar pool, 9100209-9100260, level-scaled 60-83); removes static duplicate capture banners and Field Scouts; the battle standard option works for both factions |
| `2026_12_04_31_spawning_glen_stalemate.sql` | Spawning Glen: sporelings vs starving giants and bog lords made a stalemate (flags_extra 0x400) so the Natural Enemies mobs live; dump-only aura 35360 removed; respawn times as TDB |
| `2026_12_08_30_wrekt_slave_selectable.sql` | Zangarmarsh: Wrekt Slaves can be targeted and attacked again (dump's unselectable unit_flags and unit_flags3 back to TDB 8.3.7); their idle mining emote as TDB |
| `2026_12_08_31_unselectable_mobs.sql` | World-wide: 31 mob templates (679 spawns) the dump made unselectable while TDB 8.3.7 doesn't can be targeted and attacked (only the NOT_SELECTABLE bit cleared); helpers, corpses, critters, friendly and scripted NPCs left alone |
| `2026_12_08_32_terokkar_forest_review.sql` | Terokkar Forest zone review against TDB 8.3.7: 188 extra mobs removed, 363 missing spawns added, Doomsayer Jurim's 4 spawn points pooled, wander set to TDB on 549 |
| `2026_12_11_30_terokkar_stacked_pairs.sql` | Terokkar Forest: the Wrekt Warrior standing inside a Wrekt Seer removed; an Ethereal Nethermancer inside an Ethereal Plunderer (Tomb of Lights) moved 2.5 yards |
| `2026_12_11_31_broken_corpse_gossip.sql` | Terokkar Forest: the Broken Corpse shows its own text (TDB gossip menu 7703) instead of the generic "Greetings" |
| `2026_12_11_32_text_only_gossip_menus.sql` | World-wide: 73 NPC templates (107 spawns) that greeted with the generic "Greetings" show their own TDB 8.3.7 text again (text-only gossip menus; gossip/quest NPCs only) |
| `2026_12_11_33_creature_types_from_tdb.sql` | World-wide: 877 NPC templates the dump left as "Not specified" (type 10) get their TDB 8.3.7 creature type back (and pet family for 63 beasts), so type-limited spells work on them |
| `2026_12_11_34_shattrath_boss_images.sql` | Shattrath Lower City: stray guid script that summoned a Dark Iron Golem on players removed; 22 of 24 stacked heroic boss images removed (TDB 8.3.7 keeps two) |
| `2026_12_11_35_stand_states_from_tdb.sql` | World-wide: 50 NPC templates that sat, knelt or slept on nothing (Scryer Retainers in Shattrath) get TDB 8.3.7 stand states, per spawn where TDB has its own |
| `2026_12_12_30_dread_relic_coffer.sql` | Terokkar Derelict Caravan: The Dread Relic's Massive Treasure Chest moved into its pillar of light (TDB 8.3.7 spot) |
| `2026_12_12_31_skettis_kaliri_flight_paths.sql` | Skettis: Monstrous Kaliri no longer jitter in the air; TDB 8.3.7's 30 spawns, 21 on their flight paths, 9 hovering |
| `2026_12_12_32_skettis_mountain_shardlings.sql` | Skettis: 6 Mountain Shardlings removed (removed in 2.1 with the Mountain Colossus; TDB 8.3.7 has none) |
| `2026_12_12_33_skettis_windchargers.sql` | Blackwind Landing: Skyguard Windchargers back on the ground, stray guid scripts (beam, feign death, War Stomp) removed |
| `2026_12_12_34_skettis_windcharger_tools.sql` | Blackwind Landing: the three working Windchargers hold an axe or hammer instead of their weapons (own tuning) |
| `2026_12_13_30_skettis_skyguard_aces.sql` | Skettis: three static Skyguard Aces on a mountainside removed (TDB 8.3.7 has none) |
| `2026_12_13_31_skettis_second_pass.sql` | Skettis second pass: 48 missing TDB 8.3.7 spawns added, Forest-Ragers on TDB's 3 spots, 4 static quest-summon copies removed |
| `2026_12_13_32_outland_level_scaling.sql` | Outland: 162 hostile templates with a fixed level 70-72 get their zone's level scaling (own tuning; TDB 8.3.7 lacks these rows too) |
| `2026_12_13_33_skettis_warp_chasers.sql` | Skettis: the 23 Blackwind Warp Chasers the Terokkar review removed come back (Hungry Nether Rays needs 10) |
| `2026_12_13_90_northrend_level_window.sql` | Northrend starts at 68: quests' minimum level +10 (Borean Tundra and Howling Fjord 68 ... Icecrown 77), Northrend-only mobs scale from their zone's Wrath level instead of 58 (own tuning) |
| `2026_12_13_34_nagrand_zone_review.sql` | Nagrand zone review against TDB 8.3.7: stray guid scripts, extras and summon statics removed, 372 missing spawns, 35 patrol links, wander, heights, poses, rare pools, broken formations |
| `2026_12_13_35_halaa_outdoor_pvp.sql` | Halaa: both towns' static NPCs, roosts, wagons and the extra capture point removed; the outdoor PvP script spawns the controlling side's town |
| `2026_12_13_36_nagrand_mining_spots.sql` | Nagrand: 192 mining spots with 2-3 stacked ores pooled to one node each (Khorium 5-8%) |
| `2026_12_13_37_nagrand_templates.sql` | Nagrand NPC templates as TDB: friendly NPCs immune to players, Ravenous Windroc flag, unselectable triggers, Wilda Bearmane stable master, vendor menus, idle poses |
| `2026_12_13_38_halaa_skirmishers.sql` | Halaa: the wave soldiers for `halaa-skirmish.patch` (Garadar / Telaar copies of the Zangarmarsh pool, 9100261-9100312, level-scaled 64-83, warriors as Halaani Guards) |
| `2026_12_14_30_mogor_friendly.sql` | Mogor (18069) friendly until his Ring of Blood fight (faction 35 as TDB; the dump had hostile 1693) |
| `2026_12_17_30_nagrand_aged_clefthoof_still.sql` | Aged Clefthoof (17133) near Oshu'gun stand still (dead-posed corpses no longer slide; the review had given them TDB's random movement) |
| `2026_12_17_31_outland_thrash_auras.sql` | Gutripper, Greater Windroc, Fen Strider, Marticar: dump Thrash aura 3417 (extra attacks) removed, as TDB |
| `2026_12_17_33_corki_first_cage.sql` | Corki's first cage (HELP!) spawns closed with a 300 s respawn (dump had it open); goes with `nagrand-corki-cages.patch` |
| `2026_12_19_00_sethekk_brood_of_anzu.sql` | Sethekk Halls (heroic): Brood of Anzu cast Screech (AzerothCore). Goes with `sethekk-anzu-brood.patch` |
| `2026_12_22_01_auchindoun_spirit_shards.sql` | Auchindoun: every boss drops Spirit Shards (currency 1704; the old item 28558 no longer exists): normal 1 in Mana-Tombs / Auchenai Crypts and 2 in Sethekk Halls / Shadow Labyrinth, heroic double (Yor 2, Anzu 4). Goes with `loot-currency.patch` |
| `2026_12_26_30_dalaran_zone_review.sql` | Dalaran (Northrend) zone review against TDB 8.3.7 and AzerothCore: 90 statics neither has (faction adventurers and duelists that aggroed, hovering visitors, stacked boss images, orphans, toys, elemental-invasion NPCs), 6 Minigobs to 1, 26 TDB spawns, paths, wander |
| `2026_12_26_32_dalaran_templates.sql` | Dalaran NPC templates as TDB: 73 friendly NPCs immune to players, 4 unselectable bunnies, dynamic flags 0 on 19, commoner holiday gossip |
| `2026_12_26_33_dalaran_flyer_and_sholazar_portal.sql` | Dalaran: still Argent Peacekeeper over Krasus' Landing moved to its TDB spot (second copy removed); static Pentarus' Portal to Sholazar removed (Pentarus opens it during his flight) |
| `2026_12_26_34_violet_hold_guards_standing.sql` | Dalaran: Violet Hold Guards outside the instance no longer lie dead (template feign-death aura removed), two stop sitting, patrol as TDB |
| `2026_12_26_35_dalaran_inn_mobs_mage_imp.sql` | Dalaran: two hostile dump mobs removed from A Hero's Welcome, a guardian mage lifted out of the floor, Summoner Nolric's dump imp script removed |
| `2026_12_26_36_minigob_hourly.sql` | Dalaran: Minigob Manabonk respawns hourly instead of every 5 minutes (solo realm: fewer polymorphs and mails) |
| `2026_12_26_37_dalaran_visitors_fly_in.sql` | Dalaran: Dalaran Visitors fly in to Krasus' Landing, land, walk into the city and despawn on a loop (AzerothCore spawns, paths and script); last two hovering dump visitors removed |
| `2026_12_26_38_dalaran_visitor_mount.sql` | Dalaran: blood elf Dalaran Visitor 32601 rides in on AzerothCore's mount instead of lying flat in the air |
| `2026_12_26_39_dalaran_visitor_routes.sql` | Dalaran: all six Dalaran Visitors fly one of the two routes Four approved (four of them on copies shifted sideways) |
| `2026_12_26_40_dalaran_visitors_landing_pose.sql` | Dalaran: Dalaran Visitors stop swimming after landing (script controls their flight flags) and arrive at staggered times |
| `2026_12_17_32_vendor_gossip_options.sql` | 57 vendor-bag gossip options that only closed the window now open the shop (OptionType 3 / OptionNpcFlag 128), e.g. Spirit Sage Zran in Terokkar |
| `2026_11_26_32_tower_skirmish_all_classes.sql` | Tower skirmishes: every class for `tower-skirmish-all-classes.patch` (Crusader, Confessor, Runeblade, Windwalker, Grovewarden, Felblade and an elite of every class for Thrallmar, Honor Hold, Stonebreaker and Allerian; 9100137-9100208); bigger kits for the first seven classes |
| `2026_11_26_31_tower_skirmish_class_pool.sql` | Tower skirmishes: the class pool for `tower-skirmish-class-pool.patch` (Pyromancer, Tracker + pet, Earthcaller, Shadowcaller + imp, Cutthroat for Thrallmar, Honor Hold, Stonebreaker and Allerian; 9100113-9100136) |
| `2026_11_26_30_terokkar_tower_skirmishers.sql` | Terokkar Spirit Towers: the six wave soldiers for `terokkar-tower-skirmish.patch` (Stonebreaker / Allerian Skirmisher, Battlemage and elite Warbringer / Vanguard, level-scaled 62-83, honor kill, no XP); removes five dead duplicate capture banners |
| `2026_11_25_30_hellfire_tower_skirmishers.sql` | Hellfire towers: the six wave soldiers for `hellfire-tower-skirmish.patch` (Thrallmar / Honor Hold Skirmisher, Battlemage and elite Warbringer / Vanguard, level-scaled, honor kill, no XP); removes three dead duplicate capture banners |
| `2026_11_28_20_pilgrims_bounty_wild_turkey_assist.sql` | Pilgrim's Bounty: Wild Turkeys no longer pull their neighbours in (civilian, like Plump Turkey) |
| `2026_11_28_21_commoner_holiday_costumes.sql` | Holiday commoners (11 races) dress for the holiday that is on (TDB 8.3.7 SmartAI); costumes stuck on all year removed |

Hotfix fixes live in `sql/fixes/hotfixes` and run against `bfa_hotfixes` the same way (`mysql -u root -p bfa_hotfixes < file`). `2026_11_04_00_darkmoon_faire_calendar.sql` puts the Darkmoon Faire back on the in-game calendar (the client's own dates end in 2020) for the Faires of November 2026 to December 2028. `2026_11_05_00_holiday_calendar_dates.sql` does the same for Lunar Festival, Love is in the Air, Noblegarden, Children's Week, Harvest Festival and Pilgrim's Bounty (2026 to 2030). `2026_11_23_20_fishing_calendar.sql` shows the Stranglethorn Fishing Extravaganza (Sundays) and the Kalu'ak Fishing Derby (Saturdays) on the calendar, weekly to May 2027 (the client's own rows are hidden or dated 2005). `2026_11_06_00_darkmoon_balloon_cart_seat.sql` moves Carl Goodup's Balloon Cart one foot further in front of him (VehicleSeat 10236). `2026_11_08_00_gathering_tier_locks.sql` adds the per-expansion herb and ore locks (section 3, with its world fix of the same name, and `2026_11_09_00_profession_tier_trainers.sql` plus `2026_11_09_01_profession_trainer_options.sql` let trainers teach the expansion skills, `2026_11_09_02_profession_tier_levels.sql` gates them by expansion level, `2026_11_15_80_profession_trainer_recipes.sql` gives every crafting trainer its recipes).

## 11. Status

| Step | State |
|---|---|
| 1-4: toolchain, MySQL 8.4, patch, compile, install (servers with and without `TOOLS`) | verified with GCC 14.2, Boost 1.83, CMake 3.31.6, MySQL 8.4.11 |
| 5: database import | verified with the dumps in `dumps/` (about 2 minutes) |
| 7: configuration, `sql/updates` applied by `worldserver` | verified: all 261 files apply without an error, then `worldserver` stops at the missing client data |
| `bnetserver` | verified: starts, lists the realm, serves login REST on 8081 |
| 6: client data | verified: the prebuilt extractors ran on Fedora against a WoWCircle 8.3.7 repack (after `make_build_info.sh`), and the result was copied to the VM |
| 7-8: full start, realm address, account creation | verified on a Debian 13 VM: `worldserver` reaches `World initialized`, `bnetaccount create` works |
| 9: login, character select, entering the world | verified 2026-10-09 with the repack's own `WoW Circle.exe` from another machine on the LAN, no launcher |
