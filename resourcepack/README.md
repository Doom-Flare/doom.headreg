# doom.headreg 多语言资源包

**简体中文** · [English](README.en.md)

如果你平时用中文玩，装好数据包就可以查档。想让聊天栏里的登记和查询提示跟着客户端语言走，再装这个资源包。它提供简体中文、美式英语、法国法语和西班牙语（西班牙）。

**v1.1.3 正式版**

从 GitHub 下载 `doom.headreg-lang.zip`，或在 Modrinth 的对应版本中选择 `headreg-1.1.3-lang.zip`。两份资源包内容相同。升级时请停用旧包，只启用一份。切换客户端语言不会改变服务器时区。

## 自己安装

把压缩包原样放进当前游戏实例的 `resourcepacks` 文件夹。在“选项 → 资源包”里启用它。进服输入 `/trigger headreg.qlist set 1`，看看编号提示是否已切换语言。个人档案、在线记录和管理员诊断的按钮也会跟随客户端语言。

资源包的 `pack.mcmeta` 就在压缩包最外层，无需解压。服务端用的[数据包](https://github.com/Doom-Flare/doom.headreg/blob/main/README.md#给服务器安装)要单独下载。GitHub 版数据包解压安装，Modrinth 版数据包直接使用 ZIP。只装资源包不会记录玩家的在线时间。

## 由服务器提供

如果服务器已经在分发其他资源包，先保留原配置。直接替换 `resource-pack` 会改变玩家加入时收到的资源包。

只分发本包时，先把资源包放在玩家能访问的地址，再把 `server.properties` 中的占位内容换成这份 ZIP 的直链。

```properties
resource-pack=<资源包 ZIP 的下载地址>
```

如果配置了 `resource-pack-sha1`，请使用这份资源包文件的 SHA-1。以下命令以 GitHub 文件名为例，若文件名不同请替换。Windows 下可在下载目录运行 `Get-FileHash .\doom.headreg-lang.zip -Algorithm SHA1`，再把结果转成小写。发布页的 `SHA256SUMS.txt` 用于核对下载文件，里面的 SHA-256 不能填到这个配置项里。

保存配置后重启服务器。若部分提示仍显示中文，先核对客户端选用的语言和资源包版本，再检查是否有其他资源包覆盖了 `assets/headreg/lang/` 中的翻译。旧客户端可能会提示资源包格式不同。

本资源包与数据包适用相同的[许可条款](https://github.com/Doom-Flare/doom.headreg/blob/main/LICENSE)。
