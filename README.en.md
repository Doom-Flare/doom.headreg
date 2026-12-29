# doom.headreg

[简体中文](README.md) · **English**

Who’s played on your server? How long did you play last night? doom.headreg registers players when they join a Minecraft Java Edition server. Players can look up their last 20 sessions in chat.

**v1.1.3 · Stable** · [Downloads and releases](https://github.com/Doom-Flare/doom.headreg/releases) · [Server guide](docs/USAGE.en.md) · [Changelog](CHANGELOG.en.md) · [License](LICENSE)

> **Back up the entire world before switching from legacy (1.19.4–1.20.1) to a main build (1.20.2 or later).** Keep just one copy of the pack in the world. If a previous upgrade mixed up player IDs, restore the backup made before that upgrade.

**Want English messages in chat?** Install the optional [language resource pack](https://github.com/Doom-Flare/doom.headreg/blob/main/resourcepack/README.en.md) on your client. It also supports French and Spanish. Without it, messages appear in Simplified Chinese.

> **Who can see your records?**
>
> Players can only look up their own records by default, including after an upgrade from v1.0.6. Server admins can allow everyone to look up other players with `/data modify storage headreg:config access set value "public"`. This shares session history and, on 1.20.2 and later, UUIDs. [Review access settings](docs/USAGE.en.md#who-can-see-player-records)

## Check your playtime

Click **Profile** for your current, previous and total playtime and your last three dated sessions. **Sessions** opens up to 20 entries, oldest first. You can also run `/trigger headreg.ui set 1` or `/trigger headreg.ui set 2`. These actions always refer to you.

Join the server and run the first command in chat. It shows your player ID. If you get ID 8, run the second command as shown. Otherwise replace `8` with your ID.

```mcfunction
/trigger headreg.qlist set 1
/trigger headreg.query set 8
```

**Your previous session appears the next time you join.** If you play for an hour tonight and come back tomorrow, you’ll see that hour tomorrow. The pack keeps up to 20 sessions with start and end times. If the server can’t read a valid timestamp, it can still track duration, but dates and history may be missing.

## Install on a server

Choose the row for your **Minecraft server version** and download one file from either column. The seven builds cover 25 game versions. We tested one server per build. [See coverage and results](docs/USAGE.en.md#testing-and-builds).

| Minecraft Java Edition | GitHub · Extract first | Modrinth · Keep zipped |
| --- | --- | --- |
| 26.3 | `doom.headreg-26.3.zip` | `headreg-1.1.3-26.3.zip` |
| 1.21 through 26.2 | `doom.headreg-1.21-26.2.zip` | `headreg-1.1.3-1.21-26.2.zip` |
| 1.20.5 and 1.20.6 | `doom.headreg-1.20.5-1.20.6.zip` | `headreg-1.1.3-1.20.5-1.20.6.zip` |
| 1.20.3 and 1.20.4 | `doom.headreg-1.20.3-1.20.4.zip` | `headreg-1.1.3-1.20.3-1.20.4.zip` |
| 1.20.2 | `doom.headreg-1.20.2.zip` | `headreg-1.1.3-1.20.2.zip` |
| 1.20 and 1.20.1 | `doom.headreg-1.20-1.20.1.zip` | `headreg-1.1.3-1.20-1.20.1.zip` |
| 1.19.4 | `doom.headreg-1.19.4.zip` | `headreg-1.1.3-1.19.4.zip` |

1. Stop the server and back up the entire world. If you’re upgrading, move the old `doom.headreg` folder or ZIP out of the world's `datapacks` directory.
2. **GitHub** users should extract the ZIP and put the `doom.headreg` folder in `datapacks`. **Modrinth** users can put the ZIP directly in `datapacks`. Keep only one copy installed.
3. Start the server and run `/datapack list enabled`. Have a player rejoin, then run `/function headreg:api/list` as an operator. [If the pack is missing](docs/USAGE.en.md#upgrade-to-v113)

For localized chat, put `doom.headreg-lang.zip` from GitHub or `headreg-1.1.3-lang.zip` from Modrinth in the client's `resourcepacks` folder. Keep it zipped and enable one copy under **Options → Resource Packs**.

## Common admin commands

On 1.20.2 and later, you can look up players by name, browse the list by page and change the time zone. For 1.19.4, 1.20 and 1.20.1, see the [legacy guide](legacy/README.en.md).

| Task | Command in chat |
| --- | --- |
| Show page 2 | `/function headreg:api/list_page {page:2}` |
| Look up ID 8 | `/function headreg:api/query_id {id:8}` |
| Look up Alex | `/function headreg:api/query_name {name:"Alex"}` |
| Switch to Beijing time | `/function headreg:api/tz_set {tz:"shanghai"}` |

The pack compares when it last saw each player online. Restoring an earlier save can give several players the same time, even if they left separately. These records can’t tell you why someone disconnected. The `premium` flag only tells you whether the pack found skin texture data. It can’t verify an account.

[Registration failed](docs/USAGE.en.md#if-registration-fails) · [Session times and disconnects](docs/USAGE.en.md#session-times-and-disconnects)

Main builds use UTC by default. Run `/function headreg:api/tz` to see the current setting. Changing to Beijing time displays dates at UTC+8 for everyone without changing playtime. Legacy builds always use UTC.

### Find online players with missing skin data

Run this in chat as an operator. Only you see the names of online players whose registration succeeded without a skin texture.

```mcfunction
/tellraw @s {"selector":"@a[scores={hr.skin=0}]"}
```

A score of `1` in `hr.skin` means a texture was found. A score of `0` means none was found. The list skips players without a score. The server or proxy handling login authenticates accounts.

## Special thanks

- 皮革剑 · [GitHub](https://github.com/LeatherSword) · [Bilibili](https://space.bilibili.com/2127740148)
- 徐木弦 · [GitHub](https://github.com/xu-mu-xian) · [Bilibili](https://space.bilibili.com/449298404)

## Credits and license

Maintained by [Doom_Flare](https://github.com/Doom-Flare) with help from [DeepSeek](https://github.com/deepseek-ai) and [ChatGPT](https://chatgpt.com/).

You can install and play the pack, modify it for personal use and share unmodified release ZIPs. Get permission before distributing a modified version or using it commercially. See the [license in Chinese](LICENSE) for the full terms.
