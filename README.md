# PVP Shot

面向 Minecraft Java 26.2 的校园 PVP 小游戏。包含三点/五点占领、团队死斗、自定义武器、部署结构、前线复活与战场复原。

**源码状态：当前已收录数据包和 Java agent 工程。线上后来迁移到了 Fabric，Fabric 原始工程尚未找到，`fabric/` 暂为接入说明，不能用本仓库宣称重建当前线上 Fabric 模组。**

开火或爆炸时掉帧，可先查看[玩家画面设置与对照方法](docs/combat-fps.md)。服主可用[特效减量工具](docs/combat-particles.md)离线处理受支持的模组版本。

| 目录 | 内容 | 状态 |
|---|---|---|
| [`legacy/`](legacy/README.md) | 数据包、Java agent、生成器和官方引擎测试 | 已整理，保留原项目相对路径 |
| [`fabric/`](fabric/README.md) | Fabric 模组源码接入位置 | 待补原始 Gradle 工程 |
| [`docs/`](docs/architecture.md) | 架构、开发、测试、发布和来源说明 | 面向接手开发者 |
| [`scripts/`](scripts/dev.py) | 检查、打包数据包、构建 agent 的统一入口 | 只操作本地工作目录 |
| [`.github/`](.github/workflows/check.yml) | GitHub Actions、Issue 和 PR 模板 | 不包含线上部署任务 |

本仓库不包含校园世界、玩家存档、Minecraft 服务端程序、第三方模组 JAR、账号信息、线上 IP 或运维日志。NBT 结构模板是项目自建炮台/掩体资源，随数据包保留。

从这里开始：

```bash
# Python 3.10+；只检查源码，不启动游戏、不联网。
python3 scripts/dev.py check

# 将当前数据包快照打成 ZIP，产物在 build/datapacks/。
python3 scripts/dev.py datapacks
```

编译旧版 Java 模块需要 **JDK 25** 和自行准备的官方 **26.2 server.jar**：

```bash
python3 scripts/dev.py agent \
  --java-home /path/to/jdk-25 \
  --server-jar /path/to/server.jar
```

继续阅读：[架构](docs/architecture.md) · [开发流程](docs/development.md) · [验证范围](docs/testing.md) · [GitHub 发布](docs/publishing.md) · [来源与整理改动](docs/provenance.md)。

本项目自有代码按 [Apache-2.0](LICENSE) 发布。第三方组件保留原许可证；校园地图未包含在此授权范围或本仓库中。
