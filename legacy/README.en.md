# doom.headreg for 1.19.4, 1.20 and 1.20.1

[简体中文](README.md) · **English**

Download the [1.19.4 build](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.19.4.zip) or the [build for 1.20 and 1.20.1](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20-1.20.1.zip). Extract the ZIP and put the `doom.headreg` folder in the world’s `datapacks` folder. If the pack is still disabled after a reload, run `/datapack enable "file/doom.headreg"` in chat.

## Look up a player

By default, you can only look up your own record. Run `/trigger headreg.qlist set 1` to get your ID. If it’s 8, run `/trigger headreg.query set 8`. Admins can [change who can see player records](../docs/USAGE.en.md#who-can-see-player-records). With public access, the entire list appears at once.

Admins can run `/function headreg:api/query` for their own record or `/function headreg:api/list` for the player list. To look up ID 8, run these commands one after the other in chat. The first sets a server-wide value that another lookup can overwrite.

```mcfunction
/scoreboard players set #qid headreg.calc 8
/function headreg:api/query_id
```

These versions lack function macros, so you can’t pass `{id:8}` directly to `query_id`. IDs range from 1 to 1023. Clearing a record preserves its ID. Dates appear in UTC with one-second precision. Legacy builds don’t support name lookups, pagination or time zone changes.

## Why two players who left together can see different results

Suppose Alex and Sam lose their connection at the same time. Alex comes back first. Sam’s previous session is still open, so the pack can only match their disconnects when Sam returns.

Legacy builds compare just the two most recently completed sessions. Alex may see `personal` while Sam sees `global`. The `exit_peers` field is always 0 on these builds, so it can’t tell you how many players left together. Versions 1.20.2 and later [compare a longer history](../docs/USAGE.en.md#session-times-and-disconnects).

## Maintenance

`/function headreg:api/audit` checks your own record. Run `/function headreg:test/run` in a test world for all 13 self-checks. The data pack format is 12 for 1.19.4 and 15 for 1.20 and 1.20.1.

The legacy source lives in `legacy/data/`. The build scripts in `.github/tools/` package the files from that directory.
