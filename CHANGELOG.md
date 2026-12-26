# doom.headreg 更新记录

**简体中文** · [English](CHANGELOG.en.md)

## v1.1.1 · 2026-12-26

这次更新只调整提示文字。即使没有安装资源包，主线和旧版也会显示与简体中文资源包一致的提示。

- 进服和查档时显示是否读到了皮肤纹理。这个标记不能用来验证账号。
- 离线提示会区分有相近记录、没有匹配和缺少可比档案。未记录到退出事件时，不再猜测关服、掉线或回档。
- 登记失败、查询权限、时区设置和档案检查的提示改用更具体的说明。

从 v1.1.0 升级，替换数据包即可。用过多语言资源包的玩家请同步更新资源包。已有编号、档案和查询权限保持不变。

[下载 v1.1.1](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.1.1)

## v1.1.0 · 2026-12-26

**普通玩家默认只能查看自己的档案。** 从 v1.0.6 升级的世界也采用这个默认值。服主可以[开放互查或关闭自助查询](docs/USAGE.md#谁能查到哪些记录)。自动登记照常运行。

### 登记和查询

读取玩家头颅失败时，每名玩家各自重试，间隔 20 个游戏刻，最多再试五次。主线在首次尝试时记下上次会话的统计，读头成功后才写入结果。

主线名单现在可以翻页，每页最多检查 20 个编号。清档后即使重建过索引，玩家用原编号重新登记也能回到名单。已确认的编号不再重复查找。旧 UUID 与本次档案、在线玩家都吻合时，可以沿用原字符串。

### 多人重连

以前几人一起离线，晚回来的人有时会被记成单独离开。主线现在保留每份档案最近十次结算的离线刻。即使同伴先回来又走了几次，只要共同的离线刻还在，就能拿来核对。

同一刻重连且离线刻相同的玩家可以复用扫描结果。条件不符时会重新扫描。1.20.2 的构建单独处理了命令语法差异。1.19.4 至 1.20.1 仍沿用旧的离线分类和完整名单。

[实测范围和自检方法](docs/USAGE.md#测试范围与构建) · [下载 v1.1.0](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.1.0)

## 早期版本

| 版本 | 主要变化 |
| --- | --- |
| [v1.0.6](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.6) | 加快日期换算和稀疏名单查询。写入新档案时去掉临时的皮肤纹理数据。 |
| [v1.0.5](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.5) | 修正同一条历史记录触发两项异常时的重复计数，增加档案检查用例。 |
| [v1.0.4](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.4) | 修复已有十段历史时明细无法完整显示的问题。自检增加完成标记。 |
| [v1.0.3](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.3) | 支持切换时区，提供四种语言的资源包。 |
| [v1.0.2](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.2) | 增加 1.19.4、1.20 和 1.20.1 版本。 |
| [v1.0.1](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.1) | 按 Minecraft 版本提供不同的安装包。 |
| [v1.0.0](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.0) | 首次公开发布玩家登记和会话记录功能。 |

如需查阅当时的测试数据和实现细节，见[截至 v1.0.6 的完整记录](https://github.com/Doom-Flare/doom.headreg/blob/5af6393a18f6e11d3d8eead2907751ccb3953ae8/CHANGELOG.md)。
