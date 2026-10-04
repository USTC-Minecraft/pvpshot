本目录保留官方 Minecraft 26.2 GameTest 源码。当前整理未将历史日志和通过数作为本次版本的验证结果。

从仓库根目录使用统一入口：

```bash
python3 scripts/dev.py test --suite modes \
  --java-home /path/to/jdk-25 --server-jar /path/to/server.jar
```

| 专项 | Java 入口 | 关注内容 |
|---|---|---|
| weapons | `TestMain.java` | 伤害、原生 TNT、结构部署与基础系统 |
| rifle | `RifleAudit.java` | 火焰弹、范围伤害、破拆、弹药与补给 |
| field | `FieldAudit.java` | 雪球区域、减速、伤害间隔与生命周期 |
| modes | `ModeAudit.java` | 占点与死斗独立计分、归属、胜负和平局 |
| protection | `ProtectionAudit.java` | 挖掘、爆炸、活塞、箱子与维护开关 |
| balance | `BalanceAudit.java` | 弓弩、温雷、战斗机等功能回归 |
| revision8 | `Revision8Audit.java` | 连射、霰弹枪、直线弩、重武器与限时装备 |

校园整场构建和恢复位于 `legacy/tools/ustc_world/BuildCampus.java`，另需外部地图。
更完整的边界说明见 [测试说明](../../docs/testing.md)。
