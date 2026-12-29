# doom.headreg server guide

[简体中文](USAGE.md) · **English**

[Installation](../README.en.md#install-on-a-server) · [Access](#who-can-see-player-records) · [Lookups](#look-up-players-and-browse-the-list) · [Registration failures](#if-registration-fails) · [Time zones](#change-the-time-zone) · [Removal](#clear-a-record-or-remove-the-pack)

Enter commands that start with `/` in game chat. Players can use `/trigger` directly. Admin commands require the appropriate permissions. Replace Alex and ID 8 with the player and ID you want to check.

## Upgrade to v1.1.3

Existing v1.1.2 sessions carry over. The eleventh follows the tenth. Once there are 20 entries, each new session replaces the oldest. Entries discarded before the upgrade cannot be recovered. Profile still shows the three most recent sessions.

Ask players who were online during the upgrade to rejoin. Their first successful registration sets `hr.skin`. The [operator filter](#finding-players-without-skin-data) leaves self-service permissions unchanged.

> **Back up the entire world before switching from legacy (1.19.4–1.20.1) to a main build (1.20.2 or later).** Keep just one copy of the pack in the world. If a previous upgrade mixed up player IDs, restore the backup made before that upgrade.

On the first start, the pack checks the saved names and IDs, rebuilds both indexes and keeps the current lookup permissions. It reserves IDs even for cleared records. Registration and lookups resume when the check finishes. Players can be offline during this step.

Use `/data get storage headreg:meta` to check progress. `legacy_done:1b` means the migration finished. If you see `legacy_error:1b`, stop the server and restore the pre-upgrade backup. Do not edit the flags or reset the counter. On the first login under the main build, the pack starts a new session and keeps the saved history. It cannot reconstruct an unfinished legacy session. If the old build had no playtime objective, total playtime starts with the upgrade.

Stop the server, back up the entire world and move the old folder or ZIP out of `datapacks`. The `level-name` setting in `server.properties` identifies the world. Keep only one copy even when switching download platforms.

- **GitHub** users should extract the `doom.headreg` folder. Check for `datapacks/doom.headreg/pack.mcmeta`.
- **Modrinth** users can install the ZIP directly. For 1.21.6, the path is `datapacks/headreg-1.1.3-1.21-26.2.zip`. Opening the ZIP should show `pack.mcmeta` and `data/` at the top level.

Start the server and run `/datapack list enabled`. If the pack appears only in `/datapack list available`, enable it using the name shown there. For the GitHub folder, run `/datapack enable "file/doom.headreg"`. For Modrinth, use your ZIP filename, for example `/datapack enable "file/headreg-1.1.3-1.21-26.2.zip"`. If neither list shows it, check the paths above.

Within the same build family, upgrading preserves IDs, records and access settings. You don’t need to clear profiles or register everyone again. If you’re moving from v1.0.6 to a main build, the pack starts keeping last-seen ticks as it closes out sessions. On legacy builds, the next successful registration establishes a playtime baseline if one is missing. Lost playtime cannot be recovered. If you use the optional resource pack, update it to the same version.

## Who can see player records?

Players can only see their own records by default, including on upgraded worlds with no previous access setting. Run `/data get storage headreg:config access` to check the current value. Choose one command below. The setting survives restarts.

| Player access | Admin command |
| --- | --- |
| Each player can see their own record | `/data modify storage headreg:config access set value "self"` |
| Anyone can look up other players | `/data modify storage headreg:config access set value "public"` |
| Disable player lookups | `/data modify storage headreg:config access set value "admin"` |

With `public`, everyone can browse the list and look up a record by ID. This reveals registration counts, the length of the previous session and any available history. Versions 1.20.2 and later also show UUIDs. Choose `self` for private records. The pack treats unrecognized values as `self`.

The access setting also applies to buttons in older messages. With `admin`, self-service buttons are hidden and triggers are blocked. Registration and admin functions remain available.

## Look up players and browse the list

Click **Profile** for your current, previous and total playtime and your last three dated sessions. **Sessions** opens up to 20 entries, oldest first. You can also run `/trigger headreg.ui set 1` or `/trigger headreg.ui set 2`. These actions always refer to you.

The five-line welcome message shows whether the player profile contains skin textures. The account check does not verify a login or license. A missing date means no usable clock reading was available. On main builds, the first profile timestamp can predate your first visit. You can copy your UUID from your profile.

For diagnostics, run `/function headreg:api/query` and click **Diagnostics**, or run `/function headreg:api/diagnose`. This inspects your own stored fields and runs the record audit. **Register again** increments the registration count. To see the diagnostics shortcut when joining, use `/tag @s add headreg.admin_ui`. Remove it with `/tag @s remove headreg.admin_ui`. The tag controls visibility only. All admin buttons require permission to run the corresponding function. Use `/function headreg:api/history` for your own session history.

Run `/trigger headreg.qlist set 1`. In private mode you’ll see your ID. In public mode you’ll see the list. IDs start at 1. To look up ID 8, run `/trigger headreg.query set 8`. A permission error tells you nothing about whether that record exists.

**On 1.20.2 and later**, change the final `1` in `/trigger headreg.qlist set 1` to `2` for the next public page. A heading of `1 / 3` means page one of three. Each page checks up to 20 IDs. The pack skips cleared records and leaves the next page intact, so a page may show fewer than 20 players or just a heading. If you enter a positive page number past the last page, you’ll see the valid range.

| Admin task | Command on 1.20.2 and later |
| --- | --- |
| Show the first or second page | `/function headreg:api/list` or `/function headreg:api/list_page {page:2}` |
| Look up your own record | `/function headreg:api/query` |
| Look up ID 8 | `/function headreg:api/query_id {id:8}` |
| Look up Alex | `/function headreg:api/query_name {name:"Alex"}` |
| Check your own record for inconsistencies | `/function headreg:api/audit` |

The player running the command receives the result. To send the record for ID 8 to Alex from the server console, use the command below. Make sure the recipient is online and authorized to see it.

```text
execute as Alex run function headreg:api/query_id {id:8}
```

**On 1.19.4, 1.20 and 1.20.1**, the entire list appears at once. Admins need two commands to look up a record by ID. Run them back to back in chat. Another lookup can overwrite the shared ID between commands.

```mcfunction
/scoreboard players set #qid headreg.calc 8
/function headreg:api/query_id
```

These three versions don’t support name lookups, pagination or time zone changes. Players can still use both `/trigger` commands.

## If registration fails

If the pack can’t read a player head, it retries every 20 game ticks while the player is online, up to five more times. Each player has a separate retry count. To check Alex’s count, run the following command.

```mcfunction
/scoreboard players get Alex hr.tries
```

The counter resets to zero on success. A value of 6 means the initial attempt and all five retries failed. Check that the Overworld chunk the pack uses is still loaded and the item display tagged `headreg.display` still exists. Both commands are read-only.

```mcfunction
/execute in minecraft:overworld run forceload query 1184704 1184704
/execute in minecraft:overworld if entity @e[type=minecraft:item_display,tag=headreg.display,limit=1]
```

After fixing the problem, ask Alex to reconnect or run `/execute as Alex run function headreg:api/register` while Alex is online. For a lookup, use `query`. Every successful `register` call increases the registration count, even if the player stayed online. Registering again while online preserves the start of the current session.

## Session times and disconnects

**Duration** comes from the change in `play_time` between joins on both main and legacy builds. The pack stores `prev_play` in ticks and counts 20 ticks as one second. Time offline is excluded. Registration retries use the first reading, so the wait doesn’t count toward the previous session.

If the previous starting score is missing or the playtime score has fallen below it, the pack skips that session’s duration and keeps the existing history. A successful registration sets a new starting score from this join. Sessions shorter than a second keep their exact tick count without adding a zero-second entry to the history. The audit requires a nonnegative `prev_play` for every settled session, regardless of the leave score.

**Dates** depend on a valid timestamp from the player’s skin profile. A cached profile may predate the login. The server advances the clock using game ticks, so it stops while the server is down. A newer valid timestamp can move it forward again. Without a usable timestamp, the pack can still record durations but can’t create dated history.

The pack keeps two separate histories.

- `history` stores up to 20 sessions with start and end times. This is what players see in a lookup.
- On 1.20.2 and later, `last_exit_tick` and `older_exit_ticks` together hold the last observed tick of up to ten previous sessions. The pack can compare them even without calendar dates.

Suppose Alex and Sam disconnect together. Alex returns first, then disconnects a few more times. When Sam returns, the pack can still match Alex’s original disconnect as long as it’s in Alex’s history. Once Alex completes an eleventh session, the oldest entry drops out and the match may disappear.

On 1.20.2 and later, the pack compares the last tick it observed for each player. A difference of up to two ticks counts as a match. `exit_seen` counts other named records examined and `exit_peers` counts the entries that matched. Duplicate IDs can affect both counts. Neither tells you how many players were online.

| `exit_kind` on main builds | What the records show |
| --- | --- |
| `global` | At least one other player’s last-seen record matched within two ticks. |
| `personal` | Other records were available, but none matched. |
| `solo` | There were no other records to compare. |

A match cannot prove that two players disconnected together. Restoring an earlier save can give them the same last-seen time. Legacy builds check only the two most recently settled records, skip the player’s own entries and allow a difference of up to two seconds. Rejoin order can affect the result. Legacy builds always set `exit_peers` to 0 and omit `exit_seen`. [Legacy example](../legacy/README.en.md#why-two-players-who-left-together-can-see-different-results)

**Leave counts and session duration measure different things.** On 1.20.2 and later, the pack compares the `leave_game` score between joins. Disconnecting voluntarily, getting kicked and a client crash can all increase the score. A normal server shutdown can leave it unchanged for players who were still online.

| `prev_leave` | `prev_clean` | What the pack observed |
| --- | --- | --- |
| Positive | `1b` | The score increased. This tells you neither why the player left nor whether all playtime was saved. |
| `0` | `0b` | No increase was visible. You can still see the saved playtime. |
| Absent | Absent | No comparison was possible. Examples include a first registration, a missing baseline, a decreasing counter and legacy builds. |

Legacy builds don’t track departures. An old `prev_clean=1b` without `prev_leave` means the result is unknown. The next successful registration clears that flag.

When a player leaves, the server may save the player’s statistics file before saving the world scoreboard. If the server stops unexpectedly between saves, the scoreboard may lose a departure and some playtime. The pack can only use the saved scores.

**Skin textures.** A `premium` value of 1 means the pack found the `textures` field. A value of 0 means it didn’t read that field. The pack doesn’t verify signatures. Never use this flag to establish account ownership or grant permissions.

## Finding players without skin data

Run this as an operator in chat to list online players who had no skin data at registration. Only you see the result.

```mcfunction
/tellraw @s {"selector":"@a[scores={hr.skin=0}]"}
```

After a successful registration, the pack sets `hr.skin` according to whether the head contains a `textures` entry.

| Score | Meaning |
| --- | --- |
| `1` | Texture entry found |
| `0` | Registration succeeded without a texture entry |
| No score | Registration has not completed, a retry is pending, or the record was cleared |

Each attempt clears the old score first. If there is no score, check registration. Use `/function headreg:api/diagnose` to compare your score with the stored `premium` field. Offline mode, proxy forwarding issues and profile fetch failures can all leave textures missing. Authenticate accounts at the server or proxy. Avoid automatic bans based on this score.

## Change the time zone

On 1.20.2 and later, the default is UTC. The first command shows the current time zone. The second switches everyone to Beijing time.

```mcfunction
/function headreg:api/tz
/function headreg:api/tz_set {tz:"shanghai"}
```

For example, 06:59:38 UTC appears as 14:59:38 in `shanghai`. Timestamps, playtime and disconnect categories stay the same. Run `/function headreg:api/tz_set {tz:"utc"}` to switch back. Versions 1.19.4 through 1.20.1 always use UTC.

The available presets are `utc`, `shanghai`, `tokyo`, `kolkata`, `nepal`, `london`, `paris`, `new_york`, `los_angeles` and `sydney`. The last five follow their local daylight saving rules. The pack updates existing records one per tick, so large lists can take a while.

## Clear a record or remove the pack

Back up the world first. `/function headreg:api/clear` clears only your own record and keeps your ID. Registering again starts a fresh record. The same ID can reappear in a different position on the list.

Clearing a record reserves its ID and hides it from the list. The pack uses the saved high-water mark in `headreg:meta issued` and existing legacy slots to correct a low ID counter. A failed first registration keeps its ID for the retry. Back up and restore the scoreboard and command storage together. If two histories have already been mixed, restore an earlier backup.

Players who still hold their ID can register again after a name change with the same UUID or a UUID change with the same name. If both change, registration stops. Older records without a UUID require a name match. Legacy builds now save the entity UUID on successful registration. Clearing a record and self-service lookups require a UUID match. The audit also checks the counter and detects duplicate IDs among online players.

To disable the pack, stop the server, move the GitHub `doom.headreg` folder or the Modrinth ZIP out of the world's `datapacks` folder and restart. You can disable the client resource pack separately. Records, scoreboards, display entities and forced chunks may remain in the world. Before cleaning them up, check whether you’ll need them again and whether other packs use the same chunk.

## Testing and builds

### v1.1.3 regression results

**Functional checks on rc.1** covered one server per data pack build across 25 supported game versions. All **786/786** regression assertions passed, including assertions about the **386/386** built-in checks. The counts overlap. The last two columns compare the change in the player's playtime score with `prev_play` on rejoin for the same session.

| Java Edition server | Assertions | Built-in checks | Measured playtime (ticks) | Recorded on rejoin (ticks) |
| --- | ---: | ---: | ---: | ---: |
| 1.19.4 | 104/104 | 13/13 | 81 | 81 |
| 1.20.1 | 104/104 | 13/13 | 81 | 81 |
| 1.20.2 | 120/120 | 72/72 | 82 | 82 |
| 1.20.4 | 120/120 | 72/72 | 83 | 83 |
| 1.20.5 | 120/120 | 72/72 | 87 | 87 |
| 1.21.6 | 120/120 | 72/72 | 87 | 87 |
| 26.3 | 98/98 | 72/72 | 89 | 89 |

We started with ten sample sessions. After appending session 21, sessions 2 through 21 remained. We also simulated an upgrade with no `hr.skin` objective, then checked reloads, texture filters, retries and cleared records. On each of the five main builds we switched from UTC to Shanghai and back, checking all 20 pairs of dates, durations and the exit classification.

The 1.20.5 server used a protocol-compatible 1.20.6 client. On 26.3, a simulated Carpet player exercised server-side scores and storage. The other six versions also covered chat messages and click commands.

**Interface checks on 1.21.6 (rc.2 through rc.4)** covered both the extracted GitHub folder and the Modrinth ZIP in each round. We checked loading, reloads, icons and localized profiles. On rc.4, all **1,376/1,376** translations matched across two clients, four languages and 172 keys per language. A player without operator permissions opened Profile and Sessions in each language. The empty history message fit on one line with the default font, chat width and scale both set to 100%.

The stable build keeps the commands and translations from rc.4. We compared the files in both distributions after packaging. The seven-server run was not repeated for the final build.

### v1.1.2 regression results

The build manifest lists 25 target versions. We tested seven of them on isolated servers, one for each data pack ZIP. Each legacy build passed 13 built-in checks and each main build passed 72, for a total of **386/386**.

Both tick counts in each row refer to the same session. After the player left, we subtracted the starting playtime score from the saved score. On the next login, we compared that difference with the recorded `prev_play`. The two values matched on all seven servers.

| Java Edition server | Built-in checks | Measured playtime (ticks) | Recorded on rejoin (ticks) |
| --- | ---: | ---: | ---: |
| 1.19.4 | 13/13 | 82 | 82 |
| 1.20.1 | 13/13 | 82 | 82 |
| 1.20.2 | 72/72 | 82 | 82 |
| 1.20.4 | 72/72 | 82 | 82 |
| 1.20.5 | 72/72 | 89 | 89 |
| 1.21.6 | 72/72 | 90 | 90 |
| 26.3 | 72/72 | 90 | 90 |

All seven servers loaded and reloaded the pack. We checked first registration, registering again without resetting the session timer, lookup permissions, and clearing a record while keeping its ID for the next registration.

For a session spanning 10 seconds, the audit accepted durations of 9 and 11 seconds and flagged 8 and 12 seconds. It also flagged a missing `prev_play` and an invalid disconnect category.

On the first six versions, local test clients received five messages on both first login and rejoin. We used the commands attached to the messages to open Profile and Sessions. On 26.3 we used a simulated player from the Carpet mod to check server behavior. We did not count chat messages there. We checked translation keys and placeholders in all four languages. The checks did not cover the on-screen layout in each language.

A separate upgrade test used a copy of a 1.20.1 world on 1.21.6. We verified that the upgrade preserved player IDs, records and lookup permissions and rebuilt the player list and name index.

### Earlier versions

For v1.1.0, the main builds passed 72 self-checks each on isolated Java Edition servers running 1.20.2, 1.20.4, 1.20.5, 1.21.6 and 26.3. Tests on 1.20.4 and 1.20.5 covered the old player head NBT and item components respectively. They used offline test accounts and separate samples for texture timestamps.

v1.1.1 changed only the messages. All five versions above passed 72 checks each. Both legacy builds passed 13 checks each on a 1.20.2 test server. This release was not retested on native 1.19.4, 1.20 or 1.20.1 servers. The build manifest lists 25 target versions, only some of which were tested on their own servers.

### Running the checks and building the ZIPs

Run `/function headreg:test/run` in a test world. Wait until `/scoreboard players get #done headreg.test` returns 1, then read `#calls`, `#pass` and `#fail`. Expect 72 checks on main builds and 13 on legacy builds. On a live server, `/function headreg:api/audit` checks your own record without changing it.

Run these commands from the repository root. GitHub ZIPs and `manifest.json` are in `dist/`. Direct-install Modrinth files and their version list are in `dist/modrinth/`. Check your download against `SHA256SUMS.txt` in the corresponding directory.

```sh
node .github/tools/build_variants.mjs
node .github/tools/check_leak.mjs
node .github/tools/check_pack.mjs
node .github/tools/check_dist.mjs
node .github/tools/build_modrinth.mjs
node .github/tools/build_modrinth.mjs --check
```
