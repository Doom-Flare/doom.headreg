# doom.headreg server guide

[简体中文](USAGE.md) · **English**

[Installation](../README.en.md#install-on-a-server) · [Access](#who-can-see-player-records) · [Lookups](#look-up-players-and-browse-the-list) · [Registration failures](#if-registration-fails) · [Time zones](#change-the-time-zone) · [Removal](#clear-a-record-or-remove-the-pack)

Enter commands that start with `/` in game chat. Players can use `/trigger` directly. Admin commands require the appropriate permissions. Replace Alex and ID 8 with the player and ID you want to check.

## Upgrade from v1.0.6

Back up your world and stop the server. Move the old `doom.headreg` folder out of `datapacks`, then put the newly extracted folder in its place. Check `level-name` in `server.properties` if you’re unsure which world folder to use. Keep only one version installed.

Start the server and run `/datapack list enabled`. If the pack appears only in `/datapack list available`, run `/datapack enable "file/doom.headreg"`. If neither list shows it, check that `pack.mcmeta` is directly inside `datapacks/doom.headreg/`.

Players keep their IDs and records. The pack starts saving disconnect ticks as it closes out sessions after the upgrade. It can’t recover lost records. There’s no need to clear profiles or register everyone again.

## Who can see player records?

Players can only see their own records by default, including on upgraded worlds with no previous access setting. Run `/data get storage headreg:config access` to check the current value. Choose one command below. The setting survives restarts.

| Player access | Admin command |
| --- | --- |
| Each player can see their own record | `/data modify storage headreg:config access set value "self"` |
| Anyone can look up other players | `/data modify storage headreg:config access set value "public"` |
| Disable player lookups | `/data modify storage headreg:config access set value "admin"` |

With `public`, everyone can browse the list and look up a record by ID. This reveals registration counts, the length of the previous session and any available history. Versions 1.20.2 and later also show UUIDs. Choose `self` for private records. The pack treats unrecognized values as `self`.

This setting controls the two `/trigger` commands. With `admin`, automatic registration still runs and admins can still use `/function` to look up records.

## Look up players and browse the list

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

After fixing the problem, ask Alex to reconnect or run `/execute as Alex run function headreg:api/register` while Alex is online. For a lookup, use `query`. Every successful `register` call increases the registration count, even if the player stayed online.

## Session times and disconnects

**Duration** comes from the game’s playtime statistic. The pack stores `prev_play` in ticks and counts 20 ticks as one second. On 1.20.2 and later, it captures the values for the previous session as soon as the player rejoins. Time spent retrying registration won’t count toward that session.

**Dates** depend on a valid timestamp from the player’s skin profile. A cached profile may predate the login. The server advances the clock using game ticks, so it stops while the server is down. A newer valid timestamp can move it forward again. Without a usable timestamp, the pack can still record durations but can’t create dated history.

The pack keeps two separate histories.

- `history` stores up to ten sessions with start and end times. This is what players see in a lookup.
- On 1.20.2 and later, `last_exit_tick` and `older_exit_ticks` together hold the last ten disconnect ticks from completed sessions. The pack can compare these even when it has no calendar dates.

Suppose Alex and Sam disconnect together. Alex returns first, then disconnects a few more times. When Sam returns, the pack can still match Alex’s original disconnect as long as it’s in Alex’s history. Once Alex completes an eleventh session, the oldest entry drops out and the match may disappear.

On 1.20.2 and later, the pack compares the last tick it observed for each player. A difference of up to two ticks counts as a match. `exit_seen` counts other named records examined and `exit_peers` counts the entries that matched. Duplicate IDs can affect both counts. Neither tells you how many players were online.

| `exit_kind` | What the records show |
| --- | --- |
| `global` | At least one other record shows a disconnect around the same time. |
| `personal` | Other records were available, but none matched. |
| `solo` | There were no other records to compare. |

These results can’t distinguish a shutdown, a voluntary disconnect, a kick or a network problem. Legacy builds compare only the two most recently completed sessions, so reconnect order can affect the result.

**Skin textures.** A `premium` value of 1 means the pack found the `textures` field. A value of 0 means it didn’t read that field. The pack doesn’t verify signatures. Never use this flag to establish account ownership or grant permissions.

## Change the time zone

On 1.20.2 and later, the default is UTC. The first command shows the current time zone. The second switches everyone to Beijing time.

```mcfunction
/function headreg:api/tz
/function headreg:api/tz_set {tz:"shanghai"}
```

The available presets are `utc`, `shanghai`, `tokyo`, `kolkata`, `nepal`, `london`, `paris`, `new_york`, `los_angeles` and `sydney`. The last five follow their local daylight saving rules. The pack updates existing records one per tick, so large lists can take a while.

## Clear a record or remove the pack

Back up the world first. `/function headreg:api/clear` clears only your own record and keeps your ID. Registering again starts a fresh record. The same ID can reappear in a different position on the list.

To disable the pack, stop the server, move `doom.headreg` out of `datapacks` and restart. Records, scoreboards, display entities and forced chunks may remain in the world. Before cleaning them up, check whether you’ll need them again and whether other packs use the same chunk.

## Testing and builds

For v1.1.0, the main builds passed 72 self-checks each on isolated Java Edition servers running 1.20.2, 1.20.4, 1.20.5, 1.21.6 and 26.3. Tests on 1.20.4 and 1.20.5 covered the old player head NBT and item components respectively. They used offline test accounts and separate samples for texture timestamps.

v1.1.1 changed only the messages. All five versions above passed 72 checks each. Both legacy builds passed 13 checks each on a 1.20.2 test server. This release was not retested on native 1.19.4, 1.20 or 1.20.1 servers. The build manifest lists 25 target versions, only some of which were tested on their own servers.

Run `/function headreg:test/run` in a test world. Wait until `/scoreboard players get #done headreg.test` returns 1, then read `#calls`, `#pass` and `#fail`. Expect 72 checks on main builds and 13 on legacy builds. On a live server, `/function headreg:api/audit` checks your own record without changing it.

Run these commands from the repository root to build and check the packages. The first writes to `dist/`. Use `manifest.json` and `SHA256SUMS.txt` from the same release as your download to check versions and hashes.

```sh
node .github/tools/build_variants.mjs
node .github/tools/check_leak.mjs
node .github/tools/check_pack.mjs
node .github/tools/check_dist.mjs
```
