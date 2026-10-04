# Fabric 部署包清单

2026-09-29 检查了现有 Linux 部署包：其中有已编译的 `pvpshot-1.0.0-m1.jar`，没有找到 Java 源文件或 Gradle 工程。本页仅记录归档中的元数据与类清单，不代表已经核对线上正在运行的文件，也不能据此恢复原始构建配置。

| 项目 | 归档内记录 |
|---|---|
| 模组 ID / 版本 | `pvpshot` / `1.0.0-m1` |
| 运行环境 | `server` |
| 入口 | `pvpshot.PvpShotMod` |
| Minecraft | `~26.2` |
| Java | `>=25` |
| Fabric Loader | `>=0.19.5` |
| Fabric API | 元数据声明 `*`，包内嵌入 `0.161.0+26.2` |
| Mixin 配置 | `pvpshot.mixins.json` |
| 旧 JAR 许可证字段 | `All-Rights-Reserved` |

该 JAR 的 SHA-256：

```text
1ec7decacff4a8db82d3c0ac0a82ecd2010682d8180878e977802ca917ce38f5
```

原归档中的许可证字段没有被改写。本仓库已按项目所有者选择采用 Apache-2.0；未来补齐自有 Fabric 源码时，应同步确认源码授权并更新其元数据，第三方组件仍保留自己的许可证。

以下只列顶层类，便于取得原始工程后定位代码；没有反编译或推断实现细节。

| 包 | 类 |
|---|---|
| `pvpshot` | `PvpShotMod`, `TickStats` |
| `pvpshot.match` | `CapturePoint`, `MatchConfig`, `MatchEngine`, `PointVisuals` |
| `pvpshot.weapon` | `ArrowMechanics`, `CombatUtil`, `DeployRefundWatch`, `DropGuard`, `EquipmentSystems`, `WeaponIds`, `WeaponSystems` |
| `pvpshot.protect` | `ProtectionRegions` |
| `pvpshot.restore` | `ArenaRestore` |
| `pvpshot.visual` | `CombatVisuals` |
| `pvpshot.mixin` | `AbstractArrowMixin`, `BlockInputMixin`, `BlockStateBaseMixin`, `LevelMixin`, `PistonBaseBlockMixin`, `ServerLevelMixin`, `ServerPlayerGameModeMixin` |

元数据声明的嵌套 JAR：

```text
appleskin-3.0.10.jar
carpet-26.2.jar
eco-1.0.0.jar
fabric-api-0.161.0+26.2.jar
ferritecore-9.0.0.jar
placeholderapi-3.1.0-beta.1.jar
spark-1.10.187.jar
```

这些二进制文件没有复制进源码仓库。接入要求见 [Fabric 源工程说明](../fabric/README.md)。
