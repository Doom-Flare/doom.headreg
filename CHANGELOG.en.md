# doom.headreg changelog

[简体中文](CHANGELOG.md) · **English**

## v1.1.3 · 20 sessions and skin texture filters

- Sessions now keeps 20 dated entries, up from 10. Your existing entries carry over. The 21st replaces the oldest. Profile still shows the latest three, and main builds still use the last ten disconnects for comparison.
- Operators can [filter online players by `hr.skin`](docs/USAGE.en.md#finding-players-without-skin-data) and view the score in Diagnostics. A score of `1` means the pack found a skin texture at registration. A score of `0` means it found none. Failed registration or clearing a record removes the score. The server or proxy handles account authentication.
- Both packs now share a player head icon. Empty records appear in white. Messages for missing skin data and empty histories are shorter in English, French and Spanish.
- [Choose the right installation method](README.en.md#install-on-a-server). Extract the GitHub data pack or install the Modrinth data pack ZIP directly. Keep the language pack zipped. Choose `doom.headreg-lang.zip` on GitHub or `headreg-1.1.3-lang.zip` on Modrinth and disable the old resource pack.

[Seven-server results and localized interface checks on 1.21.6](docs/USAGE.en.md#testing-and-builds)

## v1.1.2 · 2026-12-28

- The five-line welcome message links to Profile and Sessions. Admins can open Diagnostics from their own profile.
- Clearing a record keeps its ID reserved. If the counter falls behind, the pack checks the saved ID counter and reserved slots to avoid reusing an ID. After an upgrade from an older main build, the counter also catches up if the original holder returns first.
- Registration stops if both the name and UUID differ from the saved record. Older records without a UUID require a name match. The audit checks the ID counter and looks for duplicate IDs among online players.
- Upgrading from a legacy build (1.19.4–1.20.1) to a main build preserves IDs, saved records and lookup permissions. The pack rebuilds the player list and name index. Back up the whole world first. If names and IDs disagree, registration and lookups pause. If records have already been mixed, restore a backup from before that happened.
- Some legacy sessions have a duration but no end time or disconnect category. Once the pack confirms this during migration, the audit accepts the missing category. Registering again while online keeps the session. The temporary marker goes away when the main build settles a new session or the record is cleared.
- Registering again while online still increases the registration count and now preserves the start of the session.
- The pack skips the previous duration if the starting score is missing or the playtime score has fallen below it. Sessions under a second retain their tick count without adding a zero-second history entry.
- Legacy builds now use playtime ticks for session length. Time offline is excluded, and the last session’s duration remains available without a timestamp.
- Admin diagnostics distinguish an increase in the leave score, no change and an unavailable comparison. Legacy builds do not track this score. The next successful registration clears the old flag on legacy records. The comparison uses last-seen times. Restoring a save can give players the same last-seen time even if they left separately.
- The audit flags a missing or invalid `prev_play` on settled records even when the leave score stayed the same. All four languages now explain that a duration mismatch is reported only when the saved duration differs from the elapsed time by more than one second.

All 386 built-in checks passed across [seven server versions](docs/USAGE.en.md#testing-and-builds).

Update the optional language resource pack too if you use it. [How to read session records](docs/USAGE.en.md#session-times-and-disconnects)

## v1.1.1 · 2026-12-26

This release updates the wording of in-game messages. Both main and legacy builds now show the same Chinese text as the Simplified Chinese resource pack, even without the pack installed.

- Registration and lookup messages show whether the pack found skin textures. This flag can’t verify an account.
- Disconnect messages distinguish a match, no match and no other records to compare. When a disconnect event is missing, the pack no longer suggests a shutdown, a lost connection or a rollback.
- Registration errors, access settings, time zones and record checks now have more specific messages.

If you’re upgrading from v1.1.0, replace the data pack. If you use the language resource pack, update it too. Player IDs, records and access settings stay the same.

[Download v1.1.1](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.1.1)

## v1.1.0 · 2026-12-26

**By default, players can only look up their own records.** This also applies to worlds upgraded from v1.0.6. Admins can [allow public lookups or disable player lookups](docs/USAGE.en.md#who-can-see-player-records). Automatic registration continues in either case.

### Registration and lookups

If a player head can’t be read, the pack retries every 20 game ticks, up to five more times per player. On 1.20.2 and later, it captures the previous session’s stats on the first attempt and saves the result once the read succeeds.

On these versions the list now checks up to 20 IDs per page. A player who clears their record and registers again can return to the list with the same ID, even after an index rebuild. The pack skips redundant checks for confirmed IDs. It can reuse a saved UUID string when it matches both the current profile and the online player.

### Reconnecting after a shared disconnect

Players who left together could get different results if one came back later. On 1.20.2 and later, each record now stores disconnect ticks for the ten most recently completed sessions. Even if one player rejoins and leaves several more times, the pack can still find the shared disconnect while it remains in that history.

Players who return on the same tick and share a disconnect tick can reuse one scan. Otherwise the pack scans again. The 1.20.2 build accounts for differences in command syntax. Builds for 1.19.4 through 1.20.1 keep their original disconnect rules and show the full list at once.

[Testing and builds](docs/USAGE.en.md#testing-and-builds) · [Download v1.1.0](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.1.0)

## Earlier releases

| Version | Highlights |
| --- | --- |
| [v1.0.6](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.6) | Faster date conversion and lookups on lists with gaps. New records no longer retain temporary skin texture data. |
| [v1.0.5](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.5) | Fixed double counting when one history entry triggered two audit findings. Added audit tests. |
| [v1.0.4](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.4) | Fixed missing details when the history reached ten sessions. Added a completion flag for self-checks. |
| [v1.0.3](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.3) | Added time zone settings and a resource pack in four languages. |
| [v1.0.2](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.2) | Added support for 1.19.4, 1.20 and 1.20.1. |
| [v1.0.1](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.1) | Introduced separate downloads for different Minecraft versions. |
| [v1.0.0](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.0) | First public release with player registration and session history. |

For historical test results and implementation details, see the [full log through v1.0.6 in Chinese](https://github.com/Doom-Flare/doom.headreg/blob/5af6393a18f6e11d3d8eead2907751ccb3953ae8/CHANGELOG.md).
