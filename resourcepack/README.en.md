# doom.headreg language resource pack

[简体中文](README.md) · **English**

The data pack displays messages in Simplified Chinese by default. This optional resource pack lets registration and lookup messages follow your client language. It includes Simplified Chinese, English (US), French (France) and Spanish (Spain).

**v1.1.3 · Stable**

Download `doom.headreg-lang.zip` from GitHub or choose `headreg-1.1.3-lang.zip` on Modrinth. The two files are identical. Disable the old pack when upgrading and enable only one copy. Changing the client language leaves the server time zone unchanged.

## Install on your client

Put the ZIP in the `resourcepacks` folder for the game instance you use. Enable it under **Options → Resource Packs**. Join the server and run `/trigger headreg.qlist set 1` to check the language of the reply. The Profile and Sessions buttons use the same language pack.

Leave the ZIP intact. Its `pack.mcmeta` sits at the top level. The server still needs the [data pack](https://github.com/Doom-Flare/doom.headreg/blob/main/README.en.md#install-on-a-server). Extract the GitHub data pack or install the Modrinth data pack ZIP directly. The resource pack alone can’t track playtime.

## Offer the pack from your server

If the server already sends another resource pack, keep a copy of your settings. Replacing `resource-pack` changes what players receive when they join.

If you only offer this pack, host the ZIP at a URL your players can reach. Replace the placeholder in `server.properties` with that URL.

```properties
resource-pack=<direct URL of the resource pack ZIP>
```

If you set `resource-pack-sha1`, use the SHA-1 of this resource pack ZIP. Replace the GitHub filename below if your ZIP has a different name. On Windows, run `Get-FileHash .\doom.headreg-lang.zip -Algorithm SHA1` in PowerShell from your download folder and convert the hash to lowercase. The SHA-256 hashes in `SHA256SUMS.txt` are for verifying downloads. They won’t work in this setting.

Save the file and restart the server. If some messages still appear in Chinese, check your client language and pack version, then see if a different pack overrides the translations in `assets/headreg/lang/`. Older clients may show a resource pack format warning.

The resource pack uses the [same license as the data pack](https://github.com/Doom-Flare/doom.headreg/blob/main/LICENSE).
