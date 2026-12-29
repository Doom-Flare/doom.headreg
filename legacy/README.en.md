# doom.headreg for 1.19.4, 1.20 and 1.20.1

[简体中文](README.md) · **English**

**v1.1.3 · Stable**

Choose one pack for your server version. Stop the server, back up the world and move any older copy out of the world's `datapacks` directory.

| Game version | GitHub · Extract the `doom.headreg` folder | Modrinth · Keep zipped |
| --- | --- | --- |
| 1.19.4 | `doom.headreg-1.19.4.zip` | `headreg-1.1.3-1.19.4.zip` |
| 1.20 and 1.20.1 | `doom.headreg-1.20-1.20.1.zip` | `headreg-1.1.3-1.20-1.20.1.zip` |

Install the folder or ZIP in `datapacks`. Start the server and run `/datapack list enabled`. If the pack is missing, check the [installation path and pack ID](../docs/USAGE.en.md#upgrade-to-v113).

> **Back up the entire world before switching from legacy (1.19.4–1.20.1) to a main build (1.20.2 or later).** Keep just one copy of the pack in the world. If a previous upgrade mixed up player IDs, restore the backup made before that upgrade.

## Look up a player

Click **Profile** for your current, previous and total playtime and your last three dated sessions. **Sessions** opens up to 20 entries, oldest first. You can also run `/trigger headreg.ui set 1` or `/trigger headreg.ui set 2`. These actions always refer to you.

By default, you can only look up your own record. Run `/trigger headreg.qlist set 1` to get your ID. If it’s 8, run `/trigger headreg.query set 8`. Admins can [change who can see player records](../docs/USAGE.en.md#who-can-see-player-records). With public access, the entire list appears at once.

Admins can run `/function headreg:api/query` for their own record or `/function headreg:api/list` for the player list. To look up ID 8, run these commands one after the other in chat. The first sets a server-wide value that another lookup can overwrite.

```mcfunction
/scoreboard players set #qid headreg.calc 8
/function headreg:api/query_id
```

These versions lack function macros, so you can’t pass `{id:8}` directly to `query_id`. IDs range from 1 to 1023. Clearing a record preserves its ID. Dates appear in UTC with one-second precision. Legacy builds don’t support name lookups, pagination or time zone changes.

## How legacy builds record playtime

When you rejoin, `prev_play` records the change in saved playtime in ticks. Time offline is excluded. Registering again while online keeps the same start time. Without a timestamp you can still see the duration, but the pack skips dated history and the comparison with other players. If an older record lacks a starting value, the next successful registration sets one for future sessions.

Legacy builds do not track `leave_game`. They leave `prev_leave` and `prev_clean` unset. An old `prev_clean=1b` on its own gives no indication of how a session ended. The next successful registration clears it.

## Why two players who left together can see different results

Suppose Alex and Sam lose their connection at the same time. Alex comes back first. Sam’s previous session is still open, so the pack can only match their disconnects when Sam returns.

Legacy builds check the two most recently settled records, skipping the player’s own entries. A match within two seconds gives `global`. Alex may see `personal` while Sam sees `global`. Restoring an earlier save can also produce a match. The pack sets `exit_peers` to 0 and omits `exit_seen`. Neither can tell you how many people left together. Versions 1.20.2 and later [compare a longer history](../docs/USAGE.en.md#session-times-and-disconnects).

## Maintenance

### Find online players with missing skin data

Run this in chat as an operator. Only you see the names of online players whose registration succeeded without a skin texture.

```mcfunction
/tellraw @s {"selector":"@a[scores={hr.skin=0}]"}
```

A score of `1` in `hr.skin` means a texture was found. A score of `0` means none was found. The list skips players without a score. The server or proxy handling login authenticates accounts.

### Compatibility

1.19.4 and 1.20.1 each passed all 13 built-in checks. Versions 1.20 and 1.20.1 share a ZIP. [See test coverage](../docs/USAGE.en.md#testing-and-builds).

`/function headreg:api/audit` checks your own record. Run `/function headreg:test/run` in a test world for all 13 self-checks. The data pack format is 12 for 1.19.4 and 15 for 1.20 and 1.20.1.

The legacy source lives in `legacy/data/`. The build scripts in `.github/tools/` package the files from that directory.
