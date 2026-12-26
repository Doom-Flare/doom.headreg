# doom.headreg

[简体中文](README.md) · **English**

Who’s played on your server? How long did you play last night? doom.headreg registers players when they join a Minecraft Java Edition server. Players can look up their last ten sessions in chat.

[Download v1.1.1](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.1.1) · [Server guide](docs/USAGE.en.md) · [Changelog](CHANGELOG.en.md) · [License](LICENSE)

**Want English messages in chat?** Install the optional [language resource pack](https://github.com/Doom-Flare/doom.headreg/blob/main/resourcepack/README.en.md) on your client. It also supports French and Spanish. Without it, messages appear in Simplified Chinese.

> **Who can see your records?**
>
> Players can only look up their own records by default, including after an upgrade from v1.0.6. Server admins can allow everyone to look up other players with `/data modify storage headreg:config access set value "public"`. This shares session history and, on 1.20.2 and later, UUIDs. [Review access settings](docs/USAGE.en.md#who-can-see-player-records)

## Check your playtime

Join the server and run the first command in chat. It shows your player ID. If you get ID 8, run the second command as shown. Otherwise replace `8` with your ID.

```mcfunction
/trigger headreg.qlist set 1
/trigger headreg.query set 8
```

**Your previous session appears the next time you join.** If you play for an hour tonight and come back tomorrow, you’ll see that hour tomorrow. The pack keeps up to ten sessions with start and end times. If the server can’t read a valid timestamp, it can still track duration, but dates and history may be missing.

## Install on a server

Choose one download for your **server version**.

| Minecraft Java Edition | Download |
| --- | --- |
| 26.3 | [doom.headreg-26.3.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-26.3.zip) |
| 1.21 through 26.2 | [doom.headreg-1.21-26.2.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.21-26.2.zip) |
| 1.20.5 and 1.20.6 | [doom.headreg-1.20.5-1.20.6.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20.5-1.20.6.zip) |
| 1.20.3 and 1.20.4 | [doom.headreg-1.20.3-1.20.4.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20.3-1.20.4.zip) |
| 1.20.2 | [doom.headreg-1.20.2.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20.2.zip) |
| 1.20 and 1.20.1 | [doom.headreg-1.20-1.20.1.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20-1.20.1.zip) |
| 1.19.4 | [doom.headreg-1.19.4.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.19.4.zip) |

1. Back up the world. If you’re upgrading, move the old pack out first. Extract the ZIP and put the `doom.headreg` folder in the world’s `datapacks` folder. The default path should be `world/datapacks/doom.headreg/pack.mcmeta`.
2. As an admin, run `/reload` in chat, then check `/datapack list enabled`.
3. Have a player reconnect. Run `/function headreg:api/list` to check the player list.

## Common admin commands

On 1.20.2 and later, you can look up players by name, browse the list by page and change the time zone. For 1.19.4, 1.20 and 1.20.1, see the [legacy guide](legacy/README.en.md).

| Task | Command in chat |
| --- | --- |
| Show page 2 | `/function headreg:api/list_page {page:2}` |
| Look up ID 8 | `/function headreg:api/query_id {id:8}` |
| Look up Alex | `/function headreg:api/query_name {name:"Alex"}` |
| Switch to Beijing time | `/function headreg:api/tz_set {tz:"shanghai"}` |

The pack groups players who left at about the same time. It can’t tell whether the server shut down, a player lost their connection or someone kicked them. The `premium` flag only tells you whether the pack found skin texture data. It can’t verify an account.

[Registration failed](docs/USAGE.en.md#if-registration-fails) · [Session times and disconnects](docs/USAGE.en.md#session-times-and-disconnects) · [Testing and builds](docs/USAGE.en.md#testing-and-builds)

## Credits and license

Maintained by [Doom_Flare](https://github.com/Doom-Flare) with help from [DeepSeek](https://github.com/deepseek-ai) and [ChatGPT](https://chatgpt.com/).

You can install and play the pack, modify it for personal use and share unmodified release ZIPs. Get permission before distributing a modified version or using it commercially. See the [license in Chinese](LICENSE) for the full terms.
