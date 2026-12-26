# doom.headreg language resource pack

[简体中文](README.md) · **English**

The data pack displays messages in Simplified Chinese by default. This optional resource pack lets registration and lookup messages follow your client language. It includes Simplified Chinese, English (US), French (France) and Spanish (Spain).

## Install on your client

[Download doom.headreg-resourcepack.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-resourcepack.zip). Put the ZIP in the `resourcepacks` folder for the game instance you use. Enable it under **Options → Resource Packs**. Join the server and run `/trigger headreg.qlist set 1` to check the language of the reply.

Leave the ZIP intact. Its `pack.mcmeta` sits at the top level. The server still needs the [data pack](https://github.com/Doom-Flare/doom.headreg/blob/main/README.en.md#install-on-a-server), which you download separately and extract. The resource pack alone can’t track playtime.

## Offer the pack from your server

If the server already sends another resource pack, keep a copy of your settings. Replacing `resource-pack` changes what players receive when they join.

If you only want to offer this pack, check that your players can reach the download URL, then add this line to `server.properties`.

```properties
resource-pack=https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-resourcepack.zip
```

If you set `resource-pack-sha1`, use the SHA-1 of this resource pack ZIP. On Windows, run `Get-FileHash .\doom.headreg-resourcepack.zip -Algorithm SHA1` in PowerShell from your download folder and convert the hash to lowercase. The SHA-256 hashes in `SHA256SUMS.txt` are for verifying downloads. They won’t work in this setting.

Save the file and restart the server. If some messages still appear in Chinese, check your client language and pack version, then see if a different pack overrides the translations in `assets/headreg/lang/`. Older clients may show a resource pack format warning.

The resource pack uses the [same license as the data pack](https://github.com/Doom-Flare/doom.headreg/blob/v1.1.1/LICENSE).
